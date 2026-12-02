from PIL import Image, ImageDraw
import os, random

def save(img, rel):
    os.makedirs(os.path.dirname(rel), exist_ok=True)
    img.save(rel)

for s, d in [(1, '1.0x'), (2, '2.0x'), (3, '3.0x')]:
    w, h = 320*s, 100*s
    img = Image.new('RGB', (w, h), (26, 60, 138))
    dr = ImageDraw.Draw(img)
    dr.rectangle([0, h-8*s, w, h], fill=(255, 193, 7))
    dr.text((24*s, 34*s), f'ALE 50% OFF  ({d})', fill=(255, 255, 255))
    save(img, f'assets/images/{d}/banner.png')

av = Image.new('RGB', (256, 256), (120, 160, 220))
ImageDraw.Draw(av).ellipse([48, 24, 208, 184], fill=(250, 240, 220))
save(av, 'assets/images/avatar.png')

t = Image.new('RGB', (64, 64), (240, 244, 248))
ImageDraw.Draw(t).ellipse([24, 24, 40, 40], outline=(180, 190, 205), width=2)
save(t, 'assets/images/pattern.png')

random.seed(10)
for i in range(10):
    img = Image.new('RGB', (1080, 1350), (random.randint(30, 200), random.randint(30, 200), random.randint(30, 200)))
    save(img, f'assets/images/gallery/photo_{i:02d}.png')
print('assets ready:', sum(len(fs) for _, _, fs in os.walk('assets')), 'files')
