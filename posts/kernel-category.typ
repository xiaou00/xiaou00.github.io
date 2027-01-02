#let post = (
  title: "积分核与 Lu-Zheng 范畴",
  date: "2027-1-2",
  summary: "",
  show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

#let LZ = math.sans("LZ")

= 积分核的初等理解

#example[
  我们先来看一个线性代数里的例子. 设 $X, Y$ 都是有限的集合, $k^X$ 和 $k^Y$ 都是有限维的线性空间, 其元素理解为映射 $f : X -> k$ 和 $g : Y -> k$. 考虑线性映射 $T : k^X --> k^Y$ 由一个矩阵决定, 也就是一个函数 $K : X times Y --> k$. 具体而言
  $ T_K (f)(y) = sum_(x in X) f(x) K(x,y) $
  此时称 $K$ 为这个线性映射的*积分核*.

  现在给定两个核
  $ K : X times Y --> k, quad L : Y times Z --> k $
  复合线性映射满足
  $
  T_L (T_K (f))(z) = sum_(y in Y) T_K(f)(y) L(y,z) \ 
  = sum_(x in X) f(x) lr((
    sum_(y in Y) K(x,y) L(y,z)
  ))
  $
  于是我们定义核的*卷积*为
  $ (K * L) (x,z) = sum_(y in Y)K(x,y)L(x,y) $
  这就使得 $T_(K * L) = T_L compose T_K$.
]

#example[
  第二个例子来自积分理论, 设 $X, Y, Z$ 都是测度空间, 函数是可积函数 $f : X -> RR$. 核是可积函数 $K : X times Y -> RR$. 将求和替换成积分就得到积分变换
  $ T_K (f)(y) = integral_X f(x) K(x,y) dif mu_Y (y)  $
  核的卷积为
  $ (K * L)(x,z) = integral_Y K(x,y)L(y,z) dif mu_Y (y) $
  在满足 Fubini 定理等条件下, 仍然有 $T_(K * L) = T_L compose T_K$.
]

#example[
  第三个例子是 *Fourier--Mukai 变换*. 设 $X, Y, Z$ 是域 $k$ 上的光滑射影簇, $pr_i, pr_(i j)$ 表示相应的投影. 核 $K in Dcat^b_"coh" (X times_k Y)$ 定义了积分变换
  $ T_K (F) = bold("R")pr_(2,*) (bold("L")pr_1^* F dtens K) $
  给定核 $L in Dcat^b_"coh" (Y times_k Z)$, 核的卷积为
  $ K * L := bold("R")pr_(13,*) (bold("L")pr_12^* K dtens bold("L")pr_23^* L) $
  由基变换和投影公式, 仍有 $T_(K * L) simeq T_L compose T_K$.
]

= 六函子与核

设 $C$ 是具有有限极限的 $oo$-范畴, $bold(E)$ 是 $C$ 中的一类态射. 假设 $bold(E)$ 包含所有等价, 并在复合, 基变换和取相对对角态射下封闭.

以下在 $(C, bold(E))$ 上固定一个*六函子形式体系*, 即松对称幺半函子
$ Dcat : Span(C, bold(E))^(times.o) --> Cat_oo^times, quad (X <--^f W -->^g Y) |-> g_! f^* $
其中 $f$ 任意, $g in bold(E)$, $Span(C, bold(E))$ 的张量积由 $C$ 中的积诱导. 要求 $f^*$, $g_!$ 以及各 $Dcat(X)$ 中的张量函子 $- times.o M$ 均有右伴随.

记 $*$ 为终对象. 下文作为核的源和靶的对象 $X$ 均满足 $(X -> *) in bold(E)$. 于是积的投影和对角态射 $Delta_X : X -> X times X$ 都属于 $bold(E)$, 可以沿它们作 $!$-推出.

称 $Dcat(X times Y)$ 为从 $X$ 到 $Y$ 的*核范畴*. 一个核 $K in Dcat(X times Y)$ 诱导*积分变换*
$ Phi_K : Dcat(X) --> Dcat(Y), quad Phi_K (cal(F)) = pr_(Y,!)(pr_X^* cal(F) times.o K) $<eq:def-integral-transform>
记三重积到各二重积的投影为
#align(center, diagram(spacing: 32pt, {
	node((0, -1), [$X times Y times Z$])
	node((-1, 0), [$X times Y$])
	node((0, 0), [$X times Z$])
	node((1, 0), [$Y times Z$])
	edge((0, -1), (-1, 0), [$pr_(12)$], label-side: false, "->")
	edge((0, -1), (0, 0), [$pr_(13)$], label-side: true, "->")
	edge((0, -1), (1, 0), [$pr_(23)$], label-side: true, "->")
}))

