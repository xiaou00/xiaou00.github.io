#let post = (
  title: "The Magic of $PrL$",
  date: "2026-12-17",
  summary: "",
  show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

#let End = math.sans("End")

= 正则基数、紧对象与可及范畴

小可呈示 $oo$-范畴的 $oo$-范畴, 这个范畴记作 $PrL$, 通常也简作 $Pr$. 我们研究 $Pr$ 的目的是为了能将大量典型的范畴, 例如一些代数范畴, 导出范畴, 以及几何对象的范畴 ($oo$-topos) 纳入一个范畴论框架中研究.

要描述 $Pr$ 中的对象, 我们先从正则基数、滤过范畴和紧对象说起.

== 正则基数

#definition(title:[正则基数])[
  一个无限基数 $kappa$ 称作一个#term([正则基数],[regular cardinal]), 是指对任意集合族 $(A_i)_(i in I)$ 满足 $abs(I) < kappa$ 和 $abs(A_i) < kappa$, 都有 $lr(abs(union.big_(i in I) A_i)) < kappa$.
] <geo:regular-cardinal>

#remark[
  等价地, 这个条件可以写成 $"cf"(kappa) = kappa$, 其中 $"cf"$ 表示共尾数.
]

#example[
  例如 $aleph_0$ 是正则的, 因为有限个有限集合的并集仍然是有限的.
]

下文中, 我们将使用 $kappa$ 来表示一个正则基数.

== $kappa$-小范畴

#definition(title:[$kappa$-小范畴])[
  一个普通范畴 $cal(C)$ 称之为#term([$kappa$-小范畴],[$kappa$-small category]), 是指其全体态射的集合是 $kappa$-小的.
] <geo:small-category>

#remark[
  称一个范畴是*本质 $kappa$-小的*是指它与一个 $kappa$-小范畴同构.
]

对于任何不可数的正则基数, 在 $oo$-范畴中, 我们可用以下条件来刻画 $kappa$-小性:

+ 对象的等价类的集合基数小于 $kappa$;
+ 对任意 $x, y in cal(C)$, 有 $abs(pi_0 Map_(cal(C))(x,y)) < kappa$;
+ 对任意基点 $f$ 和 $n>=1$ 有 $abs(pi_n ((Map)_(cal(C))(x,y),f)) < kappa$.

#remark[
  对于 $kappa = aleph_0$, 有限 ($kappa$-小) $oo$-范畴由
  $ [0] = {*}, quad [1] = {0 -> 1} $
  在 $Cat_oo$ 中取有限余极限生成.
]

== $kappa$-滤过范畴

#definition(title:[$kappa$-滤过范畴])[
  一个 $oo$-范畴 $cal(I)$ 称之为 #term([$kappa$-滤过范畴],[$kappa$-filtered category]), 是指对任意 $kappa$-小的图表 $F : cal(K) -> cal(I)$ 都存在余锥, 也就是延拓
  #align(center, diagram(alt: "图表 F 从范畴 K 延拓到右锥, 给出以 F 为底的余锥.", spacing: (24pt, 27.85pt), {
    node((-1, 0), [$cal(K)$])
    node((0, 0), [$cal(K)^triangle.r$])
    node((-0.5, 0.866025), [$cal(I)$])
    edge(
      (rel: (0.03em, 0pt), to: (-1, 0)),
      (rel: (-0.02em, 0pt), to: (-0.5, 0.866025)),
      [$F$], label-side: bottom + left, "->",
    )
    edge(
      (rel: (-0.065em, 0pt), to: (0, 0)),
      (rel: (0.02em, 0pt), to: (-0.5, 0.866025)),
      [$overline(F)$], label-side: bottom + right, "->",
    )
    edge((-1, 0), (0, 0), "->")
  }))
  其中 $K^triangle.r = K star Delta^0$.
] <geo:filtered-category>

当我们取 $kappa = aleph_0$ 时, 我们简称之为*滤过范畴*.

#proposition[
  对于普通范畴 $cal(I)$, 滤过的条件等价于:

  + $cal(I)$ 非空;
  + 对任意两个对象 $i,j in cal(I)$ 都有共同后继 $i -> k <- j$;
  + 对任意两个平行态射 $f,g : i arrows j$ 都存在一个态射 $h : j -> k$ 使得 $h compose f = h compose g$.
]

#example[
  $(NN, <=)$ 是滤过范畴.
]

#example[
  $(NN, <=)$ 不是 $aleph_1$-滤过范畴.
]

#example[
  任意具有终对象的范畴都是 $kappa$-滤过范畴, 因为终对象可以作为任意图表的余锥顶点.
]

#example[
  对任意集合 $X$, 偏序集 $cal(P)_(<=kappa)(X)$ 总是 $kappa$-滤过的.
]

#proposition[
  在 $Set$ 和 $Ani$ 中, $kappa$-滤过余极限与 $kappa$-小极限交换: 即对适当的双函子
  $ F : cal(I) times cal(K) --> Ani $
  有
  $ colim_(i in cal(I)) lim_(k in cal(K)) F(i,k) simeq lim_(k in cal(K)) colim_(i in cal(I)) F(i,k) $
]

== 紧对象

