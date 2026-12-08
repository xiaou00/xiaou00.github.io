#import "../../template.typ": *
#import "../../abbrev.typ": *
#import "../../refs.typ": *
#let Fld = math.sans("Fld")
#show: note

= 群上同调基础


群上同调可以通过多种角度等价地理解. 最简单的方式是通过 $ZZ[G]$-模来刻画: 我们知道有范畴等价
$ Mod_(ZZ[G]) simeq ["B"G,Ab] $
刻画具有 $G$-作用的 Abel 群. 其中 $ZZ$ 天然构成一个 $ZZ[G]$-模, 其作用是平凡的. 对应于函子 $*|->ZZ,g|-> id_ZZ$.

#definition(title: [群上同调])[
定义群 $G$ 关于系数模 $M in Mod_(ZZ[G])$ 的 $n$ 阶*群上同调* (group cohomology) 为
$ H^n (G, M) := Ext^n_(ZZ[G]) (ZZ, M) = bold("R")^n (-)^G (M) $
]
其中 $(-)^G : Mod_(ZZ[G]) -> Ab$ 是取 $G$-不动点的函子, 其右导出函子就是群上同调. 从导出范畴的角度理解, 群上同调复形定义为
$ bold("R")Gamma(G,M) = RHom_(ZZ[G]) (ZZ,M) $
显示地,  我们可以定义复形
$ C^n (G,M) := Map(G^n, M), quad C^0(G,M) = M $
定义微分 $d : C^n (G,M) -> C^(n+1)(G,M)$ 为
$ (d f)(g_1,...,g_(n+1)) = g_1 f(g_2,...,g_(n+1)) \ + sum_(i=1)^n (-1)^i f(g_1,...,g_(i)g_(i+1),...,g_(n+1)) + (-1)^(n+1) f(g_1,...,g_n) $
可以验证 $d^2 = 0$, 于是得到上链复形
$ C^bullet (G,M) = [M -> Map(G,M) -> Map(G^2,M) -> ...] $
群上同调就是这个链复形的链复形上同调, 具体证明暂略.

= Hilbert 90 定理

见 #pedia("Hilbert 90").

#theorem(title: [Hilbert 90])[
设 $L/K$ 是任意有限 Galois 扩张, 则 $H^1(Gal(L/K),L^times) = 0$.
]

= Tate 上同调


