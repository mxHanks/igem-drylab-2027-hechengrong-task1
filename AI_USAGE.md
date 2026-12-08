# AI_USAGE.md

## Environment & Model

- **Tool**: Claude Code (CLI)
- **Model**: deepseek-flash
- **Platform**: Linux
- **Session date**: 2026-12-08

## Usage Principles

- The applicant completes the vast majority of the task independently.
- AI is used only for passive assistance: answering questions and helping when the applicant explicitly asks.
- AI does not generate task deliverables (files, scripts, figures, analyses, README content) unless explicitly requested.
- Every AI-assisted interaction is logged below, promptly, and truthfully.

## Interaction Log

### 2026-12-08 — Session initialization and collaboration rules

- **User request**: Set up the collaboration for Task 1 of `../docs/JLU-CPiGEM2027DryLabTechnicalAssessment.pdf`.
  The applicant will independently complete most of the work; the AI should assist only when asked, must log
  every question/help request into `AI_USAGE.md` promptly, and must not complete any task content unprompted.
  The applicant also asked to record these constraints in `AGENTS.md` and to record a summary of this
  conversation in `AI_USAGE.md`.
- **AI assistance**: Read the assessment PDF to understand the Task 1 requirements (re-docking with AutoDock
  Vina, RMSD evaluation, three PyMOL figures, deliverables). Created `AGENTS.md` with the collaboration
  constraints, and created this `AI_USAGE.md` with environment/model info and the interaction log.
- **Files involved**: `AGENTS.md`, `AI_USAGE.md`.
- **Note**: No Task 1 content was produced in this session — no structure download/preparation, docking,
  scripts, figures, or README text. The AI only set up the collaboration scaffolding as explicitly requested.

### 2026-12-08 10:09 — Open Babel command not found

- **User request**: After installing Open Babel via `apt`, the `openbabel` command was not found.
- **AI assistance**: Diagnosed the issue: on Ubuntu/Debian the package `openbabel` (v3.1.1) installs the
  command-line binary as `obabel`, not `openbabel`. Verified `obabel` is at `/usr/bin/obabel` and runs
  (`Open Babel 3.1.1`), and confirmed the package is installed via `dpkg -l`.
- **Files involved**: None.
- **Note**: Suggested using `obabel` (e.g. `obabel -V`); no task content was generated.

### 2026-12-08 10:22 — Review of the applicant's re-docking workflow plan

- **User request**: Asked the AI to check the applicant's understanding of the Task 1 workflow, point out
  errors, and supplement missing steps.
- **AI assistance**: Reviewed the plan against the assessment PDF and gave feedback: confirmed the correct
  steps (download from RCSB PDB, split receptor/ligand in PyMOL, convert with Open Babel, run Vina, compare
  poses, use two colours in Figure 2, label residues/H-bonds in Figure 3). Corrected three conceptual
  points: Vina's ranking is by binding-affinity score (kcal/mol), not "probability" or interatomic-distance
  analysis; the 2 Å threshold is the RMSD between predicted and experimental ligand poses, not an
  interatomic distance; and Figure 3 should label key pocket residues plus hydrogen bonds, not "all atoms".
  Supplemented missing steps: system-specific preprocessing (3PTB: remove water and Ca²⁺; 4EY7: chain A
  only, remove water/NAG/EDO/NO3), grid-box definition (centre = ligand geometric centre, edge 22–26 Å),
  Vina config/output, RMSD calculation with superposition (obrms/PyMOL), honest failure analysis, figure
  quality requirements (white/transparent background, ray tracing, ≥2000 px, custom colours, captions),
  required deliverables, README's three questions, and submission logistics.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: This was advice only; no docking, scripts, figures, or other task content was produced.

### 2026-12-08 10:30 — Which PDB download format to use

- **User request**: Asked which structure file format should be downloaded from the PDB website.
- **AI assistance**: Recommended the **PDB format (`.pdb`)** from RCSB PDB (`rcsb.org`) — the plain-text
  "PDB Format" download (asymmetric unit, not the biological assembly), which is directly compatible with
  PyMOL, Open Babel, and Vina. Advised against mmCIF/PDBML for this workflow unless needed, and noted the
  site name is rcsb.org rather than pdb.org.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: No download, preparation, or other task content was performed.

### 2026-12-08 10:34 — Viewing 3PTB.pdb in MeshLab

- **User request**: Reported downloading `3PTB.pdb` and opening it in MeshLab (with a screenshot), implicitly
  asking whether this is the right way to inspect the structure.
