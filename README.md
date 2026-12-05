# X79-VG2 Custom I/O Shield

**Reverse engineering · Hardware design · Rapid prototyping**

[Português](README.pt-PT.md) | [Download the tested A4 template](templates/IO_Shield_A4_Rev2.pdf) | [Flat STL](models/IO_Shield_Rev2_flat.stl) | [V3.0 Snap-Fit Beta](models/IO_Shield_X79_V3_SnapFit.stl)

![Handmade I/O shield installed in the PC case](photos/05-final-installation.jpg)

## Overview

A custom rear motherboard I/O shield developed for an X79 board identified as X79-VG2. The original shield was missing. Rather than buying a replacement, I used photographs and tape-measure references to reconstruct the six connector openings, produced a paper template, checked its fit, refined its dimensions and fabricated the final part by hand. AI assisted with the digital design and revisions; measurements, fit testing and fabrication were performed physically.

The final handmade part is installed. The printable 3D models are provided as experimental alternatives, not as physically validated prints.

## Downloads

| File | Description | Status |
| --- | --- | --- |
| [Rev. 2 PDF](templates/IO_Shield_A4_Rev2.pdf) | A4 cutting template, 1:1, 162.3 × 48 mm | Used for the handmade part |
| [Rev. 2 JPG](templates/IO_Shield_A4_Rev2.jpg) | Raster copy of the PDF, 300 dpi | Check print scale |
| [Rev. 2 STL](models/IO_Shield_Rev2_flat.stl) | Flat 1.5 mm plate derived from Rev. 2 | Digitally checked; not printed |
| [OpenSCAD source](models/IO_Shield_Rev2.scad) | Editable parametric model in millimetres | Experimental |
| [V3.0 Snap-Fit STL](models/IO_Shield_X79_V3_SnapFit.stl) | Stepped shield with eight intended retention clips | Beta; not printed |
| [V3.0 OpenSCAD](models/IO_Shield_X79_V3_SnapFit.scad) | Editable parametric snap-fit design | Beta; not physically validated |
| [Rev. 1 PDF](templates/IO_Shield_A4_Rev1.pdf) | Earlier paper prototype | Superseded |
| [Rev. 1 STL variants](models/legacy/) | Original flat and rimmed models | Superseded; not printed |

## V3.0 Snap-Fit Beta

V3.0 adds a stepped mounting body to the inner retention flange while retaining the six Rev. 2 connector opening coordinates. Installation is intended from inside the case.

| Feature | Nominal dimension |
| --- | ---: |
| Inner flange | 162.3 × 48 mm |
| Insertion body | 158.3 × 44 mm |
| Reference ATX aperture | 158.75 × 44.45 mm |
| Base thickness | 1 mm |
| Insertion body height above base | 2 mm |
| Nominal total thickness | 3 mm |
| Catch projection | 0.35 mm |
| Intended chassis clearance | 1.4 mm |
| Intended retention clips | 8 |

**Status: experimental beta.** Fit, clip flexibility and assembly have not been validated with a physical print. PETG is suggested for initial trials; measure the actual chassis opening and sheet thickness and inspect the geometry in a slicer before printing. Do not force the part near the motherboard. The handmade Rev. 2 remains the physically tested version.

[Download V3.0 STL](models/IO_Shield_X79_V3_SnapFit.stl) · [V3.0 OpenSCAD source](models/IO_Shield_X79_V3_SnapFit.scad)

## Development process

| Horizontal measurement | Vertical measurement |
| --- | --- |
| ![Horizontal reference](photos/01-horizontal-measurement.jpg) | ![Vertical reference](photos/02-vertical-measurement.jpg) |

| Paper prototype | Fit adjustment |
| --- | --- |
| ![Paper template fitted](photos/03-paper-prototype.jpg) | ![PS/2 area checked](photos/04-fit-adjustment.jpg) |

The first paper prototype measured 158.3 × 44 mm. After checking the actual fit, I added 2 mm on each outside edge, shifted the PS/2 cutout 2 mm to the left, and shifted Ethernet and audio 1 mm to the right. The USB positions and all cutout sizes were retained relative to the original openings.

## Technical details

All dimensions are in millimetres. Coordinates are measured from the top-left corner, viewed from the rear of the PC, with the shield oriented horizontally (PS/2 on the left).

| Opening | X | Y | Width | Height |
| --- | ---: | ---: | ---: | ---: |
| Dual PS/2 | 8.8 | 12.8 | 17.0 | 30.0 |
| Dual USB 1 | 35.8 | 26.5 | 16.0 | 16.3 |
| Dual USB 2 | 60.8 | 26.5 | 16.0 | 16.3 |
| Dual USB 3 | 84.8 | 26.5 | 17.0 | 16.3 |
| RJ45 Ethernet | 109.8 | 29.5 | 19.0 | 14.0 |
| Three audio jacks | 136.3 | 7.3 | 14.7 | 36.0 |

Outer dimensions: **162.3 × 48.0 mm**. This is an oversized cutting template for the observed case, not a universal snap-in ATX shield.

## How to use

1. Download the Rev. 2 PDF and print on A4 paper at **100% / Actual size**. Disable Fit to page.
2. Measure the 100 mm calibration bar and the outer dimensions before cutting.
3. Cut the paper outline and the six openings. Test the fit with the PC powered off and unplugged.
4. Transfer the verified template to suitable material. Smooth sharp edges and ensure secure retention and electrical clearance. Avoid loose metal pieces near the motherboard.
5. For 3D printing, import the experimental STL in millimetres at 100% scale. Check the dimensions and fastening method before printing; PETG is a possible material. The flat model has no snap-in tabs.

## Compatibility and limitations

This design was fitted to the photographed motherboard and case. X79 boards can use different rear I/O layouts; compare the connector arrangement and measure your hardware before fabrication. The handmade result does not establish EMI shielding or grounding equivalence to an original metal shield. The Rev. 2 STL is watertight and dimensionally checked in software but has not been physically printed or tested.

## Credits

Project, physical measurements, prototyping and fabrication: **Gustavo Caldeira** ([@gustavocaldeiradev](https://github.com/gustavocaldeiradev)). Digital design and documentation developed with ChatGPT assistance.

Photographs are from the project; serial-number labels in the measurement photos were obscured for privacy.