#let post = (
  title: "Stefanich 环简介",
  date: "2026-12-23",
  summary: "",
  show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

#let End = math.sans("End")

= 归纳定义 $n#Pr$

Scholze--Stefanich 给出的构造 $n#Pr$ 是格式塔理论的核心, 直观上, 我们希望将 $n#Pr$ 刻画为可呈示的 $(oo, n)$-范畴所构成的范畴. 不过我们可以通过巧妙的定义来让整个构造可以在普通的 $(oo, 1)$-范畴中完成.

#definition(title:[$n#Pr$])[
  我们定义 $0Pr := Ani$ 以及 $1Pr := PrL_(aleph_1)$. 对于 $n>=1$, 归纳定义
  $ (n+1)Pr := Mod_(n#Pr)(1Pr) in CAlg(1Pr) $
]

回顾@prop-enrich-mod[命题], 我们知道 $n#Pr = Mod_((n-1)Pr)(1Pr)$ 充实于 $(n-1)Pr$. 这印证了我们对 $n#Pr$ 的直观理解: $n#Pr$ 是 $(oo, n)$-可呈示范畴所构成的范畴.

#remark[
  对每个 $n>=1$, @thm-mod-end[Mod--End 伴随] 给出了一个伴随对
  $ Mod^PP_n : CAlg((n-1)Pr) arrows.lr CAlg(n#Pr) : End^PP_n $
  其中
  $ Mod^PP_n (R) := Mod_R ((n-1)Pr), quad End^PP_n (D) := End_D (bold(1)_D) $
]

#proposition[
  总有 $n#Pr in CAlg(1Pr)$.
]

#proof[
  显然 $1Pr = PrL_(aleph_1) in CAlg(PrL_(aleph_1))$, 假设 $n#Pr in CAlg(1Pr)$, 那么
  $ A in CAlg(1Pr) ==> Mod_A (1Pr) in CAlg(1Pr) $
  其中对称幺半结构由相对张量积 $times.o_A$ 给出. 得到
  $ (n+1)Pr := Mod_(n#Pr)(1Pr) in CAlg(1Pr) $
]

#proposition[
  对每个 $n>=1$, $n#Pr in CAlg((n+1)Pr)$.
]

#remark(title:[为什么是 $aleph_1$?])[
  $aleph_1$ 是满足 $PrL_(aleph_1)$ 自身紧致, 紧致对象对可数余极限封闭 (从而对单纯对象的几何实现封闭), 并且嵌入 $PrL$ 后保持可数极限的最小基数.
]

#proposition[
  有 $End^PP_n compose Mod^PP_n simeq id$, 以及自然的余单位 $Mod^PP_n compose End^PP_n -> id$.
]

#proof[
  对任意 $R in CAlg((n-1)Pr)$ 有
  $
  End^PP_n compose Mod^PP_n (R) = End_(Mod_R ((n-1)Pr)) (bold(1)_(Mod_R ((n-1)Pr))) \
  simeq End_(Mod_R ((n-1)Pr)) (R)
  $
  再回顾自由遗忘伴随
  $ R times.o - : (n-1)Pr arrows.lr Mod_R ((n-1)Pr) : U $
  对任意 $X in (n-1)Pr$ 有
  $
  Map_((n-1)Pr)(X, End_(Mod_R ((n-1)Pr)) (R)) simeq Map_(Mod_R ((n-1)Pr))(R times.o X, R) \
  simeq Map_((n-1)Pr)(X, U(R)) simeq Map_((n-1)Pr)(X, R)
  $
  由 Yoneda 引理可得 $End_(Mod_R ((n-1)Pr)) (R) simeq R$. 不难验证交换代数结构也被保持.
]

#corollary[
  由伴随的一般性质, 单位是等价当且仅当左伴随全忠实, 从而
  $ Mod^PP_n : CAlg((n-1)Pr) arrow.hook CAlg(n#Pr) $
  是全忠实的.
] <cor-mod-full-faithful>

= Stefanich 环的定义

#definition(title:[Stefanich 环])[
  定义 #term([Stefanich 环],[Stefanich ring]) 的范畴为余极限
  $ StRing := colim_(1Pr) lr((
    CAlg(Ani) rarr^(Mod^PP_1) CAlg(1Pr) rarr^(Mod^PP_2) CAlg(2Pr) rarr^(Mod^PP_3) ...
  )) $
  等价地可以定义为
  $ StRing := lim_CAT lr((
    CAlg(Ani) larr^(End^PP_1) CAlg(1Pr) larr^(End^PP_2) CAlg(2Pr) larr^(End^PP_3) ...
  )) $
  这是因为 $PrR$ 的极限可以直接在 $CAT$ 中计算.
] <geo:stefanich>

