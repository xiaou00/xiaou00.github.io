#import "../../template.typ": *
#import "../../abbrev.typ": *

#show: note

#let SmProj = math.sans("SmProj")
#let GrVect = math.sans("GrVect")

= 经典 Weil 上同调论

我们所说的 Weil 上同调论其实并不是一种具体的上同调, 而是对代数几何中, 一类良好的上同调理论的公理化.

#objective[
  我们将定义两种 Weil 上同调论:

  + *经典 Weil 上同调*将对应于 Chow 母题的理论;
  + *混合 Weil 上同调*将对应于现代的导出母题理论.
]

== 经典 Weil 上同调的构造

为了简化 Tate 扭转, 以及几何连通性的问题, 下面我们设 $k$ 是一个代数闭域, 而 $K$ 是一个特征零的系数域. 我们不要求 $char k = char K$, 例如可取 $k = overline(FF)_p$ 和 $K = QQ_ell$.

一个 *Weil 上同调论* (Weil cohomology theory) 首先是一个函子
$ H^* : SmProj_k^opp --> CAlg(GrVect_K) $
其中 $SmProj_k$ 是 $k$ 上的光滑射影概形的范畴, 而 $GrVect$ 则是分次 $K$-向量空间的范畴, 其代数就是分次 $K$-代数, 采用 Koszul 符号约定. 即
$ H^* (X) = plus.o.big_(i in ZZ) H^i (X) $

#construction(title:[Weil 上同调论的乘法])[
  首先 $GrVect_K$ 是一个对称幺半范畴, 其张量积定义为
  $ (V times.o W)^n = plus.o.big_(i+j=n) V^i times.o_K W^j $
  因此一个对象 $A in CAlg(GrVect_K)$ 自带乘法和单位映射
  $ mu : A times.o A --> A, quad eta : K[0] --> A $
  应用到 $A = H^* (X)$, 乘法就是*杯积* (cup product)
  $ smile : H^i (X) times.o_K H^j (X) --> H^(i+j) (X) $
  满足结合律, 单位律, 以及 Koszul 交换律 $alpha smile beta = (-1)^(i j) beta smile alpha$, 对于 $alpha in H^i (X), beta in H^j (X)$.
  并且对任意态射 $f : X --> Y$, 由于 $H^*(f)$ 是分次代数的同态, 有
  $ f^* (alpha smile beta) = f^* alpha smile f^* beta $
]

== (W1) 有限性与归一化

对于纯维数 $d$ 的 $X in SmProj_k$ 要求
$ dim_K H^i (X) < oo, quad forall i in ZZ $
且 $H^i (X) = 0$ 对于 $i < 0$ 和 $i > 2d$ 成立. 此外有
$ H^* (Spec k) simeq K[0] $
若 $X$ 还是几何连通的, 则要求单位映射给出同构 $K -->^~ H^0 (X)$. 对任意基域, 更一般的零次的归一化条件可以写成
$ H^0 (Spec Gamma(X, cal(O)_X)) -->^~ H^0 (X) $
同时要求上同调将无交并变为直积, 即
$ H^* (X cop Y) simeq H^* (X) times H^* (Y) $

== (W2) Künneth 公式

对任意 $X,Y in SmProj_k$, Künneth 公式要求投影映射诱导的典范态射
$
kappa_(X,Y) : H^* (X) times.o_K H^* (Y) &->^~ H^* (X times_k Y) \
a times.o b &|-> pr^*_X a smile pr^*_Y b 
$
是分次代数的同构, 逐次写出即
$ H^n (X times_k Y) simeq plus.o.big_(i+j=n) H^i (X) times.o_K H^j (Y) $
从范畴论的角度就是说忘掉代数结构后函子 $H^* : (SmProj_k^times)^opp -> GrVect_K^(times.o)$ 是一个强对称幺半函子.

特别地, 乘法也可以典范地从 Künneth 公式中恢复, 即
$ smile : H^* (X) times.o H^* (X) larr^(kappa_(X,X)) H^* (X times_k X) larr^(Delta^*_X) H^* (X) $

== (W3) Tate 扭转

指定一个一维 $K$-线性空间 $K(1) in sans(Pic)(Vect_K)$, 定义
$
K(n) = cases(
  K(1)^(times.o n) quad & n >= 0,
  (K(1)^or)^(times.o (-n)) quad & n < 0
)
$
并对任意线性空间记 $V(n) = V times.o_K K(n)$. 容易发现典范同构 $K(n) times.o_K K(m) simeq K(n+m)$. 特别地在整套 Weil 上同调公理下容易证明
$ K(-1) simeq H^2 (PP^1_k) $<tate-twist>

杯积诱导的映射可以延拓到 Tate 扭转上, 有
$ smile : H^i (X)(r) times.o_K H^j (X)(s) --> H^(i+j) (X)(r+s) $

