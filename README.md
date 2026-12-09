# 3D Print Fit Gauge

A parametric OpenSCAD peg-and-hole gauge to compare FDM fit allowances. Print a
single test probe and a labeled socket plate with six hole diameters. Use it to
choose a starting clearance for a new material or printer profile.

## Default dimensions

| Item | Dimension |
| --- | --- |
| Nominal probe diameter | 6 mm |
| Labeled diametral clearances | 0, 0.1, 0.2, 0.3, 0.4, 0.5 mm |
| Actual CAD hole diameters | 6, 6.1, 6.2, 6.3, 6.4, 6.5 mm |
| Socket plate | 130 × 32 × 5 mm, plus raised labels |
| Probe handle | 40 × 15 × 3 mm |
| Probe length above handle | 8 mm |

The labels show **hole diameter minus nominal peg diameter**. They are diametral
clearances: a 0.2 mm label corresponds to a 6.2 mm hole around a 6 mm peg, or
0.1 mm nominal space per side. Actual printed dimensions will vary.

## Make and use

1. Install [OpenSCAD](https://openscad.org/) 2021.01 or newer.
2. Open `fit-gauge.scad`. Choose `all`, `socket` or `probe` in Customizer.
3. Render with F6, then export STL. The `all` layout contains two disconnected
   printable objects, both resting on z = 0.
4. Slice both parts flat, with the holes and probe pointing upward. A 0.2 mm
   layer height is a starting point. No supports are intended for this layout.
5. Use the material, temperatures, speeds and dimensional-compensation settings
   you want to evaluate. Let both pieces cool before testing.
6. Insert the probe into each hole gently. Record which clearance gives the fit
   you need. Do not force a stuck probe; start with the largest hole.

Use the same print orientation in the target design where possible. The gauge
tests circular vertical holes and a vertical peg; results do not automatically
transfer to horizontal holes, square joints or snap fits. FDM layer texture,
elephant foot, shrinkage, slicer compensation and moisture can affect the fit.

## Export from the command line

Run from the repository directory:

```sh
openscad -o socket.stl -D 'part="socket"' fit-gauge.scad
openscad -o probe.stl -D 'part="probe"' fit-gauge.scad
```

On Windows, use OpenSCAD's graphical interface if its executable is not on PATH.
For a different peg diameter, edit `nominal_diameter` and review the preview.
The layout checks hole spacing, edge walls and maximum hole size. Keep labels
short enough to fit their cells when customizing the clearance list.

## Record your results

Copy `results-template.csv`. Record material, printer, slicer settings and actual
fit. Optional caliper readings help distinguish CAD clearance from printed
dimensions. No universal PLA/PETG clearance is claimed.

## Contributing and status

Initial release, created with AI assistance. CAD rendering is verified, but a
physical print is still needed to assess fit and label readability on a specific
printer. No print-tested results or usage counts are claimed. Contributions with
photos and reproducible printer/material settings are especially useful.

MIT license, including the CAD source and meshes generated from it. See
[LICENSE](LICENSE).