#remark[
  简单来说, 一个 Stefanich 由下列数据组成:
  $ A = (A_0, A_1, A_2, ...) $
  其中 $A_i in i#Pr$ 且满足相容条件 $A_n simeq End^PP_n (A_(n+1))$, 也就是 $A_n simeq End_(A_(n+1))(bold(1)_(A_(n+1)))$. 态射无非就是一族 $f^*_(n-1) : B_n -> A_n$ 满足相容性, 即
  #align(center, diagram(alt: "Stefanich 环态射相邻两层之间的相容性, 下边的映射由上一层态射取 End 得到.", spacing: 24pt, {
    node((0, 0), [$B_n$])
    node((1, 0), [$A_n$])
    node((0, 1), [$sans("End")_(B_(n+1))(bold(1))$])
    node((1, 1), [$sans("End")_(A_(n+1))(bold(1))$])
    edge((0, 0), (1, 0), [$f^*_(n-1)$], label-side: top, "->")
    edge((0, 1), (1, 1), [$sans("End")(f^*_n)$], label-side: bottom, "->")
    edge((0, 0), (0, 1), [$tilde.eq$], label-side: left, "->")
    edge((1, 0), (1, 1), [$tilde.eq$], label-side: right, "->")
  }))
]

#example[
  始 Stefanich 环等同为
  $ PP := (*, Ani, 1Pr, 2Pr, ...) $
  显然是 $StRing$ 的始对象.
]

#construction[
  对任意 $CAlg(n#Pr)$, 都有典范的全忠实嵌入
  $ CAlg(n#Pr) arrow.hook StRing $
  具体构造为, 给定一个 $R in CAlg(n#Pr)$, 可以从第 $n$ 层出发, 向下反复取 $End$, 向上反复取 $Mod$, 得到一个 Stefanich 环
  $ i_n (R) = (End^n (R), ..., End(R), R, Mod(R), Mod^2 (R),...), quad R in CAlg(n#Pr) $
]

= $EE_oo$-环对应的 Stefanich 环

给定一个 $EE_oo$-环, 如何构造它对应的 Stefanich 环?

#objective[
  对每个 $A in CAlg(Sp)$, 我们希望指定可呈示范畴
  $ 0Pr_A, 1Pr_A, 2Pr_A, ... $
  这些范畴应当视作是 $QCoh(Spec A)$ 的高阶版本, 我们将会把这些信息组织成一个 Stefanich 环, 即诱导全忠实的函子
  $ cal(O) : Aff^opp_SS arrow.hook StRing $
  并且每个 $Spec A |-> n#(Pr)_A$ 实际上构成一个六函子形式体系
  $ Span(Aff_SS, "全体可数可呈示映射") --> (n+1)Pr, quad Spec(A ) |-> n#(Pr)_A $
]

== $n#(Pr)_A$ 的构造

#definition(title:[$n#(Pr)_A$])[
  对于 $A in CAlg(Sp)$, 定义
  $ 0Pr_A := Dcat(A) = Mod_A (Sp) in CAlg(1Pr) $
  对于 $n>=1$, 我们归纳地定义
  $ n#(Pr)_A := Mod_((n-1)Pr_A)(1Pr) in CAlg(1Pr) $
]

#construction[
  显然, 我们可以诱导函子
  $
  n#Pr &-> n#(Pr)_A \
  cal(C) &|-> (n-1)Pr_A times.o cal(C)
  $
  只需展开定义 $n#(Pr)_A = Mod_((n-1)Pr_A)(1Pr)$ 不难发现该函子本质上是模对象的自由模函子.
]

#remark[
  回顾函子
  $ Mod^PP_n : CAlg((n-1)Pr) arrow.hook CAlg(n#Pr) $
  的全忠实性 (@cor-mod-full-faithful), 对于 $A in CAlg(Sp)$, 有典范的等价
  $ n#(Pr)_A = Mod_((n-1)Pr_A) (1Pr) simeq Mod_((n-1)Pr_A)(Mod_((n-1)Pr)(1Pr)) \ = Mod_((n-1)Pr_A)(n#Pr) = Mod^PP_(n+1) ((n-1)Pr_A) $
  再由全忠实性和伴随性, 有
  $ End^PP_(n+1)(n#(Pr)_A) simeq (n-1)Pr_A $<eq-nPrA-n-1PrA>
]

== $EE_oo$-环对应的 Stefanich 环

#definition(title:[$EE_oo$-环对应的 Stefanich  环])[
  给定 $A in CAlg(Sp)$ 为 $EE_oo$-环, 定义其对应的 Stefanich 环为
  $ cal(O)(Spec A) := (Omega^oo (A), Dcat(A), 1Pr_A, 2Pr_A, ...) $
  其中 $Omega^oo : CAlg(Sp) -> CAlg(Ani)$ 是无穷回路函子 (典范性来自 $Omega^oo$ 松幺半性).
]

#remark[
  显然有
  $ End_(Dcat(A))(bold(1)) = Map_(Dcat(A))(A,A) simeq Map_(Dcat(A)) (A times.o SS, A) simeq Map_Sp (SS, A) simeq Omega^oo A $
  于是上述信息在第零层也是相容的.
]

== 全忠实函子

