#import "../template.typ": *
#import "../abbrev.typ": *
#import "../refs.typ": *
#let ZZ = math.bb("Z")
#let QQ = math.bb("Q")
#let RR = math.bb("R")
#let CC = math.bb("C")
#let NN = math.bb("N")
#let FF = math.bb("F")
#let Fld = math.sans("Fld")
#show: note

= 设定与陈述

设 $L/K$ 是有限的 Galois 扩张, 记 $G = Gal(L/K)$, 并且 $L^times$ 具有自然的 $G$-作用, 定义为
$ sigma in G, b in L^times, quad sigma dot b = sigma(b) $
Galois 对应告诉我们 $(L^times)^G  =K^times$. 通过群上同调对应的上链复形
$ C^bullet (G,L^times) = [L^times -> Map(G,L^times) -> Map(G^2,L^times) -> ...] $
我们可以作出
$ Z^1 (G, L^times) = {c : G -> M | c(g h) = c(g) dot g(c(h))} $
对任意 $b in L^times$, 定义 $c_b (g) = g(b)/b$. 容易验证
$ c_b (g) dot g(c_b (h)) = g(b)/b dot g h(b)/g b = g h(b)/b = c_b (g h) $
于是可以定义
$ B^1 (G,L^times) = {c_b : G -> L^times | b in L^times} subset Z^1(G,L^times) $
从而
$ H^1(G,L^times) = frac(Z^1(G,L^times),B^1(G,L^times)) $

#theorem(title: [Hilbert 90])[
设 $L/K$ 是任意有限 Galois 扩张, 则 $H^1(Gal(L/K),L^times) = 0$.
]
#corollary(title: [Hilbert 90 经典形式])[
设 $L/K$ 是有限循环 Galois 扩张, 记 $Gal(L/K) = chevron.l sigma chevron.r$, 则对于 $a in L^times$, 下列条件等价:

+ $Nm_(L/K)(a) = 1$;
+ $exists b in L^times$, 使得 $a = sigma(b)/b$.
]
= Artin 线性无关性引理

#lemma(title: [Dedekind-Artin])[
设 $L,F$ 是域, 且 $sigma_1, ... , sigma_n : L->F$ 是两两不同的同态, 则它们作为函数在 $F$ 上线性无关, 即
$ sum_(i=1)^n a_i sigma_i (x) = 0, quad forall x in L ==> a_1 = ... = a_n = 0 $
] <lem-dedekind-artin>

#proof[
  反设存在非平凡的线性关系, 那么选取其中非零项数最少的一个
  $ sum_(i=1)^r a_i sigma_i (x) = 0, quad forall x in L $
  其中所有的 $a_i != 0$, 其中所有的 $a_i != 0$, 且显然 $r>=2$. 由于 $sigma_1 != sigma_r$, 存在 $y in L$ 使得 $sigma_1 (y) != sigma_r (y)$
  现在将原关系中的 $x$ 替换为 $x y$, 得到
  $ sum_(i=1)^r a_i sigma_i (x) sigma_i (y) = 0 $<form-1>
  另一方面, 将原本的关系乘以 $sigma_r (y)$ 得到
  $ sum_(i=1)^r a_i sigma_r (y) sigma_i (x) = 0 $<form-2>
  将 @form-1[] 减去 @form-2[], 得到
  $ sum_(i=1)^(r-1) a_i (sigma_i (y) - sigma_r (y)) sigma_i (x) = 0 $
  是一个非平凡的线性关系, 最多只有 $r-1$ 项, 与项数最小性矛盾.
]

= 原定理的证明

#proof[
  现在任取 $c in Z^1 (G, L^times)$, 构造 $K$-线性映射
  $ T : L -> L, quad T(x) = sum_(g in G) c(g)^(-1) g(x) $
  由@lem-dedekind-artin, 由于 $c(g)^(-1) != 0$, 有 $T != 0$, 因此存在 $x in L$ 使得
  $ b := T(x) = sum_(g in G)c(g)^(-1) g(x) != 0 $
  现在对任意 $h in G$ 利用 cocycle 条件 $c(h g) = c(h) h(c(g))$ 可得 $h(c(g)^(-1)) = c(h)c(h g)^(-1)$. 于是
  $ h(b) = sum_(g in G) h(c(g)^(-1)) h g(x) = sum_(g in G) c(h) c(h g)^(-1) h g(x) \
  = c(h) dot sum_(g in G) c(h g)^(-1) h g(x) = c(h) dot sum_(g in G) c(u)^(-1)u(x) = c(h) b $
  从而 $c(h) = h(b)/b$, 因此 $c in B^1 (G,L^times)$ 是一个余界, 从而有 $Z^1 (G,L^times) = B^1 (G,L^times)$, 从而上同调消失.
]