#definition(title:[$kappa$-紧对象])[
  设 $cal(C)$ 具有 $kappa$-滤过余极限, 对象 $x in cal(C)$ 称之为 #term([$kappa$-紧对象],[$kappa$-compact object]), 是指余可表函子
  $ Map_(cal(C)) (x,-) : cal(C) --> Ani $
  保持 $kappa$-滤过余极限. 记全体 $kappa$-紧对象组成的全子范畴为 $cal(C)^kappa$.
] <geo:compact-object>

#remark[
  同样, 当略去 $kappa$ 时, 默认为 $kappa = omega$, 称之为紧对象, 范畴记作 $cal(C)^omega$.
]

#example(title:[一些典型范畴的紧对象])[
  #table(
    columns: (8em, auto),
    table.header(
      [范畴], [紧对象],
    ),
    [$Set$], [有限集],
    [$Vect_k$], [有限维向量空间],
    [$Ab$], [有限生成阿贝尔群],
    [$Mod_A$], [有限展示 $A$-模],
    [$CAlg_A$], [有限展示 $A$-代数],
    [$Ani$], [有限 CW 复形的同伦收缩核],
    [$Sp$], [有限谱],
    [$Dcat(R)$], [完美复形 $Perf(R)$],
  )
]

== $kappa$-可及范畴

#definition(title:[$kappa$-可及范畴])[
  称 $cal(C)$ 是 #term([$kappa$-可及范畴],[$kappa$-accessible category]), 是指下述条件成立:

  + (AC1) $cal(C)$ 具有 $kappa$-滤过余极限;
  + (AC2) $cal(C)^kappa$ 是一个本质小范畴;
  + (AC3) $cal(C)$ 的每个对象都可以写成 $kappa$-紧对象的 $kappa$-滤过余极限, 即
    $ X simeq colim_(i in cal(I)) X_i, quad X_i in cal(C)^kappa, quad ("或" quad Ind(cal(C)^kappa) = cal(C)) $
] <geo:accessible-category>

#proposition[
  一个范畴是 $kappa$-可及的, 当且仅当存在某个小范畴 $cal(A)$, 使得 $cal(C) simeq Ind_kappa (cal(A))$. 特别地可取 $cal(C) simeq Ind_kappa (cal(C)^kappa)$.
]

= $Pr$ 的对象和态射

== $kappa$-可呈示范畴的定义

#definition(title:[$kappa$-可呈示范畴])[
  称 $cal(C)$ 是 #term([$kappa$-可呈示范畴],[$kappa$-presentable category]), 是指它是一个 $kappa$-可及范畴, 并且是余完备的, 即具有所有小余极限.
] <geo:presentable-kappa>

#definition(title:[可呈示范畴])[
  称 $cal(C)$ 是 #term([可呈示范畴],[presentable category]), 是指存在一个正则基数 $kappa$, 使得 $cal(C)$ 是一个 $kappa$-可呈示范畴.
] <geo:presentable>

#example[
  $Set$ 是一个 $aleph_0$-可呈示范畴, 因为它是余完备的, 并且有限集是紧对象, 而任意集合都可以写成有限集的滤过余极限.
]

#theorem[
  下列条件等价:

  + $cal(C)$ 可呈示;
  + $cal(C)$ 存在小 $oo$-范畴 $cal(A)$, 使得 $cal(C)$ 是 $psh(cal(A))$ 的可及局部化. 即存在伴随
    $ L : psh(cal(A)) arrows.lr cal(C) : i, quad L tack.l i $
    其中是 $i$ 全忠实且 $L$ 是可及的局部化函子;
] <thm-equiv-pr>

#proof[
  先证明 1 推出 2. 不妨取充分大的正则基数 $kappa$, 使得 $cal(C) simeq Ind_kappa (cal(C)^kappa)$, 记 $cal(A) = cal(C)^kappa$ 为 $kappa$-紧对象组成的本质小范畴的小骨架. 考虑限制 Yoneda 嵌入
  $ i : cal(C) --> psh(cal(A)), quad X |-> Map_(cal(C))(-, cal(X))|_(cal(A)) $
  由 ind-完备化的定义, $i$ 是全忠实的, 另一方面由紧性立即知其保持 $kappa$-滤过余极限. 另一方面由于 $cal(C)$ 余完备, 由预层范畴的自由完备化性质, 包含函子 $j : cal(A) -> cal(C)$ 沿 Yoneda 嵌入左 Kan 延拓可得保持余极限的函子 $L : psh(cal(A)) -> cal(C)$, 即
  $ L(F) = colim_((a,x) in integral_A F) a $
  于是
  $
  Map_(cal(C))(L(F), X) simeq lim_((a,x) in integral_A F) Map_(cal(C))(a, X) simeq Map_(psh(cal(A)))(F, i(X))
  $
  从而 $L tack.l i$, 且 $i$ 全忠实, $L$ 是可及的局部化函子.

  再证明 2 推出 1. 设有可及局部化 $L : psh(cal(A)) arrows.lr cal(C) : i$, 其中 $cal(A)$ 是小范畴, $cal(C)$ 余完备显然, 因为对任意小图表 $D : K -> cal(C)$ 有
  $ colim_K^(cal(C)) D simeq L lr((colim_K^(psh(cal(A)))i D)) $
  其次再取充分大的正则基数 $kappa$, 使得 $i$ 保持 $kappa$-滤过余极限且 $psh(cal(A))$ 是 $kappa$-可及的, 若 $P in psh(cal(A))^kappa$, 则
  $ Map_(cal(C))(L(P),-) simeq Map_(psh(cal(A)))(P,i(-)) $
  保持 $kappa$-滤过余极限, 从而 $L(P)$ 是 $kappa$-紧的. 任取 $X in cal(C)$ 写成 $i X simeq colim_alpha P_alpha$, 其中 $P_alpha$ 是 $kappa$-紧对象, 余极限是 $kappa$-滤过的, 则 $X simeq L i X simeq colim_alpha L P_alpha$ 因此 $cal(C)$ 是可及且余完备的, 即可呈示范畴.
]