#lemma[
  设 $(C_n)_(n>=n_0)$ 是 $1Pr$ 的一列对象, 连同全忠实的左伴随 $F_n : C_n arrow.hook C_(n+1)$ 以及右伴随 $G_n : C_(n+1) -> C_n$. 令
  $ C := colim_(1Pr) lr((
    C_(n_0) arrow.hook^(F_(n_0)) C_(n_0 + 1) arrow.hook^(F_(n_0 + 1)) ...
  )) $
  则对任意 $n>=n_0$, 典范函子 $iota_n : C_n -> C$ 全忠实.
] <lem-iota-fully-faithful>

#proof[
  由 $1Pr = PrL_(aleph_1)$ 到 $PrL$ 的遗忘函子保持小余极限. 取右伴随将 $PrL$ 中的余极限化为 $PrR$ 中的极限, 而后者可以在 $CAT$ 中计算. 固定 $n >= n_0$. 由于从第 $n$ 项开始的尾列在原正向序列中共尾, 我们有
  $ C simeq lim_CAT lr((
    ... rarr^(G_(n+1)) C_(n+1) rarr^(G_n) C_n
  )). $
  在这个等同下, 投影 $q_n : C -> C_n$ 是 $iota_n$ 的右伴随. 我们将显式构造 $q_n$ 的左伴随, 并验证其单位是等价.

  给定 $R in C_n$, 令 $X_n = R$, 并递归地令 $X_(j+1) = F_j (X_j)$. 由于 $F_j$ 全忠实, 伴随单位给出等价
  $ eta_j (X_j) : X_j -> G_j F_j (X_j) = G_j X_(j+1). $
  以这些等价作为相容数据, 就得到 $X in C$. 这个构造关于 $R$ 是函子性的.

  现在任取 $B in C$, 将其相容等价记为 $beta_j : G_j B_(j+1) -> B_j$. 由于极限范畴中的映射空间逐层取极限得到, 我们有
  $ Map_C (X,B) simeq lim_(j >= n) Map_(C_j) (X_j,B_j). $
  关键是看清这个逆系统的过渡映射. 给定 $f : X_(j+1) -> B_(j+1)$, 它在第 $j$ 层诱导的态射为
  $ X_j rarr^(eta_j (X_j)) G_j F_j (X_j) rarr^(G_j (f)) G_j B_(j+1) rarr^(beta_j) B_j. $
  前两箭头的复合正是 $f$ 在伴随 $F_j tack.l G_j$ 下对应的态射. 因此过渡映射就是下列两个等价的复合
  $
    Map_(C_(j+1)) (F_j X_j, B_(j+1))
    &simeq Map_(C_j) (X_j, G_j B_(j+1)) \
    &simeq Map_(C_j) (X_j, B_j).
  $
  于是整个逆系统通过向第 $n$ 项的投影等价于常值系统. 由于尾列的指标范畴可缩, 投影本身给出自然等价
  $ Map_C (X,B) -> Map_(C_n) (R,q_n B), quad f |-> q_n (f). $
  这就证明了 $R |-> X$ 是 $q_n$ 的左伴随, 因而 $X simeq iota_n R$. 取 $B = X$, 恒等态射 $id_X$ 在上述等价下对应于 $id_R$, 故伴随单位 $R -> q_n iota_n R$ 是等价. 这就证明了 $iota_n$ 全忠实.
]

#corollary[
  函子 $cal(O) : Aff_SS^opp -> StRing, Spec A |-> cal(O)(Spec A)$ 是全忠实的.
]

#proof[
  先看 $Dcat(A)$, 向下取 $End$ 得到 $Omega^oo A$, 向上逐次取 $Mod$ 得到 $1Pr_A, 2Pr_A, ...$. 因此 $cal(O)$ 自然等价于复合
  $
    Aff_SS^opp simeq CAlg(Sp)
    rarr^(Dcat) CAlg(1Pr) rarr^(iota_1) StRing.
  $
  由 @thm-mod-end[Mod--End 伴随], $A |-> Mod_A (Sp)$ 给出到 $CAlg(1Pr)_(Sp\/)$ 的全忠实函子. 由于 $Sp times.o Sp simeq Sp$, $Sp$ 是幂等交换代数, 故遗忘 $Sp$-代数结构的函子全忠实, 从而 $Dcat$ 全忠实. 又由 @cor-mod-full-faithful[推论] 和 @lem-iota-fully-faithful[引理], $iota_1$ 全忠实, 故结论成立.
]

= 标量扩张与标量限制

不妨取 $cal(V) in CAlg(Pr)$ 为可呈示对称幺半范畴, 给定交换代数态射
$ g : R --> S, quad R, S in CAlg(cal(V)) $
自然可以得到伴随对
$ g^* : Mod_R (cal(V)) arrows.lr Mod_S (cal(V)) : g_* $
其中 $g^* M = S times.o_R M$, 而 $g_* N = Res_R^S N$, 即通过复合
$ R times.o N rarr^(g times.o id) S times.o N --> N $
将 $S$-模视作 $R$-模.