#definition(title:[核 & 卷积])[
  对于核 $K in Dcat(X times Y), L in Dcat(Y times Z)$, 定义它们的*卷积*为
  $ K *_Y L := pr_(13,!) (pr_12^* K times.o pr_23^* L) $
  这诱导了一个双函子
  $ *_Y : Dcat(X times Y) times Dcat(Y times Z) -> Dcat(X times Z) $
]

可以验证, 核的卷积对应积分变换的复合

#proposition[
  对于 $K in Dcat(X times Y), L in Dcat(Y times Z)$, 有自然同构
  $ Phi_(K *_Y L) simeq Phi_L compose Phi_K $
]

#proof[
  对任意 $cal(F) in Dcat(X)$, 沿 $Y times Z -> Y$ 作基变换, 再对 $pr_23$ 和 $pr_13$ 应用投影公式, 得
  $
    Phi_L (Phi_K (cal(F))) &simeq pr_(3,!) (pr_1^* cal(F) times.o pr_12^* K times.o pr_23^* L) \
    &simeq pr_(Z,!) (pr_X^* cal(F) times.o (K *_Y L)) \
    &= Phi_(K *_Y L) (cal(F)).
  $
]

#proposition(title:[卷积的结合律])[
  对于 $K in Dcat(X times Y), L in Dcat(Y times Z), M in Dcat(Z times W)$, 有自然同构
  $ (K *_Y L) *_Z M simeq K *_Y (L *_Z M) $
]

#proof[
  在 $X times Y times Z times W$ 上, 将 $pr_14$ 经 $pr_134$ 分解, 即先沿 $Y$ 推出. 由基变换和投影公式, 得
  $ (K *_Y L) *_Z M simeq pr_(14,!) (pr_12^* K times.o pr_23^* L times.o pr_34^* M) $
  同理, 将 $pr_14$ 经 $pr_124$ 分解, 即先沿 $Z$ 推出, 右端便自然等价于 $K *_Y (L *_Z M)$.
]

= 卷积的单位元

我们来思考卷积的单位元具有什么样的性质: 对矩阵乘法而言, 单位元是 Kronecker delta
$ delta(x,y) = cases(1 quad & x = y, 0 quad & x != y) $
积分变换的单位元则是 Dirac delta 函数
$ delta(x,y) = cases(oo quad & x = y, 0 quad & x != y) $
那几何中的单位核该怎么理解? 

#definition(title:[卷积单位])[
  沿对角态射 $Delta_X : X --> X times X$ 推出张量单位, 定义*卷积单位*
  $ II_X := Delta_(X,!) bold(1)_X in Dcat(X times X) $
  其中 $bold(1)_X$ 是 $Dcat(X)$ 的张量单位.
]

对于 $K in Dcat(X times Y)$, 由基变换和投影公式有
$ II_X *_X K simeq K simeq K *_Y II_Y. $
因为
$
Phi_(II_X) (cal(F)) = pr_(2,!) (pr_1^* cal(F) times.o Delta_(X,!) bold(1)_X) \
simeq pr_(2,!) Delta_(X, !) (Delta_X^* pr_1^* cal(F) times.o bold(1)_X) simeq cal(F)
$

= Lu--Zheng 范畴

#definition(title:[Lu--Zheng 范畴])[
  对六函子形式体系 $Dcat : Span(C, bold(E))^(times.o) -> Cat_oo^times$ 和对象 $S in C$, 定义 *Lu--Zheng 范畴*是一个 $(oo,2)$-范畴
  $ LZ(Dcat,S) $
  其范畴结构如下:

  + 对象是满足 $(X -> S) in bold(E)$ 的 $S$-对象 $X in C_(\/S)$.
  + 态射 $X -> Y$ 是 $Dcat(X times_S Y)$ 中的一个积分核.
  + 2-态射是 $Dcat(X times_S Y)$ 中的一个 1-态射, 其复合给出 $LZ(Dcat,S)$ 的垂直复合.
  + 态射的复合由相对于 $S$ 的卷积给出, 单位元是卷积单位 $II_X$.
  + 2-态射的水平复合由 $*_Y$ 的双函子作用给出.
]

#remark[
  $LZ(Dcat,S)$ 是对称幺半 $(oo,2)$-范畴. 对象的张量积为 $X times.o Y := X times_S Y$, 张量单位为 $S$. 核 $K : X -> Y$ 和 $L : X' -> Y'$ 的张量积为外张量积
  $ K times.square L := pr_13^* K times.o pr_24^* L : X times_S X' --> Y times_S Y' $
  对称同构由交换映射 $X times_S Y --> Y times_S X$ 的图像核给出.
]