== (W4) Poincaré 对偶

对于非空纯维数 $d$ 的 $X in SmProj_k$, Poincaré 对偶指定了一个*迹映射* (trace map)
$ integral_X : H^(2d)(X)(d) --> K $
并且要求杯积诱导的配对
$
H^i (X) times.o_K H^(2d-i)(X)(d) --> K, quad (alpha, beta) |-> integral_X alpha smile beta
$
是完美配对, 即诱导同构
$ H^i (X)^or simeq H^(2d-i)(X)(d) $

特别地若 $X$ 几何连通, 则 $H^(2d)(X) simeq K(-d)$. 迹映射还应当与 Künneth 相容, 即
$ integral_(X times_k Y) (alpha smile beta) = integral_X alpha integral_Y beta $

#corollary(title:[Gysin 前推])[
  设 $f:X->Y$, 且 $d = dim X$, $e = dim Y$. 通过 Poincaré 对偶, 可以将 $f^*$ 对偶化: 定义
  $ f_* : H^i (X) (r) --> H^(i+2(e-d))(Y)(r + e - d) $
  由下述等式唯一确定:
  $ integral_Y beta smile f_* alpha = integral_X f^* beta smile alpha $
  以及函子性 $(g compose f)_* = g_* compose f_*$.
]

== (W5) 代数闭链公理

对于每个 $X$, 指定闭链类映射
$ cl_X^r : CH^r (X)_QQ --> H^(2r) (X) (r) $
将余维数 $r$ 的代数闭链赋予一个 $2r$ 次的上同调类. 满足下述兼容性:

+ 与交积兼容, 即
  $ cl_X (alpha dot beta) = cl_X (alpha) smile cl_X (beta) $
  也就是说存在分次环的同态
  $ CH^* (X)_QQ --> plus.o.big_(r>=0) H^(2r)(X)(r) $
  右侧以 $r$ 分次.

+ 与拉回相容, 即
  $ cl_X (f^! alpha) = f^* cl_Y (alpha) $
  其中 $f^!$ 是光滑概形之间在 Chow 群上的拉回.

+ 与 Gysin 前推相容, 即
  $ cl_Y (f_* alpha) = f_* cl_X (alpha) $

+ 归一化条件, 即
  $ integral_(Spec k) cl[Spec k] = 1 $
  由此推出对任意零维闭链 $alpha in CH^d (X)_QQ$ 有
  $ integral_X cl_X (alpha) = deg(alpha) $

#remark[
  特别地, 由 $PP^1$ 上的有理点, 得到典范的同构 $K -->^~ H^2 (PP^1)(1)$, 恰好是前面 @tate-twist[] 的来源.
]

= Weil 上同调的推论和例子

== 投影公式

#theorem(title:[投影公式])[
  设 $H^* : SmProj_k^opp --> CAlg(GrVect_K)$ 是 Weil 上同调论, 则对任意态射 $f : X --> Y$ 有
  $ f_* (alpha smile f^* beta) = f_* (alpha) smile beta $
]

#proof[
  对任意次数适当的 $z$ 有
  $
  integral_Y f_* (alpha smile f^* beta) smile z = integral_X alpha smile f^* beta smile f^* z \ 
  = integral_X alpha smile f^* (beta smile z) = integral_Y f_* (alpha) smile beta smile z
  $
  由 Poincaré 对偶即证.
]

== 上同调映射几何化

#theorem[
  有同构
  $ H^(2 d_X) (X times Y) (d_X) simeq plus.o.big_i Hom_K (H^i (X), H^i (Y)) $
]

#proof[
  只需检查
  $
  H^(2d_X) (X times Y)(d_X) simeq plus.o.big_i H^(2d_X - i)(X)(d_X) times.o H^i (Y) \
  simeq plus.o.big_i H^i (X)^or times.o H^i (Y) simeq plus.o.big_i Hom_K (H^i (X), H^i (Y))
  $
]

这意味着任意保持次数的上同调映射都来自于乘积簇上的一个上同调类, 但这是否来源于代数闭链是一个非常深刻的问题.

== Weil 上同调的例子

下表是一些经典的 Weil 上同调论的例子, 以及其对应的基域和系数域.

#table(
  columns: 3,
  align: center,
  table.header(
    [上同调理论], [基域的条件], [系数域],
  ),
  [Betti 上同调], [$k arrow.hook CC$], [$QQ$],
  [代数 de Rham 上同调], [$char k = 0$], [$k$],
  [$ell$-进上同调], [$char k != ell$], [$QQ_ell$],
  [晶体上同调], [$char k = p$, $k$ 完美], [$W(k)[1/p]$],
  [刚性上同调], [$char k = p$, $k$ 完美], [$p$-进系数域 $K$],
)
