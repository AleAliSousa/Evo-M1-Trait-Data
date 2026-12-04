"""Extract the embedded figure images (DCTDecode JPEG) from the PMC PDF at native resolution.
Pixel frame used by every snapshot: fig<N>_native.png, origin top-left, x right, y down."""
import os, pypdfium2 as pdfium
HERE = os.path.dirname(os.path.abspath(__file__))
pdf = pdfium.PdfDocument(os.path.join(HERE, '..', '..', 'src.pdf'))
for pn, fig in [(6, 6), (7, 7), (10, 11), (11, 12)]:
    objs = [o for o in pdf[pn].get_objects() if o.type == pdfium.raw.FPDF_PAGEOBJ_IMAGE]
    assert len(objs) == 1
    im = objs[0].get_bitmap(render=False).to_pil().convert('RGB')
    print(f'PDF p.{pn + 1}: Figure {fig}', objs[0].get_px_size(), objs[0].get_filters())
    im.save(os.path.join(HERE, f'fig{fig}_native_check.png'))
