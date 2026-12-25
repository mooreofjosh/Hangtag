# Hangtag

The whole app is `index.html`. To find your way around its code, build a map with `tools/graph.sh` (it installs Graphify if needed), then ask it:

- `graphify explain renderAll`: what a function calls and what calls it
- `graphify path rkCopy save`: how two functions connect
- `graphify query "how does copying left to right work"`: a broader question

Line numbers in the map match `index.html`; the file is shown as `index.js`. Run the script again after changing `index.html`. Don't run `graphify update .` or `/graphify .` on the folder itself: they skip the code inside `index.html` and only map the PDF library in `vendor/`.