#theorem(title:[完备性])[
  可呈示范畴是完备的, 即具有所有小极限.
] <thm-complete-pr>

#theorem[
  可呈示范畴的每个对象对某个充分大的正则基数 $kappa$ 是 $kappa$-紧的.
]

== 伴随函子定理

#theorem(title:[伴随函子定理])[
  设 $cal(C), cal(D)$ 是可呈示 $oo$-范畴, 且 $F : cal(C) -> cal(D)$ 是函子, 则:

  + $F$ 是左伴随当且仅当 $F$ 保持所有的小余极限;
  + $F$ 是右伴随当且仅当 $F$ 是可及的, 并且保持所有小极限.
] <thm-adjoint-functor>

== $PrL$ 和 $PrR$ 的定义

#definition(title:[$PrL$])[
  定义 $PrL$ 的对象为全体小可呈示 $oo$-范畴, 态射为保持小余极限的函子. 通过取
  $ Map(cal(C),cal(D)) simeq [cal(C),cal(D)]^("L",simeq) $
  赋予其典范的 $oo$-范畴结构.
]

#definition(title:[$PrR$])[
  定义 $PrR$ 的对象为全体小可呈示 $oo$-范畴, 态射为保持小极限的函子. 通过取
  $ Map(cal(C),cal(D)) simeq [cal(C),cal(D)]^("R",simeq) $
  赋予其典范的 $oo$-范畴结构.
]

#claim[
  由@thm-adjoint-functor[伴随函子定理], 我们有 $PrL simeq (PrR)^opp$.
]

#remark[
  在后续讨论中, 我们为了方便, 若无歧义则将 $PrL$ 简记为 $Pr$.
]

我们也可以将这个构造限制到一个固定的正则基数 $kappa$, 得到 $PrL_kappa$ 和 $PrR_kappa$. 前者的对象为全体 $kappa$-可呈示范畴, 态射为保持小余极限和 $kappa$-紧对象的函子.

#theorem(title:[Gabriel--Ulmer 对偶])[
  记 $Cat^("idem","Rex"_kappa)_oo$ 的对象是所有具有 $kappa$-小余极限的幂等完备小 $oo$-范畴, 态射为保持 $kappa$-小余极限的函子. 则有范畴等价
  $
  Cat^("idem","Rex"_kappa)_oo simeq PrL_kappa, quad Cat^("idem","Rex"_kappa)_oo -->^(Ind_kappa) PrL_kappa, quad PrL_kappa -->^((-)^kappa) Cat^("idem","Rex"_kappa)_oo
  $
] <thm-gabriel-ulmer>

#remark[
  后续讨论中, 我们简记 $Rex_kappa = Cat^("idem","Rex"_kappa)_oo$.
]

#corollary[
  稳定版本 $PrL_("st",omega) simeq Cat_oo^"perf"$. 右边是幂等完备的稳定 $oo$-范畴和正合函子构成的 $oo$-范畴.
]

#example[
  $Ani$, $Sp$ 和 $Dcat(R)$ 都属于 $Pr_(aleph_0)$, 若 $X$ 是一个第二可数, 局部紧致的 Hausdorff 空间, 则 $Sh(X)$ 也属于 $Pr_(aleph_1)$. 这些范畴都是可呈示范畴.
]

#lemma(title:[animarium.org, _Gestalten_ Lemma 1.10])[
  设 $F : cal(C) -> cal(D)$ 是一个 $Pr_kappa$ 中的态射, $G$ 是其右伴随, 则下列陈述等价:

  + $F$ 全忠实;
  + 诱导函子 $F^kappa : cal(C)^kappa -> cal(D)^kappa$ 全忠实;
  + 伴随单位 $eta_X : X -> G F(X)$ 对所有 $X in cal(C)^kappa$ 是同构.
]

= $Pr_kappa$, 一个包含自身的范畴的范畴

#theorem[
  $Pr_kappa$ 是一个 $kappa$-可呈示范畴, 可以表作 $Pr_kappa in Pr_kappa$.
]

#proof[
  利用 @thm-gabriel-ulmer[Gabriel--Ulmer 对偶], 我们有 $Pr_kappa simeq Rex_kappa$, 只需对 $Rex_kappa$ 证明即可. 考虑遗忘函子 $G : Rex_kappa --> Cat_oo$, 其左伴随为 $F : Cat_oo --> Rex_kappa$, 即
  $ F(cal(C)) = psh(cal(C))^kappa = [cal(C)^opp,Ani]^kappa $
  由 Barr--Beck--Lurie 定理, 该伴随是单子性的. 并且 $G$ 保持 $kappa$-滤过余极限, $Cat_oo$ 由单形范畴 $[n]$ 紧生成, 于是 $Rex_kappa in Pr_kappa$.
]

