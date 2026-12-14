# CV

One-page A4 CV, written as HTML/CSS and printed to PDF with headless Microsoft Edge.

## Files

| File | Purpose |
|------|---------|
| `cv.html` | All content and styling. Edit this. |
| `sidebar.png` | Sidebar background (photo, waves, contact icons). Text is drawn on top by the HTML. |
| `fonts/` | Poppins and Public Sans (SIL Open Font License, see `OFL-*.txt`). |
| `build.ps1` / `build.sh` | Build `out.pdf` (PowerShell / Git Bash). |

## Build

```powershell
.\build.ps1          # or: powershell -ExecutionPolicy Bypass -File .\build.ps1
```

Then check `out.pdf` is still one page and copy it wherever needed.

## Editing tips

- Sidebar text positions: `.contact div` (inline `top:` values line up with the icons), `.profile`, `.interests`.
- If content spills onto a second page, reduce `h2` margins, `.item` margin-bottom, or trim text.
- Coloured highlight line under each entry: `<div class="org">…</div>`.
- To preview live while editing, open `cv.html` in Edge/Chrome and use print preview (A4, margins: none).