- **AI assistance**: Confirmed the download is correct (asymmetric-unit PDB, atoms coloured by element) but
  explained that MeshLab is a mesh/point-cloud viewer, not a molecular tool — it shows atoms as spheres
  without bonds or secondary structure and is unsuitable for splitting/preparing the complex. Checked that
  PyMOL is installed at `/opt/miniconda3/bin/pymol` and suggested opening the file with `pymol 3PTB.pdb`,
  then inspecting the ligand (`resn BEN`), calcium ions (`resn CA`), and waters, and working on copies.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Advice only; no structure preparation or other task content was performed.

### 2026-12-08 11:01 — Teaching how to split the 3PTB complex

- **User request**: Asked the AI to teach how to split the protein and ligand.
- **AI assistance**: Inspected `pre/3PTB.pdb` (single chain A, 1701 atoms; HETATM: 9 BEN, 1 CA, 62 HOH)
  and explained a PyMOL workflow: inspect with selections (`resn BEN`, `resn CA`, `solvent`), create separate
  objects with `create receptor, polymer and not resn CA` and `create ligand, resn BEN` while keeping the
  original `complex` untouched, save with `save docking/receptor.pdb, receptor` / `save docking/ligand.pdb,
  ligand`, and verify atom counts (expected receptor 1629, ligand 9) plus absence of HOH/CA. Explained the
  difference between `create` (copy), `remove` (modifies the object) and `extract` (moves atoms), and gave a
  `.pml` script template. Noted that both files keep the original coordinate frame for later RMSD work.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Teaching only; no files were created or modified.

### 2026-12-08 11:14 — Open Babel warning during receptor conversion

- **User request**: Showed the `obabel` output for `receptor.pdb`, which reported "Failed to kekulize
  aromatic bonds" but still converted one molecule, implicitly asking whether it is a problem.
- **AI assistance**: Inspected `docking/receptor.pdbqt` and confirmed the conversion is usable: 2007 atoms
  = 1629 heavy atoms + 378 polar hydrogens; no HOH/Ca residues; no BRANCH/TORSDOF (rigid receptor);
  AutoDock atom types include C, A, N, NA, OA, HD, S; partial charges are present. Explained that the
  kekulization warning is common for PDB input (which lacks bond orders) and did not prevent correct atom
  typing here (aromatic carbons typed `A`). Advised proceeding to the ligand conversion and checking its
  ROOT/BRANCH/TORSDOF and aromatic atom types.
- **Files involved**: `AI_USAGE.md` only (the output file was inspected, not modified).
- **Note**: Advice only; no conversion or other task content was performed.

### 2026-12-08 11:17 — Why polar hydrogens; how to define the Vina search box

- **User request**: Asked why polar hydrogens are added during PDBQT conversion, and asked for an explanation
  of the reason and method for defining Vina's cubic grid box (centre = geometric centre of the original
  ligand; edge slightly larger than the ligand's longest dimension, typically 22–26 Å).
- **AI assistance**: Explained the AutoDock/Vina united-atom model (nonpolar C–H merged into carbon, polar
  O–H/N–H kept explicitly for hydrogen-bond directionality, atom typing, protonation and Gasteiger charges;
  `-p 7.4` sets pH-dependent protonation). Explained that the box bounds Vina's translational/rotational
  search: a box too small clips valid poses, a box too large inflates search volume, runtime and false
  positives; centring on the experimental ligand focuses the search on the known pocket, and the edge must
  exceed the ligand's longest dimension to allow poses around the crystal position (22–26 Å rule of thumb).
  Gave concrete methods: PyMOL Python (`cmd.get_coords` → mean, min/max, dimensions) and an awk one-liner
  reading PDB columns 31–54, then writing `center_x/y/z` and `size_x/y/z` into the Vina config. Noted to use
  the experimental ligand (not a docked pose), the geometric mean rather than centre of mass, and that both
  files share the same coordinate frame.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Explanation and commands only; no calculation or task content was performed.

### 2026-12-08 11:25 — How to run AutoDock Vina with the defined box

- **User request**: Reported the computed ligand geometric centre (`-1.759, 14.461, 16.916`) and dimensions
  (`1.883, 3.950, 4.514` Å) and asked how to run Vina.