#remark(title:[集合论学家呢? 被我们配了吗?])[
  从表面那上看, 我们的断言 $Pr_kappa in Pr_kappa$ 似乎违反了 ZFC 中的正则公理. 这里的 $in$ 应当理解为类型论意义下的判断, 即表示某个范畴满足指定的性质. 本质上, 我们实际通过
  $ Pr_kappa -->^~ Rex_kappa, quad cal(C) |-> cal(C)^kappa $
  将大范畴编码为了一个本质小范畴, 因此如果要将 $Pr_kappa$ 视作自身的对象, 正确说法应该是 $(Pr_kappa)^kappa in Pr_kappa$.
]

#proposition(title:[P. Scholze, _Gestalten_ Proposition 2.11])[
  $Pr_kappa in (Pr_kappa)^kappa$ 当且仅当 $kappa$ 不是一个极限基数.
]

#remark[
  例如当 $kappa = aleph_1$ 时, $Pr_(aleph_1)$ 就是自身的一个 $aleph_1$-紧对象.
]

= Lurie 张量积

Lurie 张量积可以说是 $Pr$ 魔法的精髓, 他将一些看似复杂或无关的范畴构造统一打包进了一个理论框架. 不妨回忆经典的代数学, 我们希望作如下类比:

#objective[
  #table(
    columns: (auto, auto),
    table.header(
      [代数学], [可呈示范畴论],
    ),
    [Abel 群 $A$], [可呈示 $oo$-范畴 $cal(C)$],
    [元素 $a in A$], [对象 $X in cal(C)$],
    [群加法], [余极限],
    [群同态], [保持余极限的函子],
    [双线性映射], [双余连续函子],
    [$ZZ$], [$Ani$],
    [$A times.o B$], [$cal(C) times.o cal(D)$],
    [交换环 $R in CAlg(Ab)$], [范畴代数 $cal(R) in CAlg(Pr^times.o)$],
    [模], [代数上的模范畴],
  )
]

== 双余连续函子

#definition(title:[双余连续函子])[
  称函子 $F : cal(C) times cal(D) -> cal(E)$ 为#term([双余连续函子],[bicocontinuous functor]), 是指 $F$ 对每个变量都是余连续的, 即
  $
  F(colim_i X_i, Y) simeq colim_i F(X_i, Y) \
  F(X, colim_j Y_j) simeq colim_j F(X, Y_j)
  $
  记其构成的全子范畴为 $[cal(C) times cal(D),cal(E)]^("L","L")$.
] <geo:bicocontinuous>

#remark[
  注意, 对两个分量分别保持余极限和对积范畴上的函子保持余极限是两个不同的条件, 例如线性空间的张量积满足
  $ (V_1 plus.o V_2) times.o W simeq (V_1 times.o W) plus.o (V_2 times.o W) $
  但是
  $ (V_1 plus.o V_2) times.o (W_1 plus.o W_2) $
  一般会产生四个直和项.
]

== Lurie 张量积的定义

#definition(title:[Lurie 张量积])[
  两个可呈示 $oo$-范畴 $cal(C)$ 和 $cal(D)$ 的 #term([Lurie 张量积],[Lurie tensor product]) 是指一个可呈示 $oo$-范畴 $cal(C) times.o cal(D)$, 以及一个双余连续函子
  $ times.square : cal(C) times cal(D) --> cal(C) times.o cal(D) $
  使得对任意可呈示 $oo$-范畴 $cal(E)$, 有自然等价
  $ [cal(C) times.o cal(D), cal(E)]^"L" simeq [cal(C) times cal(D),cal(E)]^("L","L") $
] <geo:lurie-tensor>

也就是说任意双余连续函子都有本质唯一的分解

#align(center, diagram(alt: "双余连续函子从两个范畴的直积经由 Lurie 张量积分解.", spacing: (31.28pt, 27.81pt), {
  node((0.032, 0), [$cal(C) times cal(D)$], name: <product>)
  node((-0.5, 0.866025), [$cal(C) times.o cal(D)$])
  node((0.5, 0.866025), [$cal(E)$])
  edge(
    (rel: (-0.22em, 0pt), to: <product>),
    (rel: (0.25em, 0pt), to: (-0.5, 0.866025)),
    [$times.square$], label-side: top + left, "->",
  )
  edge(
    (rel: (0.21em, 0pt), to: <product>),
    (0.5, 0.866025),
    [$F$], label-side: top + right, "->",
  )
  edge((-0.5, 0.866025), (0.5, 0.866025), [$tilde(F)$], label-side: bottom, "-->")
}))

#remark[
  仿照基础代数的术语, 我们称一个 $x times.square y in cal(C) times.o cal(D)$ 为 Lurie 张量积的一个#term([纯张量],[pure tensor]).
] <geo:pure-tensor>

== Lurie 张量积的存在性和本质唯一性

下面我们来证明上面的条件确实定义了本质唯一的张量积. 忆预层范畴的泛性质
$ [psh(A), cal(E)]^"L" simeq [A,cal(E)] $

#lemma[
  对任意两个小 $oo$-范畴 $A$ 和 $B$ 有
  $ psh(A) times.o psh(B) simeq psh(A times B) $
]

#proof[
  对任意可呈示 $oo$-范畴 $cal(E)$ 有
  $
  [psh(A) times.o psh(B), cal(E)]^"L" simeq [psh(A) times psh(B), cal(E)]^("L","L") simeq [A times B, cal(E)] simeq [psh(A times B), cal(E)]^"L"
  $
  再由 Yoneda 即证.
]

