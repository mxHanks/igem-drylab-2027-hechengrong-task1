load pre/3PTB.pdb, complex

# 复制出干净的受体
create receptor, polymer and not resn CA
create ligand, resn BEN

save docking/receptor.pdb, receptor
save docking/ligand.pdb, ligand

print cmd.count_atoms("receptor")
print cmd.count_atoms("ligand")

