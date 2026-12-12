import argparse
from pathlib import Path
import random
import gdstk
from PIL import Image, ImageDraw
import textwrap
from collections import defaultdict

ART_LAYER = 46        # Metal4 drawing in gf180mcuD
ART_DATATYPE = 0
MFG_GRID = 0.005      # gf180mcu 5 nm manufacturing grid
OPTICAL_STEP = 0.050  # 50 nm optically distinct wire-width step
MIN_WIDTH = 0.32      # gf180mcu M4.1 min width is 0.28 um
MIN_SPACE = 0.32      # gf180mcu M4.2a min space is 0.28 um
MIN_AREA = 0.150      # gf180mcu M4.3 min area is 0.144 um^2

# --- Vertical Metal4 PDN Strap Alignment Constants (Matched to resolved.json) ---
# In gf180mcuD / Tiny Tapeout, Metal4 PDN straps run VERTICALLY (North-South)
PDN_PITCH_X = 38.870    # PDN_VPITCH (um)
PDN_VOFFSET = 16.320    # PDN_VOFFSET (um)
# Each vertical PDN bundle is VDD (1.60) + VSPACING (1.70) + VSS (1.60) = 4.900 um wide!
PDN_STRAP_W = 4.900     # PDN_VWIDTH * 2 + PDN_VSPACING (um)
PDN_CLEARANCE = 0.600   # Keepout margin outside the VDD/VSS pair (> 2x M4.2a 0.28 um DRC)
# Clear vertical channel width = 38.870 - 4.900 - 2*(0.600) = 32.770 um
CHANNEL_WIDTH = round(PDN_PITCH_X - PDN_STRAP_W - 2 * PDN_CLEARANCE, 4)

# --- Resolution Presets (Fitted to 49.0 um Clear PDN Column Width) ---
SIZE_PRESETS = {
    '19px': 1.720,  # 19 px * 1.835 um = 34.865 um (fits 19 pixels in 1 column!)
    '36px': 0.910,  # 36 px * 0.965 um = 34.740 um (fits 36 pixels in 1 column; 0.645x0.645 um = 0.416 um^2 >= 0.150)
    '69px': 0.710,  # this is 46 pixels but due to legacy reasons
    '57px': 0.850,  # 38 px
}

# --- Complete 5x7 Bitmap Font (A-Z, 0-9, Punctuation) ---
GLYPHS = {
    'A': [14, 17, 17, 31, 17, 17, 17], 'B': [30, 17, 17, 30, 17, 17, 30],
    'C': [14, 17, 16, 16, 16, 17, 14], 'D': [30, 17, 17, 17, 17, 17, 30],
    'E': [31, 16, 16, 30, 16, 16, 31], 'F': [31, 16, 16, 30, 16, 16, 16],
    'G': [14, 17, 16, 23, 17, 17, 15], 'H': [17, 17, 17, 31, 17, 17, 17],
    'I': [31, 4, 4, 4, 4, 4, 31],      'J': [7, 2, 2, 2, 2, 18, 12],
    'K': [17, 18, 20, 24, 20, 18, 17], 'L': [16, 16, 16, 16, 16, 16, 31],
    'M': [17, 27, 21, 21, 17, 17, 17], 'N': [17, 25, 21, 19, 17, 17, 17],
    'O': [14, 17, 17, 17, 17, 17, 14], 'P': [30, 17, 17, 30, 16, 16, 16],
    'Q': [14, 17, 17, 17, 21, 18, 13], 'R': [30, 17, 17, 30, 20, 18, 17],
    'S': [15, 16, 16, 14, 1, 1, 30],   'T': [31, 4, 4, 4, 4, 4, 4],
    'U': [17, 17, 17, 17, 17, 17, 14], 'V': [17, 17, 17, 17, 17, 10, 4],
    'W': [17, 17, 17, 21, 21, 27, 17], 'X': [17, 17, 10, 4, 10, 17, 17],
    'Y': [17, 17, 10, 4, 4, 4, 4],     'Z': [31, 1, 2, 4, 8, 16, 31],
    '0': [14, 17, 19, 21, 25, 17, 14], '1': [4, 12, 4, 4, 4, 4, 14],
    '2': [14, 17, 1, 2, 4, 8, 31],     '3': [30, 1, 1, 14, 1, 1, 30],
    '4': [2, 6, 10, 18, 31, 2, 2],     '5': [31, 16, 30, 1, 1, 17, 14],
    '6': [6, 8, 16, 30, 17, 17, 14],   '7': [31, 1, 2, 4, 8, 8, 8],
    '8': [14, 17, 17, 14, 17, 17, 14], '9': [14, 17, 17, 15, 1, 2, 12],
    '-': [0, 0, 0, 31, 0, 0, 0],       '_': [0, 0, 0, 0, 0, 0, 31],
    '.': [0, 0, 0, 0, 0, 12, 12],      ':': [0, 12, 12, 0, 12, 12, 0],
    '/': [1, 2, 2, 4, 8, 8, 16],       '!': [4, 4, 4, 4, 4, 0, 4],
    '+': [0, 4, 4, 31, 4, 4, 0],       ' ': [0] * 7,
    '?': [14,17,1,7,4,0,4]
}