#remark[
  在这一情形下, 纯张量非常具体, 即
  $ (F times.square G)(a,b) = F(a) times G(b) $
]

#proposition(title:[一般情形])[
  设 $cal(C) simeq psh(A)[S^(-1)]$ 和 $cal(D) simeq psh(B)[T^(-1)]$ 是两个可呈示 $oo$-范畴的局部化表示, 局部化在 $oo$-范畴意义下进行, 那么可以构造
  $ cal(C) times.o cal(D) simeq psh(A times B)[W^(-1)] $
  其中 $W$ 由下列两类态射生成:

  + 形如 $s times.square j_B (b)$ 的态射, 其中 $s in S$ 且 $b in B$;
  + 形如 $j_A (a) times.square t$ 的态射, 其中 $t in T$ 且 $a in A$.
]

== Lurie 张量积的计算公式

#theorem(title:[Lurie 张量积公式])[
  对任意可呈示 $oo$-范畴 $cal(C)$ 和 $cal(D)$, 有自然等价
  $ cal(C) times.o cal(D) simeq [cal(C)^opp, cal(D)]^"R" $
  右边是保持极限的全子函子范畴.
] <thm-lurie-tensor-formula>

#theorem(title:[Lurie 张量积公式, 紧对象版本])[
  继承上述定理条件, 若 $cal(C)$ 是 $kappa$-可呈示的, 则有自然等价
  $ cal(C) times.o cal(D) simeq [(cal(C)^kappa)^opp, cal(D)]^(kappa"-lex") $
  右边表示保持所有的 $kappa$-小极限.
]

#proof[
  利用 $cal(C) simeq Ind_kappa (cal(C)^kappa)$, 任意将余极限送到极限的函子 $F : cal(C)^opp -> cal(D)$ 完全由其在 $cal(C)^kappa$ 上的限制决定. 具体而言若
  $ X simeq colim_i X_i, quad X_i in cal(C)^kappa $
  是一个 $kappa$-滤过余极限, 则必有 $F(X) simeq lim_i F(X_i)$. 反过来, 定义在紧对象上的 $kappa$-lex 函子通过右 Kan 延拓得到. 特别地若 $cal(C)$ 紧生成, 则
  $ cal(C) times.o cal(D) simeq [(cal(C)^omega)^opp, cal(D)]^"lex" $
]

#claim[
  不难验证, 配备 Lurie 张量积后, $Pr^times.o := (Pr, times.o, Ani)$ 构成一个对称幺半 $oo$-范畴.
]

== 内部 Hom

我们断言上述幺半结构还是闭的, 为此我们要确认一个合理的内部 Hom. 这个定义非常的简单且容易想到:

#construction(title:[$Pr$ 的内部 Hom])[
  设 $cal(C)$ 和 $cal(D)$ 是两个可呈示范畴, 定义
  $ iHom_(Pr)(cal(C), cal(D)) = [cal(C), cal(D)]^("L") $
  此时容易验证有 tensor--hom 伴随
  $ [cal(A) times.o cal(C), cal(D)]^"L" simeq [cal(A), [cal(C),cal(D)]^"L"]^"L" $
]

#proof[
  本质是 currying
  $
  [cal(A) times.o cal(C), cal(D)]^"L" simeq [cal(A) times cal(C), cal(D)]^("L","L") simeq [cal(A), [cal(C), cal(D)]^"L"]^"L"
  $
  容易验证 $[cal(C),cal(D)]^"L"$ 自身的可呈示性, 从而上述内部 Hom 确实是合理的.
]

== 重要例子

#proposition(title:[预层公式])[
  对任意小 $oo$-范畴 $A$ 有
  $ psh(A) times.o cal(C) simeq Fun(A^opp, cal(C)) $
] <prop-tensor-formula-psh>

#proof[
  由@thm-lurie-tensor-formula[Lurie 张量积公式], 我们有
  $ psh(A) times.o cal(C) simeq [psh(A)^opp, cal(C)]^"R" simeq [A^opp, cal(C)] $
  第二个等价是因为 $psh(A)^opp$ 是 $A^opp$ 的自由完备化.
]

#remark[
  在这个等同下, 我们可以将 "取之于 $cal(C)$ 的预层" 等价地刻画为 $psh(A) times.o cal(C)$ 的对象.
]

#corollary[
  设 $X$ 是一个小 site, 则 $Sh(X) times.o cal(C) simeq Sh(X,cal(C))$.
]

#proposition(title:[凝聚态集公式])[
  在适当宇宙约定下总有
  $ Cond(cal(C)) simeq Cond(Ani) times.o cal(C) $
]

#proposition(title:[与 $Set$ 张量])[
  对任意可呈示范畴 $cal(C)$ 有自然等价
  $ cal(C) times.o Set simeq cal(C)_(<=0) $
  其中 $cal(C)_(<=0)$ 是 0-截断对象组成的全子范畴.
] <prop-tensor-Set>

#corollary[
  对任意可呈示范畴 $cal(C)$ 有自然等价
  $ cal(C) times.o Grpd_n simeq cal(C)_(<=n) $
]

#proposition(title:[与 $Ani_*$ 张量])[
  对任意可呈示范畴 $cal(C)$ 有自然等价
  $ cal(C) times.o Ani_* simeq cal(C)_* $
]

#proposition(title:[与 $Sp$ 张量])[
  对任意可呈示范畴 $cal(C)$ 有自然等价
  $ cal(C) times.o Sp simeq Sp(cal(C)) $
  即范畴的稳定化.
]

