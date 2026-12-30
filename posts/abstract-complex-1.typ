#let post = (
  title: "抽象复解析几何简介",
  date: "2026-12-28",
  summary: "",
  show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

= 复解析叠

#let AnSp = math.sans("AnSp")

设 $AnSp_CC$ 是经典的复解析空间的范畴, 一个*复解析空间*就是一个局部环化空间 $(X, cal(O)_X)$ 并要求其局部同构于某个
$ lr(
  (V(f_1,...,f_r), lr(frac(cal(O)_U,(f_1,...,f_r))|)_(V(f_1,...,f_r)))
), quad U subset CC^n quad "开集" $
若满足通常意义下的光滑性, 则称其为*复流形*. 现在我们想构造其上的叠理论, 自然是想构造出一个 Grothendieck 拓扑, 具体来说就是下面的构造:

#definition(title:[解析拓扑])[
  设 $X in AnSp_CC$, 称态射族 ${f_i : U_i -> X}_i$ 为一个*解析覆盖*, 是指:

  + 每个 $f_i$ 都是开嵌入;
  + 底层拓扑空间的映射 $product.co_(i) abs(U_i) -> abs(X)$ 是一个覆盖.

  该覆盖族生成的 Grothendieck 拓扑称为 $AnSp_CC$ 的*解析拓扑*.
]

#remark[
  更严格地, 我们可以定义 $h_X = Hom_(AnSp_CC)(-,X)$, 并称一个*筛*是一个子预层 $R arrow.hook h_X$, 并定义
  $ tau_"an" (X) = {R arrow.hook h_X : forall x in X, exists "开邻域" U in.rev x, quad (U arrow.hook X) in R} $
  可以验证这些信息确实给出了一个 Grothendieck 拓扑, 此处不作赘述.
]

为了方便, 我们直接给出 $oo$-范畴版本的定义:

#definition(title:[复解析叠])[
  一个预叠 $F : AnSp^opp_CC -> Ani$ 若满足对任意 $X in AnSp_CC$ 和覆盖筛 $R in tau_"an" (X)$, 限制
  $ Map(h_X,F) --> Map(R,F) $
  都是生象的等价, 则称 $F$ 是一个*复解析叠*. 复解析叠的 $oo$-范畴记 $An_CC$.
]

#remark[
  由 Yoneda 引理, 这等价于要求
  $ F(X) -->^~ lim_((U -> X) in R^opp) F(U) $
  显然在这个定义下, $An_CC$ 构成一个 $oo$-topos. 一般非导出情况下, 这就是我们讨论复解析几何的最大的舞台.
]

= 整函数代数 (EFCA)

如果你之前了解过诸如 $C^oo$-代数的概念, EFCA 的定义是类似的. 正如代数几何中的代数是多项式演算, 微分几何中的代数是光滑函数演算, 在复解析的世界中, 我们考虑的代数是整函数演算.

我们所用的核心理论工具是 #link("https://ncatlab.org/nlab/show/Lawvere+theory")[Lawvere 理论], 允许我们抽象并操作代数中的运算规则. 我们采用上述 nLab 链接中的标准定义.

设 $A$ 是一个含幺的交换 $CC$-代数, 对任意多项式 $f in CC[z_1,...,z_n]$ 我们都确定了一个典范的运算
$
f_A : A^n -> A, quad (a_1,...,a_n) mapsto f(a_1,...,a_n)
$
例如, 对于 $f(z_1,z_2) = z_1 + z_2$, $f_A$ 就是加法运算. 这些运算满足两个基本性质:

+ 所谓的*投影相容性*是指, 对于坐标函数 $pr_i : (z_1,...,z_n)|->z_i$, 总有
  $ (pr_i)_A (a_1,...,a_n) = a_i $
+ 所谓的*复合相容性*是指, 对任意多项式 $f in CC[z_1,...,z_n]$ 和 $g_1,...,g_n in CC[w_1,...,w_m]$, 总有
  $ (f(g_1,...,g_n))_A (a) = f_A ((g_1)_A (a),...,(g_n)_A (a)) $

关键的观察是, 这两个性质已经足以恢复交换 $CC$-代数的所有公理, 现在记 $cal(E)_n = cal(O)(CC^n) simeq "Hol"(CC^n,CC)$ 并约定 $cal(E)_0 = CC$, 我们可以作下定义

