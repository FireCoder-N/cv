#!/usr/bin/env bash
# Builds out.pdf from cv.html using headless Microsoft Edge (Git Bash on Windows).
# Usage (from this folder): bash build.sh
set -e
cd "$(dirname "$0")"
D=$(cygpath -w "$PWD")
"/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" --headless=new --disable-gpu \
  --no-pdf-header-footer --allow-file-access-from-files \
  --user-data-dir="$D\\edgeprof" --print-to-pdf="$D\\out.pdf" \
  "file:///$(cygpath -m "$PWD")/cv.html" 2>/dev/null
echo "Built out.pdf"

# Optional preview image (needs: pip install pypdfium2 pillow)
python -c "
import pypdfium2 as p; d=p.PdfDocument('out.pdf'); print('pages', len(d)); d[0].render(scale=2).to_pil().save('out.png')
" 2>/dev/null || true