#remark[
  给定 $EE_oo$-环态射 $f : A -> B$, 逐层将上一层的标量扩张作为下一层的代数态射. 各层的标量扩张和标量限制都记作 $f^*$ 和 $f_*$, 由定义域和值域区分.

  #table(
    columns: (auto, auto, auto, auto),
    table.header(
      [环境范畴], [态射], [对应的标量扩张], [对应的标量限制],
    ),
    [$Sp$], [$f : A -> B$], [$f^* : Dcat(A) -> Dcat(B)$], [$f_* : Dcat(B) -> Dcat(A)$],
    [$1Pr$], [$f : Dcat(A) -> Dcat(B)$], [$f^* : 1Pr_A -> 1Pr_B$], [$f_* : 1Pr_B -> 1Pr_A$],
    [$1Pr$], [$f : 1Pr_A -> 1Pr_B$], [$f^* : 2Pr_A -> 2Pr_B$], [$f_* : 2Pr_B -> 2Pr_A$],
    [$1Pr$], [$f : (n-1)#(Pr)_A -> (n-1)#(Pr)_B$], [$f^* : n#(Pr)_A -> n#(Pr)_B$], [$f_* : n#(Pr)_B -> n#(Pr)_A$],
  )
]

我们来回顾这一套构造的几个基本性质, 下设 $cal(V) in CAlg(Pr)$/

#proposition(title:[函子性])[
  对于 $CAlg(cal(V))$ 中的复合态射 $R -->^g S -->^h T$ 有
  $ (h g)_* simeq g_* h_*, quad (h g)^* simeq h^* g^* $
] <prop-functoriality-mod>

#proof[
  容易通过张量积的结合律验证
  $ T times.o_S (S times.o_R M) simeq T times.o_R M $
  我们确实得到了一个函子
  $ CAlg(cal(V)) --> CAlg(Pr), quad R |-> Mod_R (cal(V)) $<eq-functoriality>
]

#proposition(title:[自由模保持])[
  对于 $CAlg(cal(V))$ 中的态射 $g : R -> S$, 一个自由 $R$-模形如 $R times.o M$, 其中 $M in cal(V)$. 那么
  $ g^*(R times.o M) simeq S times.o M $
]

#proposition(title:[前推保持余极限])[
  通常右伴随保持所有极限, 这里的右伴随还保持所有余极限, 即
  $ g_* (colim_i N_i) simeq colim_i g_* N_i $
]

#remark[
  由@thm-adjoint-functor[伴随函子定理], 这意味着 $g_*$ 自身又具有一个右伴随, 记作 $g^!$, 这样我们得到了三重伴随
  $ g^* tack.l g_* tack.l g^! $
  在通常的模论里, 我们有
  $ g^! M simeq iHom_R (S, M) $
  配备自然的 $S$-模结构.
]

#proposition(title:[投影公式])[
  给定 $g : R -> S$, $M in Mod_R (cal(V))$ 和 $N in Mod_S (cal(V))$. 则有自然等价
  $ M times.o_R g_* N simeq g_*(g^* M times.o_S N) $
] <prop-projection-formula-mod>

#proof[
  直接计算右侧可得
  $
  g_* (g^* M times.o_S N) simeq g_*((M times.o_R S) times.o_S N)\
  simeq g_* (M times.o_R N) simeq M times.o_R g_* N
  $
]

#proposition(title:[基变换])[
  考虑交换代数的推出图
  #align(center, diagram(alt: "交换代数的推出方形, 从 R 分别映到 S 和 T, 推出为 U.", spacing: 24pt, {
    node((-1, -1), [$R$])
    node((0, -1), [$S$])
    node((-1, 0), [$T$])
    node((0, 0), [$U$])
    edge((-1, -1), (0, -1), [$g$], label-side: top, "->")
    edge((-1, -1), (-1, 0), [$h$], label-side: left, "->")
    edge((-1, 0), (0, 0), [$g'$], label-side: bottom, "->")
    edge((0, -1), (0, 0), [$h'$], label-side: right, "->")
  }))
  即 $U simeq T times.o_R S$, 那么有 Beck--Chevalley 等价
  $ h^* g_* simeq g_*' h'^* $
] <prop-base-change-mod>

== 对 $aleph_1$-紧对象的保持性

#definition(title:[可数呈示])[
  称 $CAlg(cal(V))$ 中的代数态射 $g : R -> S$ 是#term([可数呈示],[countably presented])的, 是指 $S$ 作为 $R$-代数对象满足
  $ S in CAlg_R (cal(V))^(aleph_1) $
] <geo:countably-presented>

#claim[
  我们可以证明下述命题是等价的:

  + $g : R -> S$ 是可数呈示的态射;
  + $S in Mod_R (cal(V))^(aleph_1)$;
  + $g_*$ 是保持 $aleph_1$-紧的对象;
  + $g_*$ 是 $1Pr$ 中的态射.
] <claim-eq-countably-present>