#let EFCA = math.sans("EFCA")

#definition(title:[整函数代数])[
  一个*整函数代数*是一个集合 $A$, 以及对每个 $n>=0$, 每个整函数
  $ f : CC^n --> CC quad ~>_"指定" quad Phi_f : A^n --> A $
  满足投影相容性和复合相容性. 整函数代数的范畴记为 $EFCA$.
]

#remark[
  等价地, $EFCA$ 也可以定义为一个函子范畴, 定义 $cal(T)_"ent"$ 为下述范畴:

  - 对象为 $CC^n$, $n>=0$;
  - 态射为全纯映射.

  即 $Hom_(cal(T)_"ent")(CC^n, CC^m) simeq cal(E)_n^m$. 通过 Lawvere 理论我们有
  $ EFCA simeq Fun^times (cal(T)_"ent", Set) $
]

我们可以典范地定义其理想, 张量积, 商和局部化等概念, 此处也不多赘述.

= Stein 空间

#let Stn = math.sans("Stn")

Stein 空间类比的就是复解析几何中的仿射概形的概念, 其定义如下:

#definition(title:[全纯凸包])[
  设 $X in AnSp_CC$, $K subset X$ 是紧子集, 定义其*全纯凸包*为
  $ hat(K)_(cal(O)(X)) = lr({
    x in X : abs(f(x)) <= sup_(y in K) abs(f(y)), quad forall f in cal(O)(X)
  }) $
]

#definition(title:[Stein 空间])[
  一个 Hausdorff, 第二可数的复解析空间 $X$ 称为*Stein 空间*, 是指满足下列条件:

  + *全纯可分性*要求对任意不同的点 $x,y in X$, 存在 $f in cal(O)(X)$ 使得 $f(x) != f(y)$;
  + *全纯凸性*要求对任意紧子集 $K subset X$, 其全纯凸包 $hat(K)_(cal(O)(X))$ 也是紧的;

  记 Stein 空间构成的 $AnSp_CC$ 的全子范畴为 $Stn$.
]

下面的定理是复解析几何中的一个经典定理, 初步揭示 Stein 空间的 "仿射性". 它是 Serre 仿射判据的复解析版本.

#theorem(title:[Cartan 定理 B])[
  复解析空间 $X$ 是 Stein 空间当且仅当对任意 $cal(F) in Coh(X)$, 有
  $ H^i (X,cal(F)) = 0 quad forall i>0 $
] <thm:cartan-b>

= 复解析代数--几何对偶

#let fp = $"fp"$
#let fg = $"fg"$
#let gfp = $"gfp"$

#objective(title:[复解析代数--几何对偶])[
  我们希望证明两个范畴的等价
  $ EFCA^(fp,opp) simeq Stn^gfp $<eq:complex-analytic-duality>
]

我们先来识别左边的范畴, 非常简单, 就是有限展示的整函数代数范畴, 一个 $A in EFCA^fp$ 是指存在整函数 $f_1,...,f_m in cal(O)(CC^n)$ 使得
$ A simeq cal(O)(CC^n) / (f_1,...,f_m) $

#claim[
  $EFCA^fp = EFCA^omega$, 即有限展示的整函数代数就是整函数代数范畴的紧对象. 并且由于 EFCA 是有限元的代数理论, 这直接导致范畴等价 $EFCA simeq Ind(EFCA^fp)$. 感兴趣的读者可自行证明这个断言.
]

现在我们来解释右边的构造

#definition(title:[有限可嵌入空间])[
  一个 Stein 空间 $X$ 称为*有限可嵌入的*, 是指存在自然数 $n$ 和全纯闭嵌入 $i : X arrow.hook CC^n$. 也就是存在凝聚理想层 $cal(I) subset cal(O)_(CC^n)$ 使得
  $ X simeq (V(cal(I)), i^(-1)(cal(O)_(CC^n)/cal(I))) $
  记这样的全子范畴为 $Stn^"fe"$.
]

