# Figure 3 v2
load docking/receptor.pdb, receptor
load docking/pose1.pdb, ligand

hide everything, all

# ---- protein context ----
show cartoon, receptor
color grey60, receptor
set cartoon_transparency, 0.45, receptor
set two_sided_lighting, 1
set ray_shadows, 0

# ---- pocket / key residues ----
select pocket, byres (receptor within 4.0 of ligand)
select keyres, pocket and resi 189+190+215+216+226

show sticks, keyres
show sticks, ligand

show lines, pocket and not keyres and sidechain
color grey80, pocket and not keyres

# ---- element colours ----
color grey60, keyres and elem C
color red,    keyres and elem O
color blue,   keyres and elem N
color yellow, keyres and elem S

color orange, ligand and elem C
color red,    ligand and elem O
color blue,   ligand and elem N

set stick_radius, 0.20
hide sticks, hydro

# ---- labels ----
python
cmd.label("resi 189 and name CG", '"%s%s" % (resn, resi)')
cmd.label("resi 190 and name OG", '"%s%s" % (resn, resi)')
cmd.label("resi 215 and name CB", '"%s%s" % (resn, resi)')
cmd.label("resi 216 and name CA", '"%s%s" % (resn, resi)')
cmd.label("resi 226 and name CA", '"%s%s" % (resn, resi)')
python end
set label_size, 15
set label_color, black

# ---- hydrogen bonds ----
distance hbonds, ligand, receptor, 3.5, mode=2
hide labels, hbonds*
set dash_color, black
set dash_width, 2.5
set dash_gap, 0.2
set dash_length, 0.3
set dash_round_ends, 1

# ---- view / render ----
bg_color white
orient ligand
zoom ligand, 5
set antialias, 2
bg_color white
set ray_opaque_background, 1
set ray_shadows, 0
set two_sided_lighting, 1
set cartoon_transparency, 0.25, receptor
png figures/figure3.png, width=2400, height=1800, dpi=300, ray=1