#lemma[
  若 $g : R -> S$ 是可数呈示的, 则其诱导的
  $ g^* : Mod_R (cal(V)) -> Mod_S (cal(V)) $
  也是可数呈示态射, 环境为 $CAlg_(cal(V))(1Pr)$.
] <lem-cp-extension-of-scalars>

#proof[
  使用 Mod--End 伴随, 我们知道 $End : CAlg(Mod_(cal(V))(1Pr)) -> CAlg(cal(V))$ 保持 $aleph_1$-滤过余极限. 回顾结论: 若 $F tack.l G$ 且 $G$ 保持 $kappa$-滤过余极限, 则 $F$ 保持 $kappa$-紧对象 (#link("https://people.math.harvard.edu/~lurie/papers/HTT.pdf#page=519")[HTT 命题 5.5.7.2]). 最后将环境范畴替换为 $cal(V)' = Mod_R (cal(V))$ 并利用 $CAlg(cal(V)') simeq CAlg_R (cal(V))$ 以及 $Mod_S (cal(V)') simeq Mod_S (cal(V))$ 就得到了所需的版本.
]

= $EE_oo$-仿射六函子

考虑仿射谱概形的范畴 $Aff_SS$. 称其中的态射 $Spec B -> Spec A$ 是*可数呈示*的, 是指其对应的 $EE_oo$-环态射 $A -> B$ 是可数呈示的.

#remark[
  下面为了方便, 将可数呈示态射简称为 "cp" 态射.
]

#lemma[
  设 $A in CAlg(Sp)$, 那么

  + cp $A$-代数在可数余极限和收缩下封闭, 并在 $CAlg_A (Sp)$ 中的有限余极限下封闭;
  + 仿射谱概形的 cp 态射在复合和基变换下封闭;
  + 若 $A->B$ 和 $A->C$ 是 cp 的, 且 $B->C$ 是 $A$-代数态射, 则 $B->C$ 是 cp 的;
  + 若 $Spec B -> Spec A$ 是 cp 的, 并且存在截面 $Spec A -> Spec B$, 则 $Spec A -> Spec B$ 是 cp 的.
]

#proof[
  第 1 条由 $aleph_1$-紧对象对可数余极限和收缩封闭即得.

  第 2 条中, 沿 $A -> A'$ 作基变换得到 $A' -> A' times.o_A B$, 它仍是 cp 的, 因为标量扩张的右伴随保持滤过余极限. 对于 $A -> B -> C$, 若 $A -> B$ 是 cp 的, 则由余切片范畴中紧对象的判别, $C$ 作为 $B$-代数是 $aleph_1$-紧的当且仅当它作为 $A$-代数是 $aleph_1$-紧的. 这就同时给出了复合封闭性和第 3 条.

  最后, 截面对应于 $A$-代数收缩 $B -> A$, 对 $A -> B -> A$ 应用第 3 条即得第 4 条.
]

我们来完成一个比较关键的构造

#theorem(title:[$EE_oo$-仿射六函子])[
  对任意 $n>=0$, 存在一个六函子形式体系
  $
  Span(Aff_SS, "cp") &-> (n+1)Pr \
  Spec A &|-> n#(Pr)_A \
  lr(
    (Spec A <-^f Spec B ->^g Spec C)
  ) &|-> lr(
    (n#(Pr)_A ->^(f^*_n) n#(Pr)_B ->^(g_(n,*)) n#(Pr)_C)
  )
  $
  其中 $g^*_n tack.l g_(n,*)$. 这里例外推前和推前被等同 $f_! simeq f_*$.
] <thm-E_oo-affine-six-functors>

#proof[
  先考虑 $n = 0$ 的情形. 由模范畴的函子性 (@prop-functoriality-mod), 我们得到函子
  $ Aff_SS^opp -> 1Pr, quad Spec A |-> Mod_A (Sp), quad f |-> f^*. $
  要利用右伴随将这个函子延拓到 $Span(Aff_SS, "cp")$, 只需验证以下性质:

  - 对任意 cp 态射 $g : Spec A -> Spec B$, 函子 $g^* : Mod_B (Sp) -> Mod_A (Sp)$ 在 $2$-范畴 $1Pr$ 中有右伴随 $g_*$ (@claim-eq-countably-present).
  - 这些右伴随 $g_*$ 满足基变换公式 (@prop-base-change-mod).
  - 对任意这样的 $g$, 右伴随 $g_*$ 满足投影公式 (@prop-projection-formula-mod).

  对 $n > 0$ 的情形同理. 由 $A |-> n#(Pr)_A$ 的函子性, 我们得到函子
  $ Aff_SS^opp -> (n+1)Pr, quad Spec A |-> n#(Pr)_A, quad f |-> f^*_n. $
  若 $g : Spec B -> Spec A$ 是 cp 态射, 则反复应用 @lem-cp-extension-of-scalars[引理] 可知
  $ g^*_(n-1) : (n-1)#(Pr)_A -> (n-1)#(Pr)_B $
  是 $CAlg(n#Pr)$ 中的 cp 态射. 因此由 @claim-eq-countably-present[断言], 相应的标量限制函子
  $ g_(n,*) = (g^*_(n-1))_* : n#(Pr)_B -> n#(Pr)_A $
  是 $g^*_n$ 在 $(n+1)Pr$ 中的右伴随. 再由 @prop-base-change-mod[命题] 和 @prop-projection-formula-mod[命题], 这些右伴随满足所需的基变换公式和投影公式.
]