#definition(title:[整体有限表示])[
  一个 Stein 空间 $X$ 称为*整体有限表示的*, 是指存在自然数 $n,r$, 闭嵌入 $i : X arrow.hook CC^n$ 和有限多个整函数 $f_1,...,f_r in cal(O)(CC^n)$, 使得 $X$ 的定义理想层满足
  $ cal(I)_X = f_1 cal(O)_(CC^n) + ... + f_r cal(O)_(CC^n) $
]

#remark[
  用人话 (存疑) 来说, 就是存在正合列
  $ cal(O)^(plus.o r)_(CC^n) rarr^((f_1,...,f_r)) cal(O)_(CC^n) --> i_* cal(O)_X --> 0 $
  或是存在全纯映射 $f : CC^n --> CC^r$ 使得下图是 $AnSp_CC$ 的拉回方形:
  #diagram(
    spacing: 24pt,
    node((0, 0), $X$),
    node((1, 0), $CC^n$),
    node((0, 1), $*$),
    node((1, 1), $CC^r$),
    edge((0, 0), (1, 0), "->"),
    edge((0, 0), (0, 1), "->"),
    edge((1, 0), (1, 1), $f$, label-side: right, "->"),
    edge((0, 1), (1, 1), $0$, label-side: bottom, "->"),
    pullback(),
  )
]

下面是我们本章的核心结论

#theorem(title:[Stein 对偶])[
  有范畴等价
  $ Gamma(-,cal(O)) : Stn^(gfp,opp) -->^~ EFCA^fp $
]

#proof[
  对任意整映射 $f : CC^n -> CC^m$, 记其解析零空间为 $X = V(f)$, 由凝聚层的正合列
  $ cal(O)^(plus.o m)_(CC^n) rarr^f cal(O)_(CC^n) --> i_* cal(O)_X --> 0 $
  以及@thm:cartan-b[Cartan 定理 B], 全局截面函子是正合的, 故而 $cal(O)(X) simeq cal(O)(CC^n)/(f_1,...,f_m)$. 由两边对于有限表示性的约束, 该函子良定且本质满. 另一方面对任意复解析空间 $Y$, 由零空间与自由 efca 的泛性质, 有自然的双射
  $
  Hom_(AnSp_CC) (Y, X) simeq {a in cal(O)(Y)^n | f(a) = 0} \
  simeq Hom_(EFCA) (cal(O)(CC^n)/(f_1,...,f_m), cal(O)(Y)) simeq Hom_(EFCA) (cal(O)(X), cal(O)(Y))
  $
  就证明了全忠实性, 因此我们得到了所需的范畴等价.
]

= 谱空间

考虑复解析叠的范畴 $An_CC$, 对任意 $A in EFCA$, 我们可以定义其谱空间
$ AnSpec A : X |-> Hom_(EFCA)(A, cal(O)(X)) $
显然是一个复解析叠, 显然 $AnSpec : EFCA^opp --> An_CC$ 是一个函子.

#proposition[
  对任意 $X in Stn^gfp$, 有自然等价
  $ AnSpec Gamma(X,cal(O)) simeq X $
]

这个命题的证明无非是一些 Yoneda 技巧.