#corollary[
  $Sp times.o Sp simeq Sp$.
]

#corollary[
  $Dcat_(>=0) (ZZ) times.o Sp simeq Dcat(ZZ)$.
]

#construction[
  我们可以定义 $Pr_"st"$ 为全体稳定可呈示范畴组成的全子范畴, 有 $Pr_"st" = Mod_Sp (Pr)$, 显然具有对称幺半结构, 并且有对象上的等同
  $ Pr_"st" simeq {cal(C) in Pr : cal(C) -->^~ cal(C) times.o Sp} $
]

我们可以用 Lawvere 理论抽象对代数范畴的张量, 回忆
$ Mod_TT (cal(C)) := [TT, cal(C)]^times $

#proposition(title:[Lawvere 理论的张量])[
  对任意 Lawvere 理论 $TT$ 和可呈示范畴 $cal(C)$ 有自然等价
  $ Mod_TT (Ani) times.o cal(C) simeq Mod_TT (cal(C)) $
]

= $Pr$ 的交换代数

== 一些高阶代数

高阶代数中, 我们将对称幺半范畴识别为一种特别的 $oo$-算畴, 具体地, 是一个余 Cartesian 纤维化
$ p : cal(V)^(times.o) --> Ner(Fin_*) $
接着用算畴的语言可以定义
$ CAlg(cal(V)) = Alg_(EE_oo)(cal(V)) $
具体地, 其对象 (0-单形) 是全体 $oo$-算畴态射 (2-单形) 并要求 $F$ 保持惰性态射.

#align(center, diagram(alt: "算畴态射 F 与投影 p 的复合等于 η, 三角形交换.", spacing: (29.7pt, 32.45pt), {
  node((-1, 0), [$EE_oo$], name: <quiver-v0>)
  node((0, 0), [$cal(V)^(times.o)$], name: <quiver-v1>)
  node((-0.5, 0.866025), [$"N"_bullet (sans("Fin")_*)$], name: <quiver-v2>)
  node(((<quiver-v0>, 50%, <quiver-v1>), 100% / 3, <quiver-v2>), [$"///"$], inset: 0pt, stroke: none, fill: none)
  edge(
    (rel: (-0.065em, 0pt), to: (0, 0)),
    (rel: (0.25em, 0pt), to: (-0.5, 0.866025)),
    [$p$], label-side: bottom + right, "->",
  )
  edge(
    (rel: (0.035em, 0pt), to: (-1, 0)),
    (rel: (-0.25em, 0pt), to: (-0.5, 0.866025)),
    [$eta$], label-side: bottom + left, "->",
  )
  edge((-1, 0), (0, 0), [$F$], label-side: top, "->")
}))

态射以及高阶态射等同为这个意义下的更高阶的单形 (即终顶点为 $Ner(Fin_*)$). 亦可描述为 $EE_oo times Delta^n -> cal(V)^(times.o)$ 且在每个顶点上的限制是 $oo$-算畴的态射.

== $CAlg(Pr^(times.o))$ 的构造

#theorem[
  一个对象 $cal(A) in CAlg(Pr^(times.o))$ 等价于以下数据:

  + 一个可呈示 $oo$-范畴 $cal(A)$;
  + 一个对称幺半结构 $(cal(A), times.o_(cal(A)), bold(1)_(cal(A)))$;
  + 要求内部张量积 $times.o_(cal(A))$ 分别对两个变量保持小余极限, 即双余连续性.
]

#proof(title:[证明概述])[
  我们需要一个乘法 $mu : cal(A) times.o cal(A) -> cal(A)$ 以及单位 $eta : Ani -> cal(A)$, 由 Lurie 张量积的泛性质有
  $ [cal(A) times.o cal(A), cal(A)]^"L" simeq [cal(A) times cal(A), cal(A)]^("L","L") $
  从而乘法恰好对应一个分别保持余极限的双函子 $times.o_(cal(A)) : cal(A) times cal(A) -> cal(A)$. 另一方面由于 $[Ani, cal(A)]^"L" simeq cal(A)$, 单位态射恰好对应一个对象 $bold(1)_(cal(A)) in cal(A)$. 结合对称幺半结构的定义, 我们得到所需的结构.
]

#remark[
  整个过程可以记忆成图表
  #align(center, diagram(alt: "内部张量积分解为典范双函子与乘法 μ 的复合.", spacing: (26.57pt, 27.8pt), {
    node((-0.5, 0.866025), [$cal(A) times.o cal(A)$])
    node((-1, 0), [$cal(A) times cal(A)$])
    node((0, 0), [$cal(A)$])
    edge(
      (rel: (0.23em, 0pt), to: (-1, 0)),
      (rel: (-0.25em, 0pt), to: (-0.5, 0.866025)),
      [$times.square$], label-side: bottom + left, "->",
    )
    edge(
      (rel: (0.25em, 0pt), to: (-0.5, 0.866025)),
      (rel: (-0.02em, 0pt), to: (0, 0)),
      [$mu$], label-side: bottom + right, "->",
    )
    edge((-1, 0), (0, 0), [$times.o_(cal(A))$], label-side: top, "->")
  }))
]

#corollary[
  一个态射 $F : cal(A) -> cal(B)$ 属于 $CAlg(Pr)_1$, 当且仅当它是保持所有小余极限的强对称幺半函子. 换句话说, 我们有等价
  $ Map_(CAlg(Pr^(times.o))) (cal(A), cal(B)) simeq [cal(A), cal(B)]^("L", times.o, simeq) $
]

