# Figure 2: Vina mode 1 vs experimental crystal pose

# ---------- load ----------
load docking/receptor.pdb, receptor
load docking/ligand.pdb, crystal
load docking/vina_out.pdbqt, docked

# Vina 输出含 9 个 MODEL，拆分后 docked_0001 = mode 1
split_states docked
delete docked

# ---------- receptor ----------
hide everything, all
show cartoon, receptor
color grey60, receptor
set cartoon_transparency, 0.20, receptor
set cartoon_smooth_loops, 1

# ---------- custom colours ----------
set_color crystal_orange, [0.90, 0.62, 0.00]
set_color pred_blue,      [0.00, 0.45, 0.70]

# ---------- ligands ----------
show sticks, crystal
show sticks, docked_0001
color crystal_orange, crystal
color pred_blue, docked_0001

set stick_radius, 0.18
hide sticks, hydro

# 让预测 pose 半透明，避免完全盖住晶体 pose
set stick_transparency, 0.30, docked_0001

# ---------- view ----------
bg_color white
orient receptor
zoom crystal, 5

# ---------- render ----------
set ray_shadows, 1
set antialias, 2
set ray_opaque_background, 1
png figures/figure2.png, width=2400, height=1800, dpi=300, ray=1