= 双侧伴随 (Ambidexterity)

#objective[
  通常, 在六函子体系中我们只有
  $ f^* tack.l f_*, quad f_! tack.l f^! $
  而双侧伴随希望实现 $f_* tack.l f^* tack.l f_*$. 由于我们已经有 $f_! = f_*$, 这进一步意味着 $f^! simeq f^*$.
]

#definition(title:[伴随])[
  设 $bold(cal(C))$ 是一个 2-范畴, 一个 1-态射 $F : X -> Y$ 称之为一个#term([左伴随],[left adjoint]), 是指存在以下数据:

  + 一个 1-态射 $F^R : Y -> X$ 称之为 $F$ 的#term([右伴随],[right adjoint]);
  + 一个 2-态射 $eta : id_X -> F^R F$ 称之为#term([单位],[unit]), 这是 $End_(bold(cal(C)))(X)$ 的一个态射;
  + 一个 2-态射 $epsilon : F F^R -> id_Y$ 称之为#term([余单位],[counit]), 这是 $End_(bold(cal(C)))(Y)$ 的一个态射;

  并且单位和余单位满足三角恒等式, 即
  $
  lr(( F rarr^(F eta) F F^R F rarr^(epsilon F) F )) simeq id_F \
  lr(( F^R rarr^(eta F^R) F^R F F^R rarr^(F^R epsilon) F^R )) simeq id_(F^R)
  $
] <geo:adjunction>

对偶地可以定义*右伴随*的概念. 将上述等价全部视作同伦意义下的等价, 那么这个定义典范地推广到 $(oo, 2)$-范畴中.

#theorem(title:[Ambidexterity])[
  设 $bold(cal(C))$ 是一个 $(oo,3)$-范畴, 给定 $F:X->Y$ 是 $bold(cal(C))$ 的一个 1-态射, 则下列命题等价:

  + $F$ 存在右伴随 $F^R$, 并且伴随的单位和余单位 $eta : id_X -> F^R F$ 和 $epsilon : F F^R -> id_Y$ 都具有右伴随;
  + $F$ 存在左伴随 $F^L$, 并且伴随的单位和余单位 $eta': id_Y -> F F^L$ 和 $epsilon': F^L F -> id_X$ 都具有左伴随.

  并且此时有典范的等价 $F^R simeq F^L$.
]

#proof[
  假设第 1 条成立. 对 $F tack.l F^R$ 的两个三角恒等式取右伴随. 由于左右水平复合保持伴随, 而竖直复合取右伴随时次序反转, 得到
  $
    lr(( F rarr^(epsilon^R F) F F^R F rarr^(F eta^R) F )) &simeq id_F \
    lr(( F^R rarr^(F^R epsilon^R) F^R F F^R rarr^(eta^R F^R) F^R )) &simeq id_(F^R).
  $
  这正是 $F^R tack.l F$ 的三角恒等式, 其单位 $epsilon^R$ 和余单位 $eta^R$ 分别以 $epsilon$ 和 $eta$ 为左伴随, 故第 2 条成立.

  反之, 对 $F^L tack.l F$ 的三角恒等式取左伴随即可. 最后, 由左伴随的唯一性得到典范等价 $F^R simeq F^L$.
]

现在我们将这个结论应用到 $EE_oo$-仿射六函子上. 设
$ f : Y = Spec B --> X = Spec A $
是一个可数呈示 (cp) 态射, 并记
$ Dcat^n (X) = n#(Pr)_A, quad Dcat^n (Y) = n#(Pr)_B $
由 @thm-E_oo-affine-six-functors, 有伴随对
$ f^*_n : n#(Pr)_A arrows.lr n#(Pr)_B : f_(n,*) $

#corollary(title:[$EE_oo$-仿射 Ambidexterity])[
  对任意 $n>=1$, 拉回
  $ f^*_n : n#(Pr)_A --> n#(Pr)_B $
  存在 $n#(Pr)_A$-线性的左伴随
  $ f_(n,sharp) : n#(Pr)_B -> n#(Pr)_A $
  并且该左伴随和基变换相容, 并且有典范等价 $f_(n,sharp) simeq f_(n,*)$. 也就是说
  $ f_(n,*) tack.l f^*_n tack.l f_(n,*) $
]

#remark[
  这个结论的意义是可以将高阶范畴中的伴随问题降为到普通的二维范畴中, 这个结论告诉我们对于高阶范畴, 只需在 $h_2 cal(C)$ 中验证三角恒等式, 就足以断言伴随的存在.
]