#example[
  给定交换环的同态 $f : R -> S$, 那么标量扩张
  $ - dtens_R S : Dcat(R) --> Dcat(S) $
  是一个 $CAlg(Pr)$ 中的态射.
]

#example[
  给定概形态射 $f : X -> Y$, 导出拉回
  $ f^* : QCoh(Y) -> QCoh(X) $
  也是 $CAlg(Pr)$ 中的态射.
]

== 代数对象的性质

#proposition[
  $CAlg(Pr)$ 的对象自动是闭对称幺半范畴.
]

#proof[
  只需注意的 $X times.o_(cal(A)) -$ 保持所有小余极限, 由@thm-adjoint-functor[伴随函子定理]即证.
]

#proposition[
  张量积是交换代数范畴的余积, 即对于 $cal(A), cal(B) in CAlg(Pr)$ 有
  $ cal(A) cop_(CAlg(Pr)) cal(B) simeq cal(A) times.o cal(B) $
  右边配备典范的对称幺半结构
  $ (A times.square B) times.o (A' times.square B') simeq (A times.o_(cal(A)) A') times.square (B times.o_(cal(B)) B') $
]

#proposition[
  $CAlg(Pr)$ 中的态射的右伴随自然是松幺半的, 具体地若
  $ F : cal(A) arrows.lr cal(B) : G, quad F tack.l G $
  且 $F$ 是 $CAlg(Pr)$ 的态射, 那么 $G$ 自然具有松幺半结构, 也就是自然态射
  $ G(X) times.o_(cal(A)) G(Y) --> G(X times.o_(cal(B)) Y), quad bold(1)_(cal(A)) --> G(bold(1)_(cal(B))) $
] <prop-calg-pr-adjoint-lax>

#proof[
  利用伴随性只需给出
  $ F(G X times.o G Y) --> X times.o Y $
  而这恰好可以指定为
  $ F(G X times.o G Y) simeq F G X times.o F G Y larr^(epsilon_X times.o epsilon_Y) X times.o Y $
]

#theorem[
  我们有 $Pr_kappa^(times.o) in CAlg(Pr_kappa)$.
]

= $Pr$ 的线性代数

== $cal(A)$-线性范畴

考虑 $cal(C) in CAlg(Pr_kappa)$, 对于代数对象 $A in CAlg(cal(C))$, 我们可以考虑其对应的 $A$-模范畴 $Mod_(A)(cal(C)) in CAlg(Pr_kappa)$. 进一步, 遗忘函子 $Mod_A (cal(C)) -> cal(C)$ 存在左伴随
$ "free" : cal(C) --> Mod_A (cal(C)), quad X |-> A times.o X $
显然定义了 $CAlg(Pr_kappa)$ 中的一个态射.

对于两个 $A$-模 $M$ 和 $N$, 其过 $A$ 的相对张量积可以定义双边杠构造的几何实现
$
M times.o_A M' = colim_(Delta^opp) lr((
  ... M times.o A times.o A times.o N arrows.rrr M times.o A times.o N arrows M times.o N
))
$

#definition(title:[$cal(A)$-线性可呈示范畴])[
  设 $cal(A) in CAlg(Pr_kappa)$, 称范畴 $Mod_(cal(A))(Pr_kappa)$ 的对象为 #term([$cal(A)$-线性范畴],[$cal(A)$-linear category]), 其态射称之为 #term([$cal(A)$-线性函子],[$cal(A)$-linear functor]).
] <geo:linear>

#remark[
  换句话说, 一个 $cal(A)$-线性范畴是一个可呈示范畴 $cal(M) in Pr$, 配备一个标量作用
  $ a : cal(A) times.o cal(M) --> cal(M), quad (a,m) |-> a dot.o m $
  并且满足结合律和单位律, 即
  $ (a times.o_A b) dot.o m simeq a dot.o (b dot.o m), quad bold(1)_A dot.o m simeq m $
  并满足所有的高阶同伦融贯条件.

  一个从 $cal(M)$ 到 $cal(N)$ 的态射无非就是一个保持余极限的函子 $F : cal(M) -> cal(N)$, 并且有自然同构
  $ F(a dot.o m) simeq a dot.o F(m) $
  以及相应的高阶融贯条件.
]

#proposition(title:[张量积的泛性质])[
  总有
  $ [cal(M) times.o_(cal(A)) cal(N), cal(D)]^"L" simeq [cal(M) times cal(N), cal(D)]^("L","L")_(cal(A)"-balanced") $
  这里 $cal(A)$-平衡的含义是自然同构
  $ F(a dot.o m, n) simeq F(m, a dot.o n) $
  并且满足相应的高阶融贯条件.
]

#claim[
  $Mod_(cal(A))(Pr)$ 上的对称幺半结构是闭的, 从而可以给出内部 Hom 为
  $ iHom_(cal(A))(cal(M), cal(N)) in Mod_(cal(A))(Pr) $
]

== 自由 $cal(A)$-模

#theorem[
  存在自由模与遗忘函子之间的伴随
  $ A times.o - : Pr arrows.lr Mod_(cal(A))(Pr) : U $
  也就是
  $ [A times.o cal(C), cal(M)]_(cal(A))^"L" simeq [cal(C), U(cal(M))]^"L" $
]

