"""AlchemyCodex - Bronze/copper background with alchemical circle-triangle symbol"""
from PIL import Image, ImageDraw, ImageFont
import math
import os

SIZE = 1024
img = Image.new('RGB', (SIZE, SIZE), (30, 18, 8))
draw = ImageDraw.Draw(img)

# Dark copper/bronze gradient
for y in range(SIZE):
    ratio = y / SIZE
    r = int(30 + 50 * ratio)
    g = int(18 + 28 * ratio)
    b = int(8 + 10 * ratio)
    draw.line([(0, y), (SIZE, y)], fill=(r, g, b))

bronze = (176, 108, 48)
copper = (205, 127, 50)
dark_copper = (120, 70, 20)
black = (15, 10, 5)
cream = (240, 220, 180)

cx, cy = SIZE // 2, SIZE // 2 - 20

# Outer double circle (laboratory retort aesthetic)
draw.ellipse([cx-450, cy-450, cx+450, cy+450], outline=dark_copper, width=2)
draw.ellipse([cx-430, cy-430, cx+430, cy+430], outline=bronze, width=4)
draw.ellipse([cx-415, cy-415, cx+415, cy+415], outline=dark_copper, width=1)

# Large alchemical circle with cross (circle quartered)
r_main = 300
draw.ellipse([cx-r_main, cy-r_main, cx+r_main, cy+r_main],
             outline=copper, width=6)
# Horizontal and vertical cross lines inside circle
draw.line([cx - r_main, cy, cx + r_main, cy], fill=copper, width=4)
draw.line([cx, cy - r_main, cx, cy + r_main], fill=copper, width=4)

# Upward triangle (fire symbol) in center
tri_r = 160
tri_pts = []
for i in range(3):
    angle = math.radians(-90 + i * 120)
    tri_pts.append((cx + tri_r * math.cos(angle), cy + tri_r * math.sin(angle)))
for i in range(3):
    draw.line([tri_pts[i], tri_pts[(i+1)%3]], fill=copper, width=7)

# Horizontal bar through triangle (air symbol variant - line through)
bar_y = cy + tri_r * 0.2
bar_half = tri_r * 0.55
draw.line([(cx - bar_half, bar_y), (cx + bar_half, bar_y)], fill=copper, width=5)

# Inner circle
draw.ellipse([cx-55, cy-55, cx+55, cy+55], fill=(50, 30, 10), outline=copper, width=4)

# Four alchemical element symbols in the quadrants
symbols = ['🜂', '🜄', '🜁', '🜃']  # fire, water, air, earth
try:
    font_sym = ImageFont.truetype("C:/Windows/Fonts/seguisym.ttf", 48)
except:
    font_sym = ImageFont.load_default()

quad_positions = [
    (cx - 210, cy - 210),  # top-left
    (cx + 160, cy - 210),  # top-right
    (cx - 210, cy + 160),  # bottom-left
    (cx + 160, cy + 160),  # bottom-right
]
for i, (qx, qy) in enumerate(quad_positions):
    try:
        draw.text((qx, qy), symbols[i], fill=bronze, font=font_sym)
    except:
        pass

# Tick marks around outer circle (degree markings)
for deg in range(0, 360, 15):
    angle = math.radians(deg)
    r_outer = 428
    r_inner = 428 - (16 if deg % 90 == 0 else 8)
    x1 = cx + r_outer * math.cos(angle)
    y1 = cy + r_outer * math.sin(angle)
    x2 = cx + r_inner * math.cos(angle)
    y2 = cy + r_inner * math.sin(angle)
    draw.line([(x1, y1), (x2, y2)], fill=dark_copper, width=2)

# Title: ALCHEMY at bottom
try:
    font_title = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 82)
    title = "ALCHEMY"
    bbox = draw.textbbox((0, 0), title, font=font_title)
    tw = bbox[2] - bbox[0]
    draw.text(((SIZE - tw) // 2, SIZE - 195), title, fill=copper, font=font_title)
    draw.line([SIZE//2 - 190, SIZE - 210, SIZE//2 + 190, SIZE - 210], fill=bronze, width=2)
except:
    pass

out = os.path.join(os.path.dirname(os.path.abspath(__file__)),
    "AlchemyCodex", "Assets.xcassets", "AppIcon.appiconset", "icon_1024.png")
img.save(out, "PNG")
print(f"Saved: {out}")
img.save(os.path.join(os.path.dirname(os.path.abspath(__file__)), "AppIcon.png"))
print("Done")
