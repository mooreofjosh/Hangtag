<p align="center"><img src="logo.svg" width="96" alt="HANGTAG logo"></p>

# HANGTAG

**PA prep from Soundvision files: hangs, angles and dolly tags.**

HANGTAG is a single-page web app. Import an L-Acoustics Soundvision file and it works out:

- **Inventory:** how many boxes of each model are in the design, which hangs use them, which fly bars are needed, how many dollies to prep, and how many boxes need each Panflex setting.
- **Hangs & angles:** each hang or stack, whether it's flown or ground stacked, the fly bar, which way the fly bar faces, the pickup hole, the site angle, the trim, and the splay angle and **Panflex** setting of every box. Each hang also gets a to-scale side-view drawing marked with its **centre of gravity** and approximate weight.
- **Printout:** a full prep sheet with all of the above, ready to print or save as a PDF.
- **Amplifiers:** how many amplified controllers the show needs, from the number of each box model and how many one controller drives. Figures from L-Acoustics' drive capacity tables are filled in for K2, KARA II, KS28, L2/L2D and SYVA LOW; enter the rest once. Amps can be shared across hangs or given to each hang separately, with spares on top.
- **Dolly labels:** set how many boxes of each model go on a dolly. HANGTAG then prints a label for every dolly showing:
  - which hang it belongs to (e.g. *MAIN L – DOLLY 2/3*)
  - the box numbers on that dolly, with the angle and Panflex setting for each box
  - the angle linking its top box to the dolly above
  - the fly bar, direction and hole, on the first dolly only

## Using it

Open `index.html` in Chrome, Edge, Safari or Firefox. There's nothing to install, and it works offline. Files are read in your browser and never uploaded anywhere.