#example[
  例如对于 $DD = {z in CC : abs(z) < 1}$, 有
  $ DD simeq AnSpec cal(O)(DD) $
  我们可以将不等式 $abs(z) < 1$ 编码成有限多个整函数方程: 为此我们构造两个奇形怪状的全纯函数
  $ f(z) = sum_(k=0)^oo 4^(2k)z^(16^(2k)), quad g(z) = sum_(k=0)^oo 4^(2k+1)z^(16^(2k+1)) $
  它们的收敛半径都是 1. 考虑映射
  $ iota : DD -> CC^3, quad z |-> (z,f(z),g(z)) $
  我们现在断言 $iota$ 是一个闭嵌入, 为此我们只需要证明
  $ lim_(abs(z)->1^-) max{abs(f(z)), abs(g(z))} = +oo $<eq:limit-fz-gz-01>
  为什么这样就能推出闭嵌入?

  首先由于第一坐标是 $z$, 存在第一坐标投影
  $ pr_1 : CC^3 --> CC $
  满足 $pr_1 compose iota = id_DD$, 其中将投影限制到像上, 这告诉我们 $iota$ 是到其像上的双全纯映射. 只需要证明其像在 $CC^3$ 中闭即可, 记 $Z = iota(DD)$, 任取 $Z$ 中的收敛序列
  $ (z_n f(z_n), g(z_n)) --> (a,b,c) in CC^3 $
  只需要证明 $(a,b,c) in Z$ 即可. 而由于 $z_n -> a$ 且 $abs(z_n) <=1$ 得到 $abs(a) <=1$. 若 $abs(a) < 1$, 则由全纯函数的连续性, 有
  $ (a,b,c) = lim_(n->oo) (z_n,f(z_n),g(z_n)) = (a,f(a),g(a)) in Z $
  若 $abs(a) = 1$, 此时由@eq:limit-fz-gz-01 会与收敛性
  $ max{abs(f(z_n)), abs(g(z_n))} -> max{abs(b), abs(c)} < +oo $
  矛盾, 因此 $(a,b,c) in Z$, 这就证明了 $Z$ 是闭的.

  对于@eq:limit-fz-gz-01, 令 $t = -log abs(z)$, 选取整数 $n >=0$ 满足
  $ frac(1,16) < 16^n t <= 1 $
  取 $h = f$ 或 $h = g$, 使得其包含第 $n$ 项 $4^n z^(16^n)$, 该项的模满足
  $ 4^n abs(z)^(16^n) >= 4^n e^(-1) $
  从而余项的模的和至多为
  $ 4^n lr((sum_(j>=1)16^(-j) + sum_(j>=1)16^j e^(-16^(2j-1)))) < frac(4^n,16) $
  当 $abs(z) -> 1^-$, 有 $n -> oo$, 断言成立.
]

= 复解析叠: 点函子

我们可以验证, $(Stn,tau_"an")$ 和 $(AnSp_CC,tau_"an")$ 给出的 Grothendieck 拓扑是等价的, 因此我们有自然的全忠实函子, 因此一个复解析叠 $X in An_CC$ 总能视作一个满足下降条件的函子
$ X : EFCA^fp --> Ani $
其中 $X(A)$ 应当理解成 $X$ 的 $A$-值点, 与代数几何中的直觉一致.

= 解析化

限制函子给出遗忘函子
$ U : EFCA --> CAlg_CC $
其具有左伴随 $F : CAlg_CC --> EFCA $, 满足
$ Hom_EFCA (F(A),B) simeq Hom_(CAlg_CC)(A,U(B)) $
更具体地还有
$ F lr((frac(CC[x_1,...,x_n],(f_1,...,f_r)))) simeq frac(cal(O)(CC^n), (f_1,...,f_r)) $
对于预叠, 直接预复合
#diagram(spacing: (38.76pt, 34.57pt), {
  node((0.5, -0.866025), [$EFCA^fp$])
  node((1.5, -0.866025), [$CAlg_CC$])
  node((1.006, 0), [$Ani$], name: <spaces>)
  edge(
    (rel: (-0.15em, 0pt), to: (1.5, -0.866025)),
    (rel: (0.065em, 0pt), to: <spaces>),
    [$X$], label-side: bottom + right, "->",
  )
  edge(
    (rel: (0.2em, 0pt), to: (0.5, -0.866025)),
    (rel: (-0.065em, 0pt), to: <spaces>),
    [$U^*X$], label-side: bottom + left, "->",
  )
  edge((0.5, -0.866025), (1.5, -0.866025), [$U$], label-side: top, "->")
})
后叠化, 即得到函子 $(-)^"an":St_CC --> An_CC$, 将代数叠视作复解析叠.

#theorem(title:[GAGA])[
  对任意代数叠的态射 $f : X -> Y$, 诱导了凝聚层范畴的交换图
  #diagram(spacing: 24pt, {
    node((1, -1), [$Coh^- (X)$])
    node((1, 0), [$Coh^- (Y)$])
    node((2, -1), [$Coh^- (X^"an")$])
    node((2, 0), [$Coh^- (Y^"an")$])
    edge((1, -1), (2, -1), [$(-)^"an"$], label-side: top, "->")
    edge((1, 0), (2, 0), [$(-)^"an"$], label-side: bottom, "->")
    edge((1, -1), (1, 0), [$f_*$], label-side: left, "->")
    edge((2, -1), (2, 0), [$(f^"an")_*$], label-side: right, "->")
  })
]
