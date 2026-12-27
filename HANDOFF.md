# Feature demo pilot (Core)

Done: code card in the demo frame; demo PDF Outline (FMX, VCL; no WEB, the browser control does not load files there). READMEs, root index and sibling lists updated.
Half done: nothing.
Results: compiled with Delphi 13 and 12, win32 and win64, no hints or warnings; walked at 100 and 150 %, light and dark.
Existing demos without code lines (Styles Manager, FMX and VCL) are pixel-identical to the start of the branch.
Pitfalls: the demo table demo_families.json of the harness needs the row of the new demo, else a full README run removes the links.
Findings: the PDF viewer of the browser control does not follow PageMode; the PDF library cannot read an outline back.
Decisions for the user: none.
Lessons: see PATTERN.md of the pilot. This file goes before the merge.
