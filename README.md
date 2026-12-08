
# 项目介绍

本项目为 JLU-CPiGEM2027DryLabTechnicalAssessment.pdf 的 task1 内容。

## Installed Software

### PyMOL

[PyMOL 官网](https://pymol.org/)，安装方式：

```bash
sudo apt install pymol
```

### AutoDock Vina

[AutoDock Vina Github](https://github.com/forlilab/AutoDock-Vina)，使用 Release 版本。

### OpenBabel

[OpenBabel 官网](https://openbabel.org/index.html)，安装方式：

```bash
sudo apt install openbabel
```

注意其 cli 名称为 obabel

### Workflow

1. 安装上述的工具
2. 在 [RSCB 的 3PTB 界面](https://www.rcsb.org/structure/3PTB) 下载 PDB 格式文件
3. 使用 PyMOL 将配体 (Ligand / Small molecule) 和蛋白质 (Protein / Receptor) 的模型分离
4. 使用 OpenBebel 将模型转换为 pdbqt 格式，让 vina 可以识别
5. 通过指定一个立方网格框及其中心坐标和边长来定义 Vina 的搜索空间。将中心设置为原始配体的几何中心，并使盒子略大于配体的最长尺寸（通常 22–26 Å 足够）
6. 通过 AutoDock Vina 分析候选 pose
7. 对比最佳候选与原配体，使用 OpenBabel 分析 RMSD ，并用 PyMOL 查看位置差异生图
8. 核对验收


# 问题回答

## 1. In three to five sentences, explain what re-docking is actually validating.

re-docking 可以通过对比从蛋白质-配体复合物中提取的配体和需要验证的分子与蛋白质的结合的位置差异，验证分子的对接方法和参数是否可靠。

## 2. What RMSD did you obtain? Based on the 2 Å convention, was the reproduction successful?

不同的预测 pose 和实验 pose 的 RMSD 不同，我使用 Autodock Vina 得到了多种预测的 pose：

```text
mode |   affinity | dist from best mode
     | (kcal/mol) | rmsd l.b.| rmsd u.b.
-----+------------+----------+----------
   1       -6.198          0          0
   2       -6.193    0.03742      1.601
   3        -5.04      2.649      3.849
   4       -4.948      2.709      3.534
   5       -4.699      11.16       11.3
   6       -4.226      9.487      9.812
   7        -4.03      1.951      3.084
   8       -3.869       9.76      10.12
   9       -3.807      3.345      4.151

（AI 对结果的解读说，1 和 2 的区别仅有两个脒基氮原子互换了，基本等效）
```

我选择 mode 1 进行 RMSD 的计算，得到：**mode1 的 RMSD = 0.1306Å**

远低于 2 埃，所以很成功。

## 3. Which step took the longest to resolve, and how did you ultimately overcome it?

我觉得让我耗时最长的是三个工具的使用。最初我想用传统的 RTFM STFW 去完成这一份考核，但是在完全陌生的工具与一些专业名词面前推进得还是比较困难。因为时间剩余得不多，所以我还是借助 LLM 去教导我工具的使用方法，解读其 cli 命令与配置的含义等等。

# 参考文献

- Forli, S., Huey, R., Pique, M. E., Sanner, M. F., Goodsell, D. S., & Olson, A. J. (2016). Computational protein–ligand docking and virtual drug screening with the AutoDock suite. Nature protocols, 11(5), 905-919.