= 解析环对应的 Stefanich 环

回顾预解析环和解析 $EE_oo$-环的定义:

#definition(title:[预解析 $EE_oo$-环])[
  一个#term([预解析 $EE_oo$-环], [pre-analytic $EE_oo$-ring])是由资料 $frak(A) = (A, Dcat(frak(A)))$ 组成, 其中:

  + $A$ 是一个凝聚态 (连合) $EE_oo$-环, 即 $A in Cond(CAlg(Sp)_(>=0))$;
  + $Dcat(frak(A)) subset Dcat(A)$ 是一个全子 $oo$-范畴, 满足:
    - (PA1) $Dcat(frak(A))$ 在原模范畴中对小极限和余极限封闭;
    - (PA2) 全忠实嵌入 $i_(frak(A)) : Dcat(frak(A)) arrow.hook Dcat(A)$ 存在左伴随
      $ L_(frak(A)) : Dcat(A) arrows.lr Dcat(frak(A)) : i_(frak(A)) $
      并且 $i_(frak(A)) L_(frak(A))$ 保持连合对象;
    - (PA3) 对任何 $V in Cond(Sp), N in Dcat(frak(A))$, 要求
      $ iHom_(Cond(Sp)) (V,N) in Dcat(frak(A)) $
      具有典范的模结构.
] <geo:pre-analytic>

#definition(title:[解析 $EE_oo$-环])[
  一个预解析 $EE_oo$-环 $frak(A) = (A, Dcat(frak(A)))$ 构成一个#term([解析 $EE_oo$-环], [analytic $EE_oo$-ring])当且仅当 $A in Dcat(frak(A))$.
] <geo:analytic>

要构造解析环对应的 Stefanich 环, 只需将每一层的模范畴限制到解析模范畴. 定义
$ cal(O)(frak(A)) = (Omega^oo A(*), Dcat(frak(A)), 1Pr_(Dcat(frak(A))), 2Pr_(Dcat(frak(A))), ... ) $
其中
$ n#(Pr)_(Dcat(frak(A))) := Mod_((n-1)#(Pr)_(Dcat(frak(A)))) (n#Pr) $

#claim[
  在轻凝聚态的框架下, 函子 $cal(O) : AnRing_(EE_oo) arrow.hook StRing_(SS_"cond" \/), quad frak(A) |-> cal(O)(frak(A))$ 是全忠实的.
]

= 拟凝聚层的下降

#theorem(title:[拟凝聚层的超下降])[
  对任意 $n>=0$, 函子
  $ Dcat^n : Aff^opp_SS -> PrL_(aleph_1), quad Spec A |-> n#(Pr)_A, quad f |-> f^*_n $
  是 fpqc 拓扑下的超层, 即 $Dcat^n in Sh^or_"fpqc" (Aff_SS,PrL_(aleph_1))$.
] <thm-fpqc-hyprdescent>

#remark[
  换言之, 对任意 fpqc 超覆盖 $U_bullet -> X$, 典范态射
  $ Dcat^n (X) -->^~ lim_([k] in Delta) Dcat^n (U_k) $
  是等价.
]

#remark[
  我们并没有在此要求忠实平坦覆盖 $f : U_bullet -> X$ 是可数呈示的, 我们选取的基数 $aleph_1$ 解决了这个问题. 任意 fpqc 的环谱态射 $A->B$ 都可以写作一个 $aleph_1$-滤过余极限
  $ B simeq colim_(i in I)B_i $
  其中每个 $A -> B_i$ 显然是可数呈示 fpqc 的. 而且 $aleph_1$-滤过余极限与可数极限是交换的, 下降中所需的极限恰好是
  $ Tot(X^bullet) = lim_([q] in Delta) X^q $
  注意 $Delta$ 是可数范畴, 于是恰好可以利用交换性.
]

#proof(title: [证明概要])[
  先设 $U_bullet = Spec A^bullet -> Spec A$ 是各项均为 cp 的 fpqc 超覆盖. 证明的关键是先在第零层沿 $f^!$ 做下降. 由 #link("https://animarium.org/gestalten.pdf#page=22")[_Gestalten_ 引理 3.5], 取左伴随后得到
  $ colim_([q] in Delta^opp) Dcat(A^q) simeq Dcat(A), $
  其中过渡函子为标量限制. 对上式取 $Dcat(A)$-线性的对偶, 标量限制变为标量扩张, 这就得到第零层沿 $f^*$ 的超下降.

  对 $n >= 1$ 作归纳. 由双侧伴随, 下降函子
  $ F^*_n : n#(Pr)_A -> lim_([q] in Delta) n#(Pr)_(A^q) $
  有 $n#(Pr)_A$-线性的左伴随 $F_(n,sharp)$. 要证明 $F^*_n$ 全忠实, 由线性只需在幺半单位 $(n-1)Pr_A$ 上验证余单位是等价. 当 $n = 1$ 时, 这正是上面的余极限公式. 当 $n >= 2$ 时, 由 #link("https://animarium.org/gestalten.pdf#page=27")[_Gestalten_ 引理 3.11] 可对该余单位取对偶, 所得恰为上一层的下降函子, 由归纳假设即得.

  对于本质满性, 由超覆盖下的全忠实性, 只需处理 Čech 脉的情形. 此时将伴随单位在第零项上沿 $U_0 times_X U_0 -> U_0$ 拉回, 其中 $X = Spec A$. 由基变换和 Čech 脉拉回后的分裂性, 它成为等价. 该投影有对角截面, 故拉回保守, 从而单位本身是等价.

  最后, 逐次逼近各阶匹配映射, 将 $A^bullet$ 写成各项均为 cp 的 fpqc 超覆盖所对应的余单纯代数的 $aleph_1$-滤过余极限. 由于 $A |-> n#(Pr)_A$ 保持这类余极限, 而它们在 $1Pr$ 中与可数极限交换, 结论遂得.
]