#corollary[
  特别地, 若取 $cal(C) = Ani$ 有
  $ [cal(A), cal(M)]_(cal(A))^"L" simeq cal(M) $
]

== 一些例子

#example[
  由于 $Ani$ 是 Lurie 张量积的单位, 从而 $Mod_Ani (Pr) simeq Pr$.
]

#example[
  有 $Mod_Sp (Pr) simeq Pr_"st"$.
]

#example[
  设 $R$ 是一个 $EE_oo$-环谱, 定义 $Pr_R = Mod_(Mod_R)(Pr)$, 其对象是带有作用
  $ Mod_R times cal(C) -->  cal(C) $
  的可呈示范畴. 这样的范畴必然稳定并且具有 $R$-模谱值的内部 Hom 对象.
]

#proposition[
  若 $cal(M) in Mod_(cal(A))(Pr)$, 则 $cal(M)$ 自然充实于 $cal(A)$.
] <prop-enrich-mod>

#proof[
  固定 $m in cal(M)$, 考虑 $- dot.o m : cal(A) -> cal(M)$. 由于其保持所有小余极限, 由伴随函子定理有右伴随
  $ iHom_(cal(M))(m,-) : cal(M) --> cal(A) $
  不难验证这就是所求.
]

= Mod–End 伴随

下面设 $cal(C) in CAlg(Pr_kappa)$ 是一个交换代数对象.

#construction(title:[$Mod_((-))(cal(C))$])[
  给定一个 $cal(A) in CAlg(cal(C))$, 我们可以用相对张量积定义 $Mod_(cal(A))(cal(C))$ 上的对称幺半结构, 从而有
  $ Mod_(cal(A))(cal(C)) in CAlg(Mod_(cal(C))(Pr_kappa)) simeq CAlg(Pr_kappa)_(cal(C)\/) $
  并且将 $cal(A) |-> Mod_(cal(A))(cal(C))$ 这个过程定义了一个全忠实的函子
  $ Mod_((-))(cal(C)) : CAlg(cal(C)) arrow.hook CAlg(Mod_(cal(C))(Pr_kappa)) $
]

#construction(title:[$End_((-))(bold(1))$])[
  现在给定一个对象 $cal(D) in CAlg(Pr_kappa)_(cal(C)\/)$, 展开后得到了一个 $F : cal(C) -> cal(D)$. 由于 $F$ 保持所有小余极限, 由伴随函子定理有 $F : cal(C) arrows.lr cal(D) : U$ 这对伴随, 定义 $G(cal(D)) = U(bold(1)_(cal(D)))$.

  因为 $cal(D)$ 是 $cal(C)$-线性的, 由@prop-enrich-mod, 存在 $cal(C)$-值的充实 Hom
  $ iHom_(cal(D))(X,Y) in cal(C) $
  满足
  $ Map_(cal(C))(c, iHom_(cal(D))(X,Y)) simeq Map_(cal(D))(c dot.o X, Y) $
  取 $X = Y = bold(1)_(cal(D))$ 有
  $
  Map_(cal(C)) (c,End_(cal(D))(bold(1)_(cal(D)))) simeq Map_(cal(D)) (c dot.o bold(1)_(cal(D)), bold(1)_(cal(D))) simeq Map_(cal(D)) (F(c), bold(1)_(cal(D))) simeq Map_(cal(C)) (c, U(bold(1)_(cal(D))))
  $
  由 Yoneda 引理, $U(bold(1)_(cal(D))) simeq End_(cal(D))(bold(1)_(cal(D)))$. 其中
  $ End_(cal(D))(X) = iHom_(cal(D))(X,X) in cal(C) $

  目前我们只构造了 $End_(cal(D))(bold(1)_(cal(D))) in cal(C)$, 我们还需要构造乘法和单位
  $  End_(cal(D))(bold(1)_(cal(D))) times.o End_(cal(D))(bold(1)_(cal(D))) --> End_(cal(D))(bold(1)_(cal(D))), quad bold(1)_(cal(C)) --> End_(cal(D))(bold(1)_(cal(D))) $
  由@prop-calg-pr-adjoint-lax[命题], $F$ 的右伴随 $U$ 是松对称幺半的, 这就有了乘法
  $ U(bold(1)_(cal(D))) times.o U(bold(1)_(cal(D))) --> U(bold(1)_(cal(D)) times.o bold(1)_(cal(D))) simeq U(bold(1)_(cal(D))) $
  并且 $F(bold(1)_(cal(C))) simeq bold(1)_(cal(D))$ 给出 $bold(1)_(cal(C)) -> U(bold(1)_(cal(D)))$. 结合 $U(bold(1)_(cal(D))) simeq End_(cal(D)) (bold(1)_(cal(D)))$ 就将 $End_(cal(D))(bold(1)_(cal(D)))$ 构造为了 $CAlg(cal(C))$ 的对象. 不难验证这给出了函子
  $ End_((-)) (bold(1)) : CAlg(Mod_(cal(C))(Pr_kappa)) -> CAlg(cal(C)) $
  该函子保持 $kappa$-滤过余极限.
]

#theorem(title:[Mod--End 伴随])[
  上述构造的两个函子构成伴随关系
  $
  Mod_((-))(cal(C)) : CAlg(cal(C)) arrows.lr CAlg(Mod_(cal(C))(Pr_kappa)) : End_((-))(bold(1))
  $
] <thm-mod-end>