- **AI assistance**: Confirmed the 22 Å box is appropriate (longest ligand dimension 4.514 Å). Verified
  Vina 1.2.7 is installed at `/home/mxhanks/.local/bin/vina`, and that `docking/ligand.pdbqt` is a valid
  flexible ligand (13 atoms = 9 heavy + 4 polar H; 1 active torsion; ROOT/BRANCH/TORSDOF; 6 aromatic `A`
  carbons). Provided a Vina config file and command using `center_x/y/z`, `size_x/y/z = 22`,
  `exhaustiveness = 8`, `num_modes = 9`, `seed = 42`, `out = docking/vina_out.pdbqt`; explained that Vina
  1.2.7 has **no `--log` option**, so stdout/stderr must be redirected or piped to `tee docking/vina.log`.
  Explained the score table (affinity in kcal/mol; RMSD relative to best mode) and that mode 1 is the
  top-ranked pose for the later crystal-pose RMSD comparison.
- **Files involved**: `AI_USAGE.md` only (input files inspected, not modified).
- **Note**: Instructions only; the docking was not run and no task files were created.

### 2026-12-08 11:28 — Should candidate poses be inspected in PyMOL before RMSD?

- **User request**: Shared the Vina score table (mode 1 −6.198, mode 2 −6.193 kcal/mol, etc.) and asked
  whether to inspect the candidate poses in PyMOL before comparing with `ligand.pdb`.
- **AI assistance**: Recommended viewing the poses in PyMOL first as a sanity check. Verified that PyMOL
  reads the multi-model `vina_out.pdbqt` (9 states) and suggested `split_states`, colouring the crystal
  ligand and each candidate differently, showing the receptor as cartoon, and checking pocket placement,
  overlaps, clashes and the amidine orientation. Noted that modes 1 and 2 are essentially tied and the
  mode-2 `u.b.` RMSD of 1.601 Å reflects a symmetry swap of the two amidine nitrogens, so a naive
  atom-order RMSD can be misleading. Recommended the subsequent quantitative step `obrms -m docking/ligand.pdb
  docking/vina_out.pdbqt` (`-m` = minimum/symmetry-aware RMSD) and, if needed, splitting states to compare
  one pose at a time.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Advice only; no RMSD was computed and no task files were created.

### 2026-12-08 11:36 — Interpreting the `obrms` result

- **User request**: Showed the `obrms -m docking/ligand.pdb docking/vina_out.pdbqt` output, which printed a
  single line `RMSD docking/ligand.pdb:docking/ligand.pdb 0.13064`, and implicitly asked what it means.
- **AI assistance**: Diagnosed the output: the second name is the molecule **title** inherited from the Vina
  output (`REMARK Name = docking/ligand.pdb`), not the test filename; `obrms` compared only the first
  molecule (MODEL 1) of the multi-model PDBQT. Verified by extracting models 1 and 2: mode 1 gives 0.13064 Å
  with `-m` (0.376875 Å without `-m`), mode 2 gives 0.11743 Å. Concluded that the top-ranked pose reproduces
  the crystal pose with **RMSD ≈ 0.13 Å < 2 Å**, so the reproduction is successful. Explained how to split
  models to check the remaining poses and that this result answers README question 2.
- **Files involved**: `AI_USAGE.md` only (models extracted to `/tmp/obrms_test/` for diagnosis).
- **Note**: Diagnosis only; no project task files were created or modified.

### 2026-12-08 11:38 — Guidance for Figure 2 (pose superposition)

- **User request**: Asked how to complete Figure 2 — Vina's predicted pose and the experimental crystal pose
  overlaid in two distinct colours, with the RMSD shown on the figure or in the caption.
- **AI assistance**: Provided a PyMOL recipe and `.pml` template: load receptor/crystal ligand/Vina output,
  `split_states` the 9 models and use `docked_0001` (mode 1), style the receptor as a grey cartoon with
  transparency, show both ligands as sticks in a colour-blind-friendly orange/blue pair via `set_color`,
  optionally make one semi-transparent so both are visible, `zoom` on the ligand, set a white background,
  ray-trace at 2400×1800 px (≥2000 px longer edge), and export to `figures/figure2.png`. Recommended putting
  "RMSD = 0.13 Å" in the one-sentence caption (the assessment allows this) or adding it in Inkscape/Figma
  during post-processing, and supplied a caption template. Included a quality checklist and offered to
  generate the files if requested.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Guidance only; no `.pml` script or figure was created.

### 2026-12-08 12:32 — Figure 2 produced no PNG (`pymol -cg` flag error)