1. **Import & Inventory:** drop in a **Soundvision PDF report**, or click **Load demo show** to try it out.
2. **Hangs & Angles:** check and edit anything the importer missed. Every field can be edited, and hangs can be added, duplicated, reordered (drag a stack by the ⠿ grip on its left edge; while dragging, all stacks fold to their names so the whole list fits, and the page scrolls when you reach the top or bottom), or **hidden** (left out of the inventory, amps, printout and labels without deleting them). A **left/right pair** (names that differ only by L/R, e.g. *K2 L* and *K2 R*, *KS28 LL* and *KS28 RR*, or Left/Right, SL/SR, in the same group and mount) sits side by side on one row, left on the left, when the window is at least 1500 px wide (just stacked together below that); anything without a partner gets a row to itself. ↑/↓ move a pair together.
3. **Amplifiers:** check the amplifier count, and enter how many boxes one amp drives for any model without a figure. Every box gets an **amp** automatically: just the last part of its IP (e.g. 105), with the network (e.g. 192.168.1) and first amp number set once on this tab. Amps are filled by drive capacity: a hang that fills an amp gets its own amps for all its boxes (left and right never share), and hangs smaller than one amp share. Type a different number for any box in the **Amp** column on the Hangs & angles tab to change it; typed numbers are kept, the rest fill in around them, and the amplifier list warns if an amp is over capacity. **Cables per hang** shows how many loom cables (one per amp feeding the hang) and box-to-box links (the other boxes on each amp, by model) each hang needs, with show totals. Each box's **output** on its amp (CA-COM, NL4 A or NL4 B) is set in the **Output** column on the Hangs & angles tab, or for a whole stack with *Output* under *All boxes in this hang*. Each output in use is its own loom cable, and the amp stickers show what's on CA-COM and on NL4 A / B. **Spare amps** (Add spare, or the Spares counts) get stickers too; type a spare's number to slot it into the rack there, and the working amps renumber around it. Drag stickers in the preview to set which rack and position each prints in (IP numbers don't change; Reset order puts them back in number order). **Print amp stickers** for the rack doors: one strip per rack (amps per rack and size are settable; the same amps per rack gives the **racks of amps** count shown next to the amplifier count), one section per amp with the hang name in its tape colour, the amp number, model and full IP, the boxes it runs, and A | B boxes to write in. For a **Brother VC-500W** colour label printer, **Export for VC-500W** downloads a .zip of full-colour sticker images sized for the tape (50 mm: the full sticker, 78 mm long, turned on its side; 25 mm: a compact sticker reading along the tape), one per amp in rack order plus one strip per rack, with printing steps for Brother's Color Label Editor app and P-touch Editor. Each sticker is coloured like the cable it feeds (a stack's cables numbered from its top box down), using the resistor colour code by default (1 brown, 2 red, 3 orange … 9 white, 10 black); every colour and its name can be changed.
4. **Dolly Labels:** set the boxes per dolly for each model, choose a label size (1, 2, 4 or 6 per A4 page) and print. The summary shows how many dollies each box type needs (and how many aren't full, since each stack starts its own dolly). Labels are printed in page-sized sheets with room to spare, so a label is never split across two pages, even with a phone's print margins.
5. **Printout:** print the prep sheet, or **Export hang sheet** as an Excel file (opens in Google Sheets with File › Import, or in Excel) with outlined blocks, stack names in their tape colour, and each BAR number filled with the colour of the amp that box is on. A plain **CSV** of the same sheet is also available: one block per hang with frame and bottom height, front/rear/total weight, frame and bottom angle, array length and pickup hole, then `BAR | Type | Angle` starting with the fly bar and its hole (e.g. `K2 110` = K2 with Panflex 110°). Choose which stacks go on the sheet with the **Stacks** button, which opens a window of tick boxes (All, None, Flown only or Ground only); the choice is saved with the show. Each hang's angle table is on the left and its heights, weights, angles and pickup holes are on the right, with a fold column between. **Size** sets how it prints: **Compact** (the default) fits several hangs on each portrait A4 page, starting a new page only between hangs so none is split; **Large** puts one hang on each landscape page, big enough to fold in half (set **Hangs across** to put more than one side by side). In Google Sheets: File › Import › Upload. When the show has ground subs in a line, the Excel file also gets a **Sub placement** tab: the blocks left to right in their tape colours, a dark centre-of-stage column, the walk-out distances between them and the gaps underneath (the CSV adds the same at the end). The printout also has a **Sub placement** diagram for subs stacked on the ground: a plan view of the blocks in their tape colours, with the distance from the centre of the stage to the centre of the first block on each side, then from each block's centre to the next, and the gap between the boxes as a check.

Your current show is remembered in the browser. Use **Save project** and **Open project** to keep a show as a `.json` file or move it to another computer.

## About Soundvision files

Soundvision project files (`.xmlp`) are encrypted, so only Soundvision can open them. Export a **report** from Soundvision instead and drop the PDF into HANGTAG. It reads each source's:

- group, name, and whether it's flown or stacked, vertical or side by side
- fly bar and its direction (`L2-BAR hole A` = normal, `hole B` = reversed), the number of motors and motor loads, and the pickup holes on the bar (`Front pickup position: 3` = hole 3). A 1-point hang gets one **Pickup hole**; a 2-point hang gets a **Front pickup hole** and a **Rear pickup hole**, each in its own box on the hang card, printout, dolly labels and hang sheet. **Pickup points** on the hang card switches between them.
- box models, the site of each box (from which the angles between boxes are worked out) and Panflex settings for every module

**Panflex sides.** Soundvision writes an asymmetric Panflex as two numbers, e.g. `35/55` on K2 L and `55/35` on K2 R. The first number is the fin on the +X side of the stage. HANGTAG turns this into which fin to set: **Outer** is the fin away from centre stage, **Inner** the fin toward it. So both of those read `Out 35 / In 55`. The side of the stage comes from the source's X position in the report (or L/R in its name). If it's wrong, change **Panflex side** on the hang card. Panflex can also be typed as e.g. `Outer 35 / Inner 55`. Symmetric settings (55/55, 70, 110) are shown as they are.
- trim (bottom elevation), total weight and mechanical warnings
- nested groups (e.g. *VIP DECK › Right*), shown on hang cards and dolly labels; a source name used in two groups gets its group added
- cardioid boxes (`KS28_C`): counted as KS28 and marked "Cardioid: faces back" on the drawing and dolly label
- "HF left / HF right" on stacked boxes such as ARCS, fixation points for stacked bumpers, and fly bar parts counted separately (`K2-BUMP + 1xK2-BAR` → 1 K2-BUMP, 1 K2-BAR)

Reports with an **Angles** column give every box's angle, including box 1's angle to the fly bar. Older or shorter reports without it list only each box's site, so the angles between boxes are worked out from those and box 1's angle to the fly bar is set to 0° to check by hand.

Site angles follow Soundvision: positive aims up, and the hang's site is the site of box 1.

Reading PDFs uses [pdf.js](https://mozilla.github.io/pdf.js/) (Apache 2.0), bundled in `vendor/`. If `index.html` is opened on its own without that folder, HANGTAG loads pdf.js from cdnjs instead, which needs an internet connection.

## Centre of gravity

The centre of gravity is calculated from each box's height, depth and weight and from the angles in the hang. It includes the boxes only, not the fly bar, motors or cable. The built-in sizes and weights are approximate. Check them against the current L-Acoustics spec sheets and correct them under **Box sizes & weights** on the Hangs tab. For rigging decisions, Soundvision's own mechanical data is the authority.