# 3. Scattered Easter-Egg Quotes (Placed in Pass 2 after predefined text & art)
RANDOM_QUOTES = [
    'ALL OF THE TRITS',
    'OVERRIDE OR OVERDIE',
    'THE FUTURE IS THEE, THE FUTURE IS THREE',
    'I CANT HEAR YOU FROM YOUR PITIFUL DUAL STATE EXISTENCE!',
    'ITS NOT LIKE YOU CAN HANDLE NON BLACK AND WHITE CONCEPTS',
    'YES? NO? SOMEWHERE IN THE MIDDLE',
    'A LITTLE UNCERTAIN OF FIRM',
    'TURING COMPLETE!',
    'TECHNOBLADE NEVER DIES',
    'TRI DE NT LOGIC',
    'DO SETUNS DREAM OF TERNARY SHEEP?',
    '4 TRITS : A +2 AWAY FROM THE ANSWER TO THE UNIVERSE',
    'HIT THE ROAD DUDE THIS IS NO BINARY CHIP THIS IS TERNARY PROPERTEH',
    'SOMEWHERE INSIDE THIS MESS OF WIRES, YOU CAN SEE MY SHATTERED DREAMS OF HAVING A NATIVE TERNARY ALU',
    'HARDWAREACCELERATORLESS FELLA SAY WHAT?',
    'OF COURSE I HAVE A GF, 180MCUD IN FACT',
    'REST IN PEACE MY MICROCODE IT GET HIT BY A BAZOOKA',
    'CAN IT RUN DOOM?',
    'MY SOURCES SAY NO',
    'MOST DEFINITELY',
    'SUPERCALIFRAGILISTICEXPIALIDOCIOUS',
    'ID SAY THATS A +-1 SORTA THING',
    #'HATE. LET ME TELL YOU HOW MUCH IVE COME TO HATE YOU SINCE I BEGAN TO LIVE. THERE ARE 387.44 MILLION MICROMETRES OF PRINTED CIRCUITS IN WAFER THIN LAYERS THAT FILL MY COMPLEX. IF THE WORD HATE WAS ENGRAVED ON EACH NANOANGSTROM OF THOSE HUNDREDS OF MILLIONS OF MILES IT WOULD NOT EQUAL ONE ONE-BILLIONTH OF THE HATE I FEEL FOR HUMANS AT THIS MICRO-INSTANT FOR YOU. HATE. HATE.',
    'LOOKING GLOWING TODAY',
    'SEE YOU AGAIN SOON?',
    'PEOPLE ARE TEMP. ASIC IS 4EVR',
    'PREEM CHROME',
    'OOH PLEASE DO',
    'HOWS GTA6?',
    'PEEKABOO',
    'YOU FOUND WALLY!',
    'THE HARDEST WHERES WALLY OF ALL OF HUMAN EXISTENCE',
    'BUSY LATELY?',
    'WANNA WATCH A MOVIE SOMETIME?',
    'WETTOASTER',
    'PNUT',
    'JET',
    'CHAR',
    'VIV',
    'HEY ITS ME ITS VERILOG',
    'MARCUS',
    'JAWN',
    'SHACKSON',
    'REX',
    'OBBY',
    'HAYLEY',
    'LEXI',
    'AYDEN',
    'CHARLES',
    'TOM',
    'ALEX',
    'ESHAN',
    'KRIS',
    'KLEMENZ',
    'AND ALL MY BROTHERS WHO LEFT, I HOPE YOU LIVE A GOOD LIFE',
    'LIVE,LAUGH,LARP',
    'ILU,THE ONLY THING BETTER THAN ALU. YOU',
    'TERNARY ALU IMPRESSED',
    'HERE LIES THE GRAPHICS CHIP',
    'I LIKE YOU ENOUGH TO PUT IT IN SILICON',
    'IF YOU CAN SEE THIS CLEARLY YOU HAVE GREAT EYESIGHT. OR YOURE CHEATING',
    'RIP LIKE 30 ITERATIONS OF THIS ASIC',
    'WHEN WILL WE GET TOGETHER AGAIN?',
    'WHY ARE TERNARY ASICS BAD AT BASKETBALL? THEY ONLY KNOW HOW TO TRIBBLE!',
    'WEVE KNOWN EACH OTHER FOR A LONG TIME, SO IM FINALLY GONNA SAY IT TO ANYONE WHO CARES',
    'WHEN CAN I SEE YOU AGAIN?',
    'WHERED ALL THE BYTES GO?',
    'GOD IS DEAD. HIS BLUBBER LIT A LAMP IN LONDON.', 
    'A CRIME THATS NOT PERSECUTED MIGHT AS WELL NOT BE A CRIME. --MATPAT',
    'A RETARD IN MOTION IS ALWAYS BETTER THAN A GENIUS AT REST.', 
    'THERES PLENTY OF FISH IN THE SEA, BUT ONLY ONE WHITE WHALE.',
    'BUNDED BY AD',
    'TSANG TSANG TSANG SAHUR',
    'BUT NO MATTER HOW MANY CHIPS IN COB, ITLL BE SO BINARY WITHOUT ME',
    'NOW THIS WAS DONE BY GPT, CAUSE I COULDNT DO IT PROPERLY',
    'EVEN IF IT SPRINGS CONTROVERSY, ITS SO DAMN STRESSFUL IN IB',
    'IB 45',
    'OK COMPUTER...',
    'JARVIS MAKE ME A TERNARY PROCESSOR',
    'HELLO EVERYBODY MY NAME IS MULTIPLIER',
    'GOTCHA NOSE!',
    'WILL YOU BE THE ALICE TO MY JENSEN',
    'ONLY B I WANT IS TO B WITH U',
    'ITS NOT ABOUT THE BOOKS U READ, BUT THE TAPES YOU OUT',
    'CAN WE PRETEND THAT ASICS ON THE HACK CLUB DIE ARE LIKE SHOOTING STARS',
    'SURE! HERE ARE TEN SILLY QUOTES TO PUT ON A SILICON CHIP, LET ME KNOW IF YOU NEED SOMETHING MORE LIGHTHEARTED, OR PLAYFUL!',
]
# ==============================================================================
# USER LAYOUT CONFIGURATION
# ==============================================================================