- **User request**: Ran `pymol -cg pymol/figure2.pml` and reported that no PNG was written.
- **AI assistance**: Diagnosed the cause from `pymol --help`: `-g file` is **not** "GUI" — it means
  "save image (png) or movie (mpg)" and consumes the next argument. In `-cg pymol/figure2.pml`, `-g` took
  `pymol/figure2.pml` as the output image filename, so the script itself was never executed. Verified that
  `png` works in this PyMOL 3.1.0 installation (tested a 200×200 render to `/tmp`). Gave the correct batch
  command: `pymol -cq pymol/figure2.pml` (`-c` = command-line only, `-q` = quiet), or `pymol -c
  pymol/figure2.pml` for verbose output, and noted the PNG should appear at `figures/figure2.png`.
- **Files involved**: `AI_USAGE.md` only (no project files modified).
- **Note**: Diagnosis only; the figure was not generated by the AI.

### 2026-12-08 12:33 — Confirming what Figure 2 shows

- **User request**: Asked whether the rendered Figure 2 shows the predicted and experimental ligands, and
  observed that they differ only by a slight in-plane angle.
- **AI assistance**: Inspected `figures/figure2.png` (2400×1800 RGBA) and confirmed: orange = experimental
  crystal BEN pose, blue = top-ranked Vina pose (mode 1), overlaid in the same coordinate frame; the small
  angular difference is the visual manifestation of RMSD = 0.13 Å. Noted that the core requirements are met
  (two distinct colours, white background, ray-traced, ≥2000 px longer edge) but suggested polish: the grey
  cartoon is too faint against the white background, the ligand occupies little of the frame (too much empty
  space), and the RMSD should be added to the caption or figure. Suggested darker protein colour, less
  transparency, a tighter `zoom`, and optional view rotation to make the plane difference clearer.
- **Files involved**: `AI_USAGE.md` only (figure inspected, not modified).
- **Note**: Review only; no figure or script was modified.

### 2026-12-08 12:38 — How to write figure captions

- **User request**: Asked how to write the figure captions.
- **AI assistance**: Explained the assessment's caption rule (one sentence per figure explaining what it
  illustrates) and a practical structure: figure number + system (3PTB, BEN) + what is shown + representation
  / colour coding + key quantitative result where relevant. Provided English one-sentence templates for all
  three figures: Figure 1 (overview of the complex and binding site), Figure 2 (superposition of top-ranked
  Vina pose in blue and crystal pose in orange; RMSD = 0.13 Å), and Figure 3 (close-up of the binding pocket
  with key residues labelled and hydrogen bonds dashed, with placeholders for the residue names). Suggested
  storing them in `figures/captions.md` and/or README, and noted style points (be specific, avoid methods
  detail, use the PDB/ligand codes).
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Guidance only; no caption files were created.

### 2026-12-08 12:47 — Guidance for Figure 3 (binding-pocket close-up)

- **User request**: Asked for a tutorial on Figure 3 — detailed view of the binding pocket, labeling key
  surrounding amino acid residues, and showing hydrogen bonds as dashed lines.
- **AI assistance**: Provided a PyMOL workflow and `.pml` template: load receptor plus either the crystal
  ligand (`docking/ligand.pdb`) or the extracted top-ranked pose (`pose1.pdb`), select pocket residues with
  `byres (receptor within 4.0 of ligand)`, show side chains as sticks, label curated key residues via a
  Python `cmd.label` call (`resn+resi`) with readable size/outline, and detect polar contacts with
  `distance hbonds, ligand, receptor, 3.5, mode=2`, hiding numeric labels and styling the dashes
  (`dash_color`, `dash_width`, `dash_gap`, `dash_length`). Included custom element colouring (avoiding
  PyMOL defaults), a white background, ray-traced 2400×1800 export to `figures/figure3.png`, and notes on
  choosing/curating the key residues and switching between the crystal and predicted pose.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Guidance only; no `.pml` script or figure was created.

### 2026-12-08 12:49 — Can the preset rainbow palette be used?

- **User request**: Asked whether the preset `rainbow` palette can be used for the custom element colours.
- **AI assistance**: Advised against it: the assessment explicitly says PyMOL's default green and rainbow
  palettes immediately indicate uncustomised styling and must be replaced. Rainbow is also not chemically
  meaningful (it does not map to elements) and is poor for colour-blind readers. Recommended a restrained,
  intentional element scheme instead — grey/neutral carbons, red oxygen, blue nitrogen, yellow sulfur — with
  a separate accent colour for the ligand, and noted colour-blind-friendly palettes (e.g., Okabe–Ito) as an
  alternative.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Advice only; no script or figure was modified.

