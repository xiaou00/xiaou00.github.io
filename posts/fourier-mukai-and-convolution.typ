#let post = (
title: "Fourier-Mukai 变换",
date: "2027-1-2",
summary: "",
show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

= 从经典 Fourier 变换出发

#let LCA = math.sans("LCA")
#let CA = math.sans("CA")
#let DA = math.sans("DA")

回顾经典的 Fourier 变换, 给定了一个 LCA 群 $G$, 我们可以定义其 *Pontryagin 对偶*为
$ hat(G) := "Cont"(G,U(1)) $
其中 $U(1) = {z in CC : abs(z) = 1}$ 是一阶酉群. 并且 Pontryagin 对偶诱导了一个自反的范畴等价
$ hat((-)) : LCA^opp -->^~ LCA $
进一步作用在紧致 Abel 群上时诱导和离散 Abel 群的反变等价
$ hat((-)) : CA^opp -->^~ DA $
局部紧 Abel 群上有唯一确定的 Haar 测度 (在相差一个常数倍的意义下), 于是我们可以定义 Fourier 变换

#definition(title:[Fourier 变换])[
  *Fourier 变换*定义为 Banach 代数同态
  $ cal(F) : (L^1(G), *) &-> (C_0 (hat(G)), dot) \
  f &|-> hat(f)(chi) = integral_G f(x)chi(x) d x $
]

Plancherel 定理表明 Fourier 变换可以延拓为一个 Hilbert 空间酉同构
$ cal(F) : L^2 (G) -->^~ L^2 (hat(G)) $
并且 Fourier 变换还满足函子性, 即与连续群同态 $phi : G_1 -> G_2$ 和诱导的连续映射 $hat(phi) : hat(G_2) -> hat(G_1)$ 交换

现在端详前面对 Fourier 变换的讨论: 考虑典范的配对
$ ev : G times hat(G) --> U, quad (x,chi) |-> chi(x) $
接着考虑投影映射
$ G <--^p G times hat(G) -->^q hat(G) $
那么 Fourier 变换可以写作
$ cal(F)(f) = q_! (p^* f dot ev) $
其中 $q_!$ 表示沿着纤维关于 Haar 测度的积分. 也就是说, Fourier 变换的本质可以看作拉回, 乘法和推出三个操作的组合.snap

#let AV = math.sans("AV")

现在, 设 $A in AV_k$ 是 $k$ 上的 Abel 簇, 我们希望建立其 Fourier 理论, 而这就是所谓的 *Fourier-Mukai 变换*.

= Barsotti--Weil 公式

设 $A$ 是域 $k$ 上的 Abel 簇, 其对偶 Abel 簇记为 $A^or = Pic^0_(A/k)$, 那么有定理

#theorem(title:[Barsotti--Weil 公式])[
  存在典范的 Abel 群层同构
  $ A^or simeq underline(Ext)^1 (A, GG_m) $
  这里的 $Ext$ 在 fppf 拓扑下计算. 特别地
  $ Pic^0_(A/k)(k) simeq Ext^1_k (A, GG_m) $
]

= Poincaré 线丛

直接考虑代数群同态 $A --> GG_m$ 会遇到困难, 由于 $GG_m$ 仿射, 而 $A$ 紧合且几何整, 有 $Hom(A,GG_m) = 0$. 于是我们考虑将特征标范畴化: 在叠的范畴中, 我们知道
$ Hom(A,B GG_m), quad B GG_m := [*\/GG_m] $
分类所有的线丛. 自然的想法就是将特征标推广到 $A$ 上的线丛: 给定一个 $k$-点 $x : Spec k -> A$, 也就是 Abel 群 $A(k)$ 的一个元素, 记 $L_x = x^* L$ 是一个一维 $k$-空间. 经典的特征标满足
$ chi(x + y) = chi(x)chi(y) $
在 Abel 簇的情形下, 将乘法替换成张量积, 就得到
$ L_(x+y) simeq L_x times.o_k L_y $
因此特征标的几何对应物应该是具有上述乘法结构的线丛. 若记 $m : A times A -> A$ 是加法态射, 这一个条件可以整体地写成
$ m^* L simeq pr_1^* L times.o pr_2^* L $

#definition(title:[Poincaré 线丛])[
  定义 *Poincaré 线丛* $P_A$ 是 $A times_k A^or$ 上的唯一到同构的线丛, 由下述条件确定:

  + *泛性*要求对任意 $alpha in A^or (overline(k))$ 有
    $ P_A |_(A_(overline(k)) times {alpha}) simeq cal(L)_alpha $
    其中 $cal(L)_alpha$ 是 $A_(overline(k))$ 上由 $alpha$ 对应的线丛.
  + *归一化*要求
    $ P_A |_({0_A} times A^or) simeq cal(O)_(A^or), quad P_A |_(A times {0_(A^or)}) simeq cal(O)_A $
]

现在我们建立了 Fourier--Mukai 变换的基本工具, 就是 Barsotti--Weil 公式和 Poincaré 线丛. 下面我们将对比经典 Fourier 分析和代数几何中的 Fourier-Mukai 变换

#table(
  columns: (auto, auto),
  table.header(
    [经典 Fourier 分析], [代数几何],
  ),
  [局部紧阿贝尔群 $G$], [阿贝尔簇 $A$],
  [对偶群 $hat(G)$], [对偶阿贝尔簇 $A^or$],
  [函数 $f$], [凝聚层复形 $F$],
  [泛特征标], [Poincaré 线丛],
  [乘法], [导出张量积],
  [积分], [导出整体截面],
  [沿纤维积分], [导出推出],
)

我们可以轻易地定义 Fourier--Mukai 变换

#definition(title:[Fourier--Mukai 变换])[
  Poincaré 线丛 $P$ 定义了一个函子
  $
  Phi_P : Dcat^b_"coh"(A) --> Dcat^b_"coh" (A^or), quad F |-> bold("R")pr_(2,*) (bold("L")pr_1^* F dtens P)
  $
  称之为 *Fourier--Mukai 变换*.
]

#theorem(title:[Mukai 定理])[
  Fourier--Mukai 变换是一个范畴等价
  $ Phi_P : Dcat^b_"coh"(A) -->^~ Dcat^b_"coh" (A^or) $
]