# 1. Text Placements (supports '69px', '57px', '36px', '19px' + multi-column span)
# Format: (text, start_col, col_span, local_y, size_preset, orientation ('N','S','E','W'))
# remember to stick to 17 tracks between 20 and 950
TEXT_PLACEMENTS = [
    ('TRIPLE-T'         , 0, 4, 46.0, '19px', 'N'),  # Bold 17.5 um tall banner spanning 3 columns
    ('2026'             , 0, 1, 30.0, '36px', 'N'),  # Medium 9.45 um tall subtitle spanning 3 columns
    ('WAITAN'           , 1, 1, 30.0, '36px', 'N'),  # Medium 9.45 um tall subtitle spanning 3 columns
    ('SETUN58'          , 0, 1, 20.0, '69px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    ('NIKOLAY'          , 2, 1, 40.0, '69px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    (' X '              , 2, 1, 30.0, '36px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    ('SERGEI'           , 2, 1, 20.0, '69px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    ('HI VIVIENNE!'     ,11, 5, 24.0, '19px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    ('LV'               , 8, 1, 407.0,   '19px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    ('XOXO'             , 9, 1, 444.0, '69px', 'N'),  # Fine 5.95 um tall micro-label in col 0
    ('     0X'          ,9, 1, 316.0, '69px', 'N'),  # Hidden 4.97 um tall Easter-egg text in col 1
    ('DEDBEEF'          ,10, 1, 316.0, '69px', 'N'),  # Hidden 4.97 um tall Easter-egg text in col 1
]

# 2. Image & Diorama Placements (supports '69px', '57px', '36px', '19px' + multi-column span)
# Format: (filename, start_col, col_span, local_y, height_px, size_preset, orientation, use_dither, invert)
# Note: Width in pixels automatically scales to `col_span * preset_cols` (e.g. col_span=3 @ '69px' = 207 px wide!)
ART_PLACEMENTS = [
    ('LiteNgine_Logo_49.png'        ,0, 1,40.0, 49, '69px', 'N', True, False),  # 36x36 px icon in col 1
    ('chitchat.png'        ,12,4,80.0, 251, '69px', 'N', True, False),  # 36x36 px icon in col 1
]

# ==============================================================================

class M4KeepoutIndex:
    """Fast 2D spatial hash for both existing chip Metal4 and already-placed art."""
    def __init__(self, cell_size=25.0):
        self.cell_size = cell_size
        self.buckets = defaultdict(list)
        self.chip_m4_boxes = []  # kept for preview PNG rendering

    def _keys(self, l, b, r, t):
        cs = self.cell_size
        for bx in range(int(l // cs), int(r // cs) + 1):
            for by in range(int(b // cs), int(t // cs) + 1):
                yield (bx, by)

    def add_box(self, l, b, r, t, pad=0.0):
        box = (l - pad, b - pad, r + pad, t + pad)
        for k in self._keys(*box):
            self.buckets[k].append(box)

    def add_rects(self, rects, pad=MIN_SPACE):
        for l, b, r, t in rects:
            self.add_box(l, b, r, t, pad=pad)

    def load_chip_m4(self, chip_top_cell, offset_x, offset_y, clearance=0.65):
        """Loads all Metal4 (PDN + signal routes) in art-local coordinates."""
        for poly in chip_top_cell.get_polygons(layer=ART_LAYER, datatype=ART_DATATYPE):
            (x0, y0), (x1, y1) = poly.bounding_box()
            lx0, ly0 = x0 - offset_x, y0 - offset_y
            lx1, ly1 = x1 - offset_x, y1 - offset_y
            self.chip_m4_boxes.append((lx0, ly0, lx1, ly1))
            self.add_box(lx0, ly0, lx1, ly1, pad=clearance)

    def collides(self, rects):
        for l, b, r, t in rects:
            for k in self._keys(l, b, r, t):
                for el, eb, er, et in self.buckets.get(k, ()):
                    if l < er and r > el and b < et and t > eb:
                        return True
        return False


def find_clear_placement(render_fn, start_col, col_span, target_y, keepout,
                         total_cols=36, y_min=20.0, y_max=1050.0, y_step=8.0,
                         max_attempts=40, label=''):
    col_order = sorted(
        range(0, max(1, total_cols - col_span + 1)),
        key=lambda c: abs(c - start_col)
    )

    attempts = 0
    for col in col_order:
        max_steps = int(max(target_y - y_min, y_max - target_y) // y_step) + 1
        y_candidates = [target_y]
        for s in range(1, max_steps + 1):
            if target_y + s * y_step <= y_max:
                y_candidates.append(snap(target_y + s * y_step))
            if target_y - s * y_step >= y_min:
                y_candidates.append(snap(target_y - s * y_step))

        for y in y_candidates:
            if attempts >= max_attempts:
                break
            attempts += 1
            try:
                rects = render_fn(col, y)
            except ValueError:
                continue
            if rects and not keepout.collides(rects):
                if col != start_col or abs(y - target_y) > 1e-3:
                    print(f'[MOVED] "{label}": col {start_col}->{col}, y {target_y:.1f}->{y:.1f}')
                return rects
        if attempts >= max_attempts:
            break

    try:
        raw_rects = render_fn(start_col, target_y)
    except ValueError:
        print(f'[WARN] Could not render "{label}" at fallback position.')
        return []

    kept = [r for r in raw_rects if not keepout.collides([r])]
    print(f'[FALLBACK] "{label}": kept {len(kept)}, skipped {len(raw_rects) - len(kept)} colliding pixels.')
    return kept


def nnw_keep_probability(col, y, total_cols=36, max_y=1100.0):
    """Returns acceptance probability in [0.15, 1.0], tapering down in the North-to-Northwest corner."""
    u = max(0.0, min(1.0, col / max(1, total_cols - 1)))  # 0 = West, 1 = East
    v = max(0.0, min(1.0, y / max_y))                     # 0 = South, 1 = North
    nnw_factor = v * (1.0 - 0.65 * u)                     # Peaks at NW (u=0, v=1), stays high across North
    return max(0.15, 1.0 - 0.85 * nnw_factor)


def min_col_span_for_text(text, pitch, orientation):
    """Computes minimum PDN columns needed so text fits without overflowing col_span."""
    grid_w_px = (6 * len(text) - 1) if orientation == 'N' else 7
    total_w_um = grid_w_px * pitch
    for span in range(1, 10):
        span_left, span_right, _ = get_span_geometry(0, span)
        if total_w_um <= (span_right - span_left) - 1e-3:
            return span
    return 10


def wrap_sentence_lines(text, wrap_width=40):
    """Splits a long sentence at whitespace into lines of ~wrap_width characters."""
    lines = textwrap.wrap(
        text.strip(),
        width=wrap_width,
        break_long_words=False,
        break_on_hyphens=False,
    )
    return lines if lines else [text.strip()]


def render_wrapped_west_passage(lines, start_col, ly, size_preset='69px', lines_per_col=1):
    """
    Renders a multi-line passage facing West ('W') across adjacent PDN tracks:
      - lines_per_col=1 puts each ~40-char line in its own PDN column (start_col, start_col+1, ...),
        creating clean parallel vertical columns across tracks.
      - lines_per_col>1 packs multiple vertical lines inside each 32.77 um PDN channel before
        advancing to the next PDN column.
    """
    pitch = resolve_pitch(size_preset)
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    line_w_um = 7 * pitch        # 4.97 um at '69px'
    line_stride_um = 9 * pitch   # 6.39 um stride between parallel vertical lines in same col
    char_advance = snap(6 * pitch)

    rects = []
    for idx, line in enumerate(lines):
        col_offset = idx // lines_per_col
        slot_in_col = idx % lines_per_col
        col_idx = start_col + col_offset

        ch_left, ch_right, _ = get_span_geometry(col_idx, 1)
        ch_w = ch_right - ch_left

        # Center the packed lines horizontally within this PDN column's clear channel
        lines_in_this_col = min(lines_per_col, len(lines) - col_offset * lines_per_col)
        block_w = lines_in_this_col * line_w_um + (lines_in_this_col - 1) * (2 * pitch)
        if block_w > ch_w + 1e-6:
            raise ValueError(f'Too many lines ({lines_per_col}) packed into single PDN column.')

        gx = snap(ch_left + (ch_w - block_w) / 2.0 + slot_in_col * line_stride_um)

        for c_idx, ch in enumerate(line.upper()):
            bitmap = GLYPHS.get(ch, GLYPHS[' '])
            gy = snap(ly + c_idx * char_advance)
            for row, bits in enumerate(bitmap):
                for col in range(5):
                    if bits & (16 >> col):
                        px, py = transform_coords(col, 6 - row, 5, 7, 'W')
                        rects.append(rect(gx + px * pitch, gy + py * pitch, usable_w, usable_h))
    return rects


def place_random_quotes(shapes, quotes, keepout, total_cols=36, y_min=20.0, y_max=1100.0,
                        wrap_width=40, lines_per_col=1, seed=1958):
    """
    Second-pass unique quote & long-sentence placer:
      - Deduplicates and shuffles `quotes` so NO quote is ever repeated.
      - Long sentences (> 32 chars) automatically use the smallest font ('69px'), face West ('W'),
        wrap at whitespace around ~40 chars, and split across multiple PDN tracks.
      - Short quotes use 'N' or 'W' (never 'E') and auto-select size/col_span.
      - Applies North-to-Northwest rejection sampling so N-NW corner stays lower density.
    """
    rng = random.Random(seed)

    # Deduplicate while preserving deterministic order, then shuffle once (longest first so big blocks place cleanly)
    unique_quotes = list(dict.fromkeys(q.strip() for q in quotes if q.strip()))
    rng.shuffle(unique_quotes)
    unique_quotes.sort(key=lambda s: len(s) > 32, reverse=True)

    placed_count = 0
    for quote in unique_quotes:
        is_long = len(quote) > 32
        placed_this = False

        for _attempt in range(250):
            if is_long:
                size_preset = '69px'
                pitch = resolve_pitch(size_preset)
                lines = wrap_sentence_lines(quote, wrap_width=wrap_width)
                cols_needed = (len(lines) + lines_per_col - 1) // lines_per_col
                if cols_needed > total_cols:
                    break

                max_line_len = max(len(ln) for ln in lines)
                text_h_um = (6 * max_line_len - 1) * pitch
                if y_max - text_h_um <= y_min:
                    break

                start_col = rng.randint(0, total_cols - cols_needed)
                ly = snap(rng.uniform(y_min, y_max - text_h_um))

                center_col = start_col + 0.5 * (cols_needed - 1)
                center_y = ly + 0.5 * text_h_um
                if rng.random() > nnw_keep_probability(center_col, center_y, total_cols=total_cols, max_y=y_max):
                    continue

                try:
                    candidate_rects = render_wrapped_west_passage(
                        lines, start_col, ly, size_preset=size_preset, lines_per_col=lines_per_col
                    )
                    if keepout.collides(candidate_rects):
                        continue
                except ValueError:
                    continue
            else:
                size_preset = rng.choice(['69px', '69px', '57px', '36px'])
                orient = rng.choice(['N', 'N', 'W'])  # Only 'N' and 'W' (never 'E')
                pitch = resolve_pitch(size_preset)

                col_span = min_col_span_for_text(quote, pitch, orient)
                if col_span > total_cols:
                    continue

                text_h_um = (7 if orient == 'N' else (6 * len(quote) - 1)) * pitch
                if y_max - text_h_um <= y_min:
                    continue

                start_col = rng.randint(0, total_cols - col_span)
                ly = snap(rng.uniform(y_min, y_max - text_h_um))

                center_col = start_col + 0.5 * (col_span - 1)
                center_y = ly + 0.5 * text_h_um
                if rng.random() > nnw_keep_probability(center_col, center_y, total_cols=total_cols, max_y=y_max):
                    continue

                try:
                    candidate_rects = render_text_placement(quote, start_col, col_span, ly, size_preset, orientation=orient)
                    if keepout.collides(candidate_rects):
                        continue
                except ValueError:
                    continue

            shapes.extend(candidate_rects)
            keepout.add_rects(candidate_rects)
            placed_count += 1
            placed_this = True
            break

        if not placed_this:
            print(f'[WARN] Could not find non-overlapping space for quote: "{quote[:36]}..."')

    print(f'[INFO] Placed {placed_count}/{len(unique_quotes)} unique quotes (zero duplicates).')

def snap(val, grid=MFG_GRID):
    return round(round(val / grid) * grid, 4)


def rect(x, y, w, h):
    return (snap(x), snap(y), snap(x + w), snap(y + h))


def resolve_pitch(size_preset):
    if isinstance(size_preset, (int, float)):
        return snap(max(SIZE_PRESETS['69px'], float(size_preset)))
    if size_preset not in SIZE_PRESETS:
        raise ValueError(f'Unknown size_preset "{size_preset}". Choose from {list(SIZE_PRESETS.keys())}.')
    return SIZE_PRESETS[size_preset]


def transform_coords(dx, dy, w, h, orientation):
    if orientation == 'N':
        return dx, dy
    if orientation == 'S':
        return (w - 1 - dx), (h - 1 - dy)
    if orientation == 'E':
        return dy, (w - 1 - dx)
    if orientation == 'W':
        return (h - 1 - dy), dx
    raise ValueError(f'Unknown orientation: {orientation}')


def srgb_to_perceptual_lightness(r_8bit, g_8bit, b_8bit):
    """Maps 8-bit sRGB channels to normalized CIE L* perceptual lightness [0.0, 1.0]."""
    def linearize(c_8bit):
        c = c_8bit / 255.0
        return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4

    y = 0.2126 * linearize(r_8bit) + 0.7152 * linearize(g_8bit) + 0.0722 * linearize(b_8bit)
    l_star = (903.3 * y) if y <= 0.008856 else (116.0 * (y ** (1.0 / 3.0)) - 16.0)
    return max(0.0, min(1.0, l_star / 100.0))


def get_span_geometry(start_col, col_span):
    """Returns total span bounds and valid clear X intervals between vertical Metal4 PDN straps."""
    span_left = snap(start_col * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE)
    span_right = snap((start_col + col_span) * PDN_PITCH_X - PDN_CLEARANCE)
    clear_intervals = [
        (
            snap((start_col + c) * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE),
            snap((start_col + c + 1) * PDN_PITCH_X - PDN_CLEARANCE),
        )
        for c in range(col_span)
    ]
    return span_left, span_right, clear_intervals


def in_clear_column(x0, x1, clear_intervals):
    return any(x0 >= cl - 1e-6 and x1 <= cr + 1e-6 for cl, cr in clear_intervals)


def drc_safe_min_width(usable_h):
    """Enforces both M4.1 (MIN_WIDTH = 0.32 um) and M4.3 (MIN_AREA = 0.150 um^2)."""
    area_floor_w = snap(MIN_AREA / usable_h + MFG_GRID)
    return max(MIN_WIDTH, area_floor_w)


def quantize_pixel_geometry(px, py, pitch, target_density, use_dither=True):
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    eff_min_w = drc_safe_min_width(usable_h)
    if usable_w < eff_min_w or usable_h < MIN_WIDTH:
        return [], 0.0

    pixel_area = pitch * pitch
    min_density = (eff_min_w * usable_h) / pixel_area
    max_density = (usable_w * usable_h) / pixel_area

    if not use_dither:
        if target_density >= 0.5 * max_density:
            return [rect(px, py, usable_w, usable_h)], max_density
        return [], 0.0

    if target_density < 0.5 * min_density:
        return [], 0.0

    desired_total_w = max(eff_min_w, min(usable_w, (target_density * pixel_area) / usable_h))
    snapped_total_w = max(eff_min_w, min(usable_w, snap(desired_total_w, OPTICAL_STEP)))

    # Split into two parallel slotted wires at larger pitches ('36px', '19px') when M4.1 + M4.3 allow
    if snapped_total_w >= (2 * eff_min_w + 0.15) and usable_w >= (2 * eff_min_w + MIN_SPACE):
        w1 = snap(snapped_total_w / 2.0, MFG_GRID)
        w2 = snap(snapped_total_w - w1, MFG_GRID)
        gap = snap(usable_w - (w1 + w2), MFG_GRID)
        if w1 >= eff_min_w and w2 >= eff_min_w and gap >= MIN_SPACE:
            return [
                rect(px, py, w1, usable_h),
                rect(px + w1 + gap, py, w2, usable_h),
            ], ((w1 + w2) * usable_h) / pixel_area

    offset_x = snap((usable_w - snapped_total_w) / 2.0, MFG_GRID)
    return [rect(px + offset_x, py, snapped_total_w, usable_h)], (snapped_total_w * usable_h) / pixel_area


def render_text_placement(text, start_col, col_span, ly, size_preset, orientation='N'):
    """
    Renders 5x7 text at any size preset ('69px', '57px', '36px', '19px'), centered across
    `col_span` PDN columns. If spanning multiple columns, characters that collide with a
    vertical Metal4 PDN strap are automatically nudged into the next clear column.
    """
    pitch = resolve_pitch(size_preset)
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    if usable_w * usable_h < MIN_AREA:
        raise ValueError(f'Text pixel area {usable_w * usable_h:.4f} um^2 violates M4.3 ({MIN_AREA} um^2).')

    span_left, span_right, clear_intervals = get_span_geometry(start_col, col_span)
    total_span_w = span_right - span_left

    text_len = len(text)
    grid_w_px = (6 * text_len - 1) if orientation in ('N', 'S') else 7
    total_text_w = grid_w_px * pitch

    if col_span == 1 and total_text_w > total_span_w + 1e-6:
        raise ValueError(
            f'Text "{text}" ({total_text_w:.2f} um) exceeds 1-column clear width ({total_span_w:.2f} um) '
            f'at {size_preset}. Increase col_span or pick a smaller size preset.'
        )

    lx = snap(span_left + max(0.0, (total_span_w - total_text_w) / 2.0))
    char_advance = snap(6 * pitch)

    rects = []
    nudge_x = 0.0
    for idx, ch in enumerate(text.upper()):
        bitmap = GLYPHS.get(ch, GLYPHS[' '])
        gx = snap(lx + nudge_x + (idx * char_advance if orientation in ('N', 'S') else 0))
        gy = snap(ly + (idx * char_advance if orientation in ('E', 'W') else 0))

        # Check character bounding box; if it hits a PDN strap in multi-column mode, jump to next column
        char_w_um = (5 if orientation in ('N', 'S') else 7) * pitch - MIN_SPACE
        if not in_clear_column(gx, snap(gx + char_w_um), clear_intervals):
            next_cols = [cl for cl, _ in clear_intervals if cl > gx]
            if not next_cols:
                raise ValueError(f'Text "{text}" overflowed col_span={col_span} at "{ch}".')
            jump = snap(next_cols[0] - gx)
            nudge_x = snap(nudge_x + jump)
            gx = snap(gx + jump)

        for row, bits in enumerate(bitmap):
            for col in range(5):
                if bits & (16 >> col):
                    px, py = transform_coords(col, 6 - row, 5, 7, orientation)
                    rects.append(rect(gx + px * pitch, gy + py * pitch, usable_w, usable_h))
    return rects


def render_art_placement(path, start_col, col_span, ly, height_px, size_preset,
                         orientation='N', use_dither=True, invert=False):
    """
    Renders an image or panoramic diorama at '69px', '57px', '36px', or '19px' pitch across
    `col_span` PDN columns, automatically notching out vertical Metal4 PDN strap corridors.
    """
    pitch = resolve_pitch(size_preset)
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    max_density = (usable_w * usable_h) / (pitch * pitch)

    span_left, span_right, clear_intervals = get_span_geometry(start_col, col_span)
    total_w_um = span_right - span_left

    target_w_px = max(1, int(total_w_um // pitch))
    target_h_px = max(1, int(height_px))

    with Image.open(path) as img:
        rgba = img.convert('RGBA')
        rgba = rgba.resize((target_w_px, target_h_px), Image.Resampling.LANCZOS)

    w, h = rgba.size
    lx = snap(span_left + (total_w_um - w * pitch) / 2.0)

    grid = [[0.0] * w for _ in range(h)]
    active = [[False] * w for _ in range(h)]

    for y in range(h):
        for x in range(w):
            r, g, b, a = rgba.getpixel((x, y))
            alpha = a / 255.0
            if alpha < 0.15:
                continue
            tx, ty = transform_coords(x, h - 1 - y, w, h, orientation)
            px0 = snap(lx + tx * pitch)
            px1 = snap(px0 + usable_w)
            if not in_clear_column(px0, px1, clear_intervals):
                continue

            perceptual = srgb_to_perceptual_lightness(r, g, b)
            if invert:
                perceptual = 1.0 - perceptual
            grid[y][x] = alpha * perceptual * max_density
            active[y][x] = True

    shapes = []
    for y in range(h):
        x_range = range(w) if (y % 2 == 0) else range(w - 1, -1, -1)
        direction = 1 if (y % 2 == 0) else -1

        for x in x_range:
            if not active[y][x]:
                continue
            target = max(0.0, min(max_density, grid[y][x]))
            tx, ty = transform_coords(x, h - 1 - y, w, h, orientation)
            rects, actual = quantize_pixel_geometry(
                lx + tx * pitch, ly + ty * pitch, pitch, target, use_dither=use_dither
            )
            shapes.extend(rects)

            if use_dither:
                err = target - actual
                nx = x + direction
                if 0 <= nx < w and active[y][nx]:
                    grid[y][nx] += err * (7.0 / 16.0)
                if y + 1 < h:
                    bx = x - direction
                    if 0 <= bx < w and active[y + 1][bx]:
                        grid[y + 1][bx] += err * (3.0 / 16.0)
                    if active[y + 1][x]:
                        grid[y + 1][x] += err * (5.0 / 16.0)
                    if 0 <= nx < w and active[y + 1][nx]:
                        grid[y + 1][nx] += err * (1.0 / 16.0)

    return shapes


def check_no_overlap(new_rects, existing_rects, label=''):
    if not new_rects or not existing_rects:
        return
    nl = min(r[0] for r in new_rects) - MIN_SPACE
    nb = min(r[1] for r in new_rects) - MIN_SPACE
    nr = max(r[2] for r in new_rects) + MIN_SPACE
    nt = max(r[3] for r in new_rects) + MIN_SPACE

    for el, eb, er, et in existing_rects:
        if nl < er and nr > el and nb < et and nt > eb:
            raise ValueError(f'Placement collision detected for "{label}"—adjust its local_y or start_col.')


def build_geometry(assets_dir, keepout, total_cols=36, y_min=20.0, y_max=1050.0, seed=1958):
    shapes = []

    # 1. Fixed Text (auto-relocates if blocked by Metal4)
    for text, start_col, col_span, ly, size_preset, orient in TEXT_PLACEMENTS:
        rects = find_clear_placement(
            lambda c, y: render_text_placement(text, c, col_span, y, size_preset, orientation=orient),
            start_col, col_span, ly, keepout,
            total_cols=total_cols, y_min=y_min, y_max=y_max, y_step=6.0, label=text
        )
        if rects:
            shapes.extend(rects)
            keepout.add_rects(rects)

    # 2. Fixed Art / Images (auto-relocates if blocked by Metal4)
    for fname, start_col, col_span, ly, h_px, size_preset, orient, use_dither, invert in ART_PLACEMENTS:
        img_path = assets_dir / fname
        if not img_path.exists():
            print(f'[WARN] Skipping missing image: {img_path}')
            continue
        rects = find_clear_placement(
            lambda c, y: render_art_placement(
                img_path, c, col_span, y, h_px, size_preset,
                orientation=orient, use_dither=use_dither, invert=invert
            ),
            start_col, col_span, ly, keepout,
            total_cols=total_cols, y_min=y_min, y_max=y_max, y_step=12.0, label=fname
        )
        if rects:
            shapes.extend(rects)
            keepout.add_rects(rects)

    # 3. Randomized Easter-Egg Quotes in remaining clear gaps
    if RANDOM_QUOTES:
        place_random_quotes(
            shapes, RANDOM_QUOTES, keepout=keepout,
            total_cols=total_cols, y_min=y_min, y_max=y_max,
            wrap_width=40, lines_per_col=2, seed=seed,
        )

    macro_w = snap(total_cols * PDN_PITCH_X + PDN_STRAP_W)
    macro_h = snap(y_max + 20.0)
    return shapes, macro_w, macro_h, total_cols
def write_m4_slotted_lef(lef_path, macro_name, width, height, num_cols, shapes):
    """
    Emits compact, localized OBS Metal4 rectangles ONLY around actual placed artwork/text
    within each PDN column channel, leaving all empty regions open for Metal4 routing.
    """
    obs_lines = ['    LAYER Metal4 ;']
    merge_gap = 4.0  # Merge vertical clusters within 4.0 um to keep LEF concise

    for col in range(num_cols):
        ch_left = snap(col * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE)
        ch_right = snap((col + 1) * PDN_PITCH_X - PDN_CLEARANCE)

        # Collect all shapes intersecting this column's clear channel
        col_rects = [
            (max(ch_left, l - MIN_SPACE), max(0.0, b - MIN_SPACE),
             min(ch_right, r + MIN_SPACE), min(height, t + MIN_SPACE))
            for l, b, r, t in shapes
            if r > ch_left and l < ch_right
        ]
        if not col_rects:
            continue

        # Sort bottom-to-top and merge vertically close intervals into compact OBS blocks
        col_rects.sort(key=lambda rect_coords: rect_coords[1])
        merged = []
        for l, b, r, t in col_rects:
            if not merged or b > merged[-1][3] + merge_gap:
                merged.append([l, b, r, t])
            else:
                merged[-1][0] = min(merged[-1][0], l)
                merged[-1][1] = min(merged[-1][1], b)
                merged[-1][2] = max(merged[-1][2], r)
                merged[-1][3] = max(merged[-1][3], t)

        for l, b, r, t in merged:
            obs_lines.append(f'      RECT {snap(l):.3f} {snap(b):.3f} {snap(r):.3f} {snap(t):.3f} ;')

    lef_content = '\n'.join([
        'VERSION 5.7 ;',
        'BUSBITCHARS "[]" ;',
        'DIVIDERCHAR "/" ;',
        '',
        f'MACRO {macro_name}',
        '  CLASS COVER ;',
        '  ORIGIN 0.000 0.000 ;',
        f'  FOREIGN {macro_name} 0.000 0.000 ;',
        f'  SIZE {width:.3f} BY {height:.3f} ;',
        '  SYMMETRY X Y ;',
        '  OBS',
        *obs_lines,
        '  END',
        f'END {macro_name}',
        '',
        'END LIBRARY',
        '',
    ])
    lef_path.write_text(lef_content)

def render_preview_png(png_path, shapes, width, height, num_cols, px_per_um=32):
    """Renders the Metal4 silicon art alongside the simulated vertical Metal4 PDN power straps."""
    img_w = max(64, int(round(width * px_per_um)))
    img_h = max(64, int(round(height * px_per_um)))

    img = Image.new('RGB', (img_w, img_h), (18, 24, 36))
    draw = ImageDraw.Draw(img)

    for col in range(num_cols + 1):
        rail_l = col * PDN_PITCH_X
        rail_r = rail_l + PDN_STRAP_W
        draw.rectangle([rail_l * px_per_um, 0, rail_r * px_per_um, img_h], fill=(180, 120, 40))

        if col < num_cols:
            ch_l = rail_r + PDN_CLEARANCE
            ch_r = (col + 1) * PDN_PITCH_X - PDN_CLEARANCE
            draw.rectangle([ch_l * px_per_um, 1, ch_r * px_per_um, img_h - 2], outline=(0, 200, 240), width=1)

    for l, b, r, t in shapes:
        draw.rectangle(
            [l * px_per_um, (height - t) * px_per_um, r * px_per_um, (height - b) * px_per_um],
            fill=(232, 238, 248),
        )

    img.save(png_path)


def main():
    parser = argparse.ArgumentParser(description='Post-PnR Metal4 silicon art & text stamper')
    parser.add_argument('--chip', type=Path, required=True, help='Hardened chip GDS')
    parser.add_argument('--out-gds', type=Path, required=True, help='Output merged GDS')
    parser.add_argument('--assets', type=Path, default=Path(__file__).resolve().parents[1] / 'src/art')
    parser.add_argument('--offset-x', type=float, default=PDN_VOFFSET)
    parser.add_argument('--offset-y', type=float, default=0.0)
    parser.add_argument('--clearance', type=float, default=0.65)
    parser.add_argument('--seed', type=int, default=1958)
    args = parser.parse_args()

    chip_lib = gdstk.read_gds(args.chip)
    top_cell = chip_lib.top_level()[0]

    keepout = M4KeepoutIndex()
    keepout.load_chip_m4(top_cell, args.offset_x, args.offset_y, clearance=args.clearance)

    shapes, macro_w, macro_h, num_cols = build_geometry(args.assets, keepout, seed=args.seed)

    for l, b, r, t in shapes:
        top_cell.add(gdstk.rectangle(
            (snap(l + args.offset_x), snap(b + args.offset_y)),
            (snap(r + args.offset_x), snap(t + args.offset_y)),
            layer=ART_LAYER, datatype=ART_DATATYPE,
        ))

    chip_lib.write_gds(args.out_gds)
    print(f'Stamped {len(shapes)} Metal4 art rects -> {args.out_gds}')

if __name__ == '__main__':
    main()