### 2026-12-08 12:53 — How to compute the actual binding-pocket residues

- **User request**: Asked how the "actual pocket" is calculated.
- **AI assistance**: Explained that for this task the pocket is most practically defined by the
  ligand-contacting residues: select receptor atoms within a cutoff (3.5–4.5 Å, typically 4.0 Å) of any
  ligand atom and expand to whole residues with `byres`. Gave PyMOL commands (`select pocket_atoms, receptor
  within 4.0 of ligand`, `select pocket, byres pocket_atoms`, `iterate pocket and name CA, print(chain,
  resi, resn)`) and advised using heavy atoms (excluding hydrogens) and the crystal pose as the reference.
  Distinguished contact residues from the curated "key residues" for Figure 3 (those making H-bonds/salt
  bridges or lining the S1 pocket), and noted that de-novo pocket detectors (fpocket/CASTp) are unnecessary
  when a bound ligand is available.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Explanation only; no calculation or task content was performed.

### 2026-12-08 13:01 — Selecting key residues from the 4 Å pocket list

- **User request**: Showed the list of pocket residues within 4 Å (Asp189, Ser190, Cys191, Gln192, Ser195,
  Val213, Trp215, Gly216, Gly219, Cys220, Gly226) and asked whether the remaining step is simply to pick the
  key residues.
- **AI assistance**: Confirmed yes — the 4 Å list is the pocket, not the label set. Advised selecting
  4–6 key residues using (i) which residues actually appear in the polar-contact/H-bond list from
  `distance ... mode=2`, (ii) proximity, and (iii) known S1-pocket roles. Noted Asp189 is expected to be the
  key salt-bridge partner of the benzamidine amidinium; Ser190, Gly216, Gly226 and Trp215 are likely pocket
  contacts, with Ser195 as catalytic-triad context. Suggested showing the remaining residues as unlabeled
  sticks for context and avoiding labelling all 11.
- **Files involved**: `AI_USAGE.md` only.
- **Note**: Advice only; no pocket calculation or figure was produced.

### 2026-12-08 13:04 — Figure 3 rendered poorly

- **User request**: Reported that the generated Figure 3 looks bad.
- **AI assistance**: Inspected `figures/figure3.png` and `pymol/figure3.pml`. Diagnosed: labels at CA atoms
  with `label_size 30` are oversized and overlap (Asp189/Ser190/Gly216/Trp215); all pocket residues are shown
  as grey sticks, cluttering the ligand; H-bond dashes are thin and lost behind labels; the light grey,
  65%-transparent cartoon against a white background is low-contrast and produces large dark patches
  (transparency/shadow/backface rendering). Proposed a revised script: label only 4–5 curated residues at
  side-chain atoms with size ~20, show only key residues as sticks and other pocket residues as faint lines,
  use opaque/low-transparency cartoon with `ray_shadows, 0` and `two_sided_lighting, 1`, thicker black
  H-bond dashes, and a tighter composition.
- **Files involved**: `AI_USAGE.md` only (figure and script inspected, not modified).
- **Note**: Diagnosis and revised script provided; no project files were changed.

### 2026-12-08 14:56 — Figure 3: white background, labels on top, arrows

- **User request**: Asked how to make Figure 3 use a white background, put the labels on the top layer, and
  use arrows to indicate the residue each label refers to.
- **AI assistance**: Inspected the current `pymol/figure3.pml` and `figures/figure3.png` (white background
  already set; labels white with blue outlines are partially occluded by the ligand/sticks and overlap).
  Explained that PyMOL ray-traced labels are 3D-anchored and depth-tested, so there is no reliable setting to
  force them above geometry, and PyMOL has no native arrow-annotation command. Recommended the standard
  post-processing route (which the assessment explicitly encourages): render a clean structure with labels
  hidden, then add text labels and arrows on top in Inkscape/Figma/Illustrator. Also gave the PyMOL-side
  settings for a white opaque background (`bg_color white`, `set ray_opaque_background, 1`) and, as a
  partial native alternative, `label_connector` leader lines (no arrowheads, labels still depth-tested).
- **Files involved**: `AI_USAGE.md` only (script and figure inspected, not modified).
- **Note**: Guidance only; no project files were changed.