= fpqc 叠对应的 Stefanich 环

== fpqc 叠

我们回顾谱代数几何里对 fpqc 叠的定义

#definition(title:[忠实平坦性])[
  称 $EE_oo$-环同态 $f : A -> B$ 是#term([忠实平坦],[faithfully flat])的, 是指:

  + $pi_0 A -> pi_0 B$ 是通常交换环意义下的忠实平坦态射;
  + 对任意 $i in ZZ$, 典范映射
    $ pi_i A times.o_(pi_0 A) pi_0 B -->^~ pi_i B $
    是同构.
] <geo:faithfully-flat>

一个*预叠*是一个函子
$ X : Aff^opp_SS simeq CAlg(Sp) --> Ani $

#definition(title:[fpqc 叠])[
  一个预叠 $X : Aff^opp_SS -> Ani$ 称之为 #term([fpqc 叠],[fpqc stack]), 是指它满足以下两个条件:

  + 对任意有限族交换环谱 ${A_i}$, 有
    $ X lr((product_i A_i)) simeq product_i X(A_i), quad X(0) simeq * $
  + 对任意忠实平坦态射 $f : A -> B$ 诱导的典范映射
    $ X(A) -->^~ lim_([q] in Delta) X(B^(times.o_A (q+1))) $
    是等价. 即
    $ X(A) simeq Tot lr((
      X(B) arrows X(B times.o_A B) arrows.rrr X(B times.o_A B times.o_A B) ...
    )) $

  定义 $Stk_"fpqc" := Sh_"fpqc" (Aff_SS, Ani)$. 类似地可以定义 #term([fpqc 超叠], [fpqc hyperstack]) 的概念, 记作 $Stk_"fpqc"^or := Sh^or_"fpqc" (Aff_SS, Ani)$.
] <geo:fpqc>

== Kan 延拓!

设 $X in Sh_"fpqc" (Aff_SS)$ 是小 fpqc 叠. 由 @thm-fpqc-hyprdescent, 仿射情形的函子
$
Dcat^n : Aff^opp_SS &-> CAlg((n+1)Pr) \
Spec A &|-> n#(Pr)_A
$
满足超下降, 因而可以沿 $X$ 作 Kan 延拓.

#construction(title:[fpqc 叠的高阶拟凝聚层])[
  设 $X in Sh_"fpqc" (Aff_SS)$ 是小 fpqc 叠, 定义
  $ n#(Pr)_X := lim_((Spec A -> X) in (Aff_SS \/X)^opp) n#(Pr)_A $
  过渡函子由标量扩张给出. 对于过 $X$ 的叠态射 $f:Spec B -> Spec A$ 取 $f^*_n : n#(Pr)_A -> n#(Pr)_B$. 写成 Kan 延拓的形式即
  $ n#(Pr)_X = (Ran_(y^opp) Dcat^n)(X) $
  其中 $y$ 是 Yoneda 嵌入 $y : Aff_SS -> Sh_"fpqc" (Aff_SS)$.
]

#question[
  是否有 $n#(Pr)_X = Mod_((n-1)Pr_X) (1Pr)$?
]

#answer[
  不一定. 但是我们有 $End$ 保持极限, 所以始终有
  $ End^PP_(n+1) (n#(Pr)_X) simeq (n-1)Pr_X $
]

上述构造允许我们为任何 fpqc 叠赋予一个 Stefanich 环结构
$ cal(O)(X) := (Omega^oo Gamma(X), Dcat(X) = 0Pr_X, 1Pr_X, 2Pr_X, ...) $

#remark[
  通常的导出拟凝聚层范畴定义为
  $ QCoh(X) = lim_(Spec A -> X)^(PrL) Mod_A (Sp) $
  而
  $ 0Pr_X = lim_(Spec A -> X)^(PrL_(aleph_1)) Mod_A (Sp) $
  若 $X$ 是仿射对象的可数余极限, 则两者等价. 对于更一般的情况只能选取更大的基数.
]
