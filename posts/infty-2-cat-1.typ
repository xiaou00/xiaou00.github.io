#let post = (
  title: "初学 $(oo,2)$-范畴个人笔记",
  date: "2026-12-30",
  summary: "",
  show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

= Segal 空间

我们先来看第一个概念, 即 Segal 空间. 下面设 $C$ 是普通的范畴, 通常, 我们用下面的数据来定义 $C$:

+ 一个对象的集合 $C_0$;
+ 态射的集合 $C_1$;
+ 源映射和目标映射;
+ 恒等态射;
+ 态射的复合;
+ 结合律和单位律.

利用单纯形范畴, 我们可以将这些数据巧妙地组织在一起: 函子 $[2] -> C$ 给出了一个交换三角:
#align(center, diagram(spacing: (31.9pt, 36.35pt), {
  node((-1, 0), [$x$], name: <quiver-v0>)
  node((-0.5, -0.866025), [$y$], name: <quiver-v1>)
  node((0, 0), [$z$], name: <quiver-v2>)
  node(((<quiver-v0>, 50%, <quiver-v1>), 100% / 3, <quiver-v2>), [$\/\/$], inset: 0pt, stroke: none, fill: none)
  edge((-1, 0), (-0.5, -0.866025), [$f$], label-side: top + left, "->")
  edge((-0.5, -0.866025), (0, 0), [$g$], label-side: top + right, "->")
  edge((-1, 0), (0, 0), [$f compose g$], label-side: bottom, "->")
}))
也称为一个 *2-单形*. 在 1-范畴的框架里,

+ $(Ner C)_0 = {x}$;
+ $(Ner C)_1 = {x -> y}$;
+ $(Ner C)_2 = {x -> y -> z}$;
+ $(Ner C)_3 = {x -> y -> z -> w}$.

因此有典范同构
$ (Ner C)_2 -->^~ (Ner C)_1 times_((Ner C)_0) (Ner C)_1 $
其中 $(Ner C)_1$ 到 $(Ner C)_0$ 的纤维积态射是 $d_0$ 和 $d_1$. 更一般地
$ (Ner C)_n -->^~ underbrace((Ner C)_1 times_(Ner C)_0 ... times_(Ner C)_0 (Ner C)_1,\#n) $

#definition(title:[Segal 映射])[
  设 $V$ 是 $oo$-范畴, $X_bullet in simp(V) = Fun(Delta^opp,V)$ 是单纯对象, 考虑
  $ rho_i : [1] arrow.hook [n], quad (0,1) |-> (i-1,i) $
  诱导出 $rho_i^* : X_n -> X_1$. 由于相邻边有共同端点, 这些映射拼成一个典范映射
  $ seg_X^n : X_n --> underbrace(X_1 times_(X_0) ... times_(X_0) X_1,\#n) $
  称之为第 $n$ 个 *Segal 映射*.
]

#remark[
  上述典范态射之所以能拼起来是因为 $Delta$ 中有交换图表
  #align(center, diagram(spacing: 24pt, {
    node((-1, -1), [$[0]$])
    node((0, -1), [$[1]$])
    node((-1, 0), [$[1]$])
    node((0, 0), [$[n]$])
    edge((-1, -1), (0, -1), [$delta^1$], label-side: top, "->")
    edge((-1, -1), (-1, 0), [$delta^0$], label-side: left, "->")
    edge((0, -1), (0, 0), [$rho_(i+1)$], label-side: right, "->")
    edge((-1, 0), (0, 0), [$rho_i$], label-side: bottom, "->")
  }))
  当然利用 $X$ 就得到了所需的
  #align(center, diagram(spacing: 24pt, {
    node((-1, -1), [$X_0$])
    node((0, -1), [$X_1$])
    node((-1, 0), [$X_1$])
    node((0, 0), [$X_n$])
    edge((0, -1), (-1, -1), [$d_1$], label-side: top, "->")
    edge((-1, 0), (-1, -1), [$d_0$], label-side: left, "->")
    edge((0, 0), (0, -1), [$rho_(i+1)^*$], label-side: right, "->")
    edge((0, 0), (-1, 0), [$rho_i^*$], label-side: bottom, "->")
  }))
]

更内蕴地, 定义标准 $n$-单形的*脊*为单纯子集
$ "Sp"^n = Delta^({0,1}) cop_(Delta^({1})) Delta^({1,2}) cop_(Delta^({2})) ... cop_(Delta^({n-1})) Delta^({n-1,n}) $
有典范的包含 $j_n : "Sp"^n arrow.hook Delta^n$, 例如 $"Sp"^2 = Lambda^2_1$. 通过 Yoneda 引理识别, 有
$ seg_X^n = j^*_n : Hom(Delta^n,X) --> Hom("Sp"^n, X) $
右边恰好是 $underbrace(X_1 times_(X_0) ... times_(X_0) X_1,\#n)$.

#definition(title:[Segal 条件])[
  一个单纯对象 $X in simp(V)$ 满足 *Segal 条件*, 当且仅当所有 Segal 映射 $seg_X^n$ 对 $n>=2$ 都是等价.
]

#definition(title:[Segal 对象与 Segal 空间])[
  定义 $Seg(C) subset Fun(Delta^opp,C)$ 为满足 Segal 条件的单纯对象所张成的全子范畴, 称之为 $C$ 的 *Segal 对象*. 范畴 $Seg(Ani)$ 称之为 *Segal 空间*.
]

#remark[
  事实上, 对于单纯生象, 令
  $ S = {j_n : "Sp"^n arrow.hook Delta^n | n >= 2} $
  那么 Segal 空间恰是关于 $S$ 的局部化对象, 即
  $ Seg(Ani) = S^perp subset Pcat(Delta) $
  从而可以通过可及反射局部化构造 Segal 空间的 $oo$-范畴
  $ Pcat(Delta) arrows.lr^(L_"seg")_iota Seg(Ani), quad L_"set" tack.l iota $
]

#claim[
  有 1-范畴等价 $Seg(Set) simeq Cat$.
]

#question[
  是否有 $Seg(Ani) simeq Cat_oo$?
]

遗憾的是, 上述猜想并不成立: 最典型地反例就是非平凡群, 例如 $G = ZZ/2ZZ$ 的分类 1-群胚 $B G$. 我们构造两个 Segal 空间, 第一个直接取脉, 将其视作离散生象
$ X_bullet = Ner B G, quad X_0 = *, quad X_1 = G, quad X_2 = G^2, quad X_n = G^n $
显然满足 Segal 条件. 第二个则取分类空间的常值单纯空间
$ Y_bullet = "const"(B G), quad Y_0 = Y_1 = ... = Y_n = B G $
显然也满足 Segal 条件, 但作为 Segal 空间二者是不同的. 但是他们显然表示同一个 $oo$-范畴. 因为对于 $X$, 唯一对象的映射空间是 $Map_X (*,*) simeq G$. 对于 $Y$ 选取 $x in B G$ 后有
$ Map_Y (x,x) simeq Omega_x B G simeq G $
事实上典范的 $X_bullet -> Y_bullet$ 是一个 Dwyer--Kan 等价, 表示同一个 $oo$-群胚 $B G$.

= Rezk 完备性与完备 Segal 空间

自然会问: 既然不一样, 问题出在哪? 记 $X_"eq"$ 是 $X_1$ 中所有等价态射组成的子空间, 对第一个例子, 有
$ X_0 = *, quad X_"eq" = G $
于是退化映射 $s_0 : * -> G$ 将唯一的点送到单位元, 显然不是等价. 而第二个例子里, $s_0 : Y_0 -->^~ Y_"eq"$, 要求对象空间本身正确地记录了对象之间的等价以及高阶同伦.

#definition(title:[Rezk 完备性与完备 Segal 空间])[
  称 Segal 空间 $X_bullet$ 是 *Rezk 完备*的, 是指 $s_0 : X_0 -->^~ X_"eq"$ 是等价, 记 $CSS subset Seg(Ani)$ 为所有 Rezk 完备 Segal 空间所张成的全子范畴, 称之为*完备 Segal 空间*.
]

#remark[
  等价地, 考虑
  #align(center, diagram(spacing: 24pt, {
    node((-1, -1), [$X_0$])
    node((-1, 0), [$X_0 times X_0$])
    node((0, -1), [$X_"eq"$])
    node((0, 0), [$X_0 times X_0$])
    edge((-1, -1), (-1, 0), [$Delta$], label-side: left, "->")
    edge((-1, 0), (0, 0), [$id$], label-side: bottom, "->")
    edge((0, -1), (0, 0), [$(d_0,d_1)$], label-side: right, "->")
    edge((-1, -1), (0, -1), [$s_0$], label-side: top, "->")
  }))
  然后对任意 $(x,y) in X_0 times X_0$ 取同伦纤维
  $ fib_((x,y))(Delta) simeq (x =_(X_0) y) $
  右侧定义为 $fib_((x,y))(d_0,d_1) simeq "Eq"_X (x,y)$. 因此得到典范映射
  $ (x =_(X_0) y) --> Eq_X (x,y) $
]

#proposition[
  对于 Segal 空间 $X_bullet$, 下列条件等价:

  + $X_bullet$ 是 Rezk 完备的;
  + 对任意对象 $x, y in X_0$, 典范映射 $(x =_(X_0) y) -->^~ Eq_X (x,y)$ 是等价.
]

一个比较妙的等价条件是通过 "Walking Isomorphism" 描述的, 记
$ II = lr({0 arrows.lr^f_g 1 : g compose f = id_0, f compose g = id_1}) $
为描pde才是真正的数学述一个同构的 1-范畴, 称之为 *Walking Isomorphism*. 记 $JJ = Ner II$.

有典范的映射 $p : JJ -> Delta^0$, 对于 Segal 空间 $X$, 有自然等价
$ Map_(simp(Ani))(JJ, X) simeq X_"eq", quad Map_(simp(Ani))(Delta^0, X) simeq X_0 $
于是

#claim[
  一个 Segal 空间 $X$ 是 Rezk 完备的, 当且仅当典范映射
  $ p^* : Map_(simp(Ani))(Delta^0, X) -->^~ Map_(simp(Ani))(JJ, X) $
  是等价.
]

#remark[
  自然地, 对范畴 $V$, 也可以定义 $CSS(V)$, 一切推广都是自然的.
]

= $(oo, 1)$-范畴

#theorem(title:[Joyal--Tierny 比较定理])[
  有 $oo$-范畴等价 $CSS simeq Cat_oo$.
]

证明暂略. 这也告诉我们可以等价地定义一个 $oo$-范畴为一个完备 Segal 空间.

= $(oo,2)$-范畴以及基本操作

#definition(title:[双单纯空间])[
  一个*双单纯空间*是一个双单纯对象
  $ X : (Delta^opp)^2 --> Ani $
  记 $X_(m,n) = X([m],[n])$.
]

显然由指数律 (Currying), 有等价
$ Fun((Delta^opp)^2, Ani) simeq Fun(Delta^opp, Fun(Delta^opp, Ani)) $
现在我们可以给出 $(oo,2)$-范畴的 (完备 Segal 空间模型) 定义:

#definition(title:[$(oo,2)$-范畴])[
  一个 $(oo,2)$-范畴是一个双单纯空间 $X$ 满足:

  + *内层 Segal 公理*, 对任意 $m >=0$, 有 $X_(m,bullet) in CSS$, 即 $X : Delta^opp --> Cat_((oo,1))$;
  + *外层 Segal 公理*, 对任意 $m >=2$, Segal 映射
    $ seg_(X_(-,bullet))^n : X_(m,bullet) -->^~ X_(1,bullet) times_(X_(0,bullet)) ... times_(X_(0,bullet)) X_(1,bullet) $
    是 $Cat_((oo,1))$ 的等价;
  + *球状公理*, 要求 $X_(0,bullet) simeq "const"(X_(0,0))$, 即典范退化映射 $X_(0,0) -->^~ X_(0,n)$ 对任意 $n >= 0$ 都是等价.
  + *外层 Rezk 完备性公理*, 要求 $X_(bullet,0) in CSS$, 即 $s_0 : X_(0,0) -->^~ (X_(bullet,0))_"eq"$ 是等价.

  满足上述条件的双单纯空间 $X$ 称为一个 *2-fold 完备 Segal 空间*, 也直接称为一个 *$(oo,2)$-范畴*. 范畴记作 $Cat_((oo,2)) := CSS_2 subset Fun((Delta^opp)^2,Ani)$.
]

双单纯空间中, 第一个指标 $m$ 表示水平方向的复合, 即 $1$-态射的复合方向. 第二个指标 $n$ 表示垂直方向的复合, 即 $2$-态射的复合方向. 球状公理保证了对象空间是离散的, 外层 Rezk 完备性公理保证了 $1$-态射之间的等价关系被正确地记录.

#table(
  columns: 3,
  table.header([空间], [几何含义], [图示]),
  [$X_(0,0)$], [对象空间 (保证为离散集)],
  [#align(center, diagram(spacing: 24pt, {
    node((-1, -1), [$bullet$])
  }))],
  [$X_(1,0)$], [1-态射空间],
  [#align(center, diagram(spacing: 24pt, {
    node((-1, -1), [$bullet$])
    node((0, -1), [$bullet$])
    edge((-1, -1), (0, -1), "->")
  }))],
  [$X_(0,1)$], [与 $X_(0,0)$ 等价], [/],
  [$X_(2,0)$], [可复合的两个 1-态射以及复合数据],
  [#align(center, diagram(spacing: 24pt, {
    node((-1, -1), [$bullet$])
    node((0, -1), [$bullet$])
    node((1, -1), [$bullet$])
    edge((-1, -1), (0, -1), "->")
    edge((0, -1), (1, -1), "->")
  }))],
  [$X_(1,1)$], [2-态射空间],
  [#align(center, diagram(spacing: 32pt, {
    node((-1, 0), [$bullet$])
    node((0, 0), [$bullet$])
    edge((-1, 0), (0, 0), name: <quiver-e0>, "->", bend: 36deg)
    edge((-1, 0), (0, 0), name: <quiver-e1>, "->", bend: -36deg)
    edge(<quiver-e0.mid>, <quiver-e1.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
  }))],
  [$X_(2,1)$], [水平复合的两个 2-态射以及复合数据],
  [#align(center, diagram(spacing: 32pt, {
    node((-1, 0), [$bullet$])
    node((0, 0), [$bullet$])
    node((1, 0), [$bullet$])
    edge((-1, 0), (0, 0), name: <quiver-e0>, "->", bend: 36deg)
    edge((-1, 0), (0, 0), name: <quiver-e1>, "->", bend: -36deg)
    edge((0, 0), (1, 0), name: <quiver-e2>, "->", bend: 36deg)
    edge((0, 0), (1, 0), name: <quiver-e3>, "->", bend: -36deg)
    edge(<quiver-e0.mid>, <quiver-e1.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
    edge(<quiver-e2.mid>, <quiver-e3.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
  }))],
  [$X_(1,2)$], [垂直复合的两个 2-态射以及复合数据],
  [#align(center, diagram(spacing: 32pt, {
    node((-1, 0), [$bullet$])
    node((0, 0), [$bullet$])
    edge((-1, 0), (0, 0), name: <quiver-e0>, "->", bend: 54deg)
    edge((-1, 0), (0, 0), name: <quiver-e1>, "->", bend: -54deg)
    edge((-1, 0), (0, 0), name: <quiver-e2>, "->")
    edge(<quiver-e0.mid>, <quiver-e2.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
    edge(<quiver-e2.mid>, <quiver-e1.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
  }))],
  [$X_(2,2)$], [$2 times 2$ 的 2-态射网格以及复合数据],
  [#align(center, diagram(spacing: 32pt, {
    node((-1, 0), [$bullet$])
    node((0, 0), [$bullet$])
    node((1, 0), [$bullet$])
    edge((-1, 0), (0, 0), name: <quiver-e0>, "->", bend: 54deg)
    edge((-1, 0), (0, 0), name: <quiver-e1>, "->", bend: -54deg)
    edge((-1, 0), (0, 0), name: <quiver-e2>, "->")
    edge((0, 0), (1, 0), name: <quiver-e3>, "->", bend: 54deg)
    edge((0, 0), (1, 0), name: <quiver-e4>, "->")
    edge((0, 0), (1, 0), name: <quiver-e5>, "->", bend: -54deg)
    edge(<quiver-e0.mid>, <quiver-e2.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
    edge(<quiver-e2.mid>, <quiver-e1.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
    edge(<quiver-e3.mid>, <quiver-e4.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
    edge(<quiver-e4.mid>, <quiver-e5.mid>, shorten: (20%, 20%), "=>", snap-to: (none, none))
  }))],
)

#definition(title:[Hom 范畴])[
  设 $C$ 是 $(oo,2)$-范畴, 对任意对象 $x,y in C_(0,0)$, 定义
  $ underline(Hom)_C (x,y) = {(x,y)} times_(X^2_(0,bullet)) X_(1,bullet) in Cat_oo $
  是一个 $oo$-范畴.
]

#remark[
  在 $(oo,2)$-范畴中, 等价的定义有更进一步的推广, 即*伴随*. 这个概念将单独在一个笔记中讨论.
]

#definition(title:[2-态射])[
  对于平行的 1-态射 $f,g : x -> y$, 定义 *2-态射*的生象为
  $ Map^((2))(f,g) = Map_(underline(Hom)(x,y))(f,g) $
]

#definition(title:[$(oo,2)$-范畴的对偶])[
  设 $C$ 是 $(oo,2)$-范畴, 定义其 *1-对偶*为与 $C$ 具有相同对象, 并且反转 1-态射, 即满足
  $ underline(Hom)_(C^opp) (x,y) = underline(Hom)_C (y,x) $
  定义其 *2-对偶*为与 $C$ 具有相同对象, 并且反转 2-态射, 即满足
  $ underline(Hom)_(C^co) (x,y) = underline(Hom)_C (x,y)^opp $
  显然 $(C^co)^opp simeq (C^opp)^co$, 从而可以定义*全对偶*为 $C^coop := (C^co)^opp simeq (C^opp)^co$.
]

#definition(title:[底层 $oo$-范畴])[
  对于 $(oo,2)$-范畴 $C$ 对应双单纯对象 $X$, 定义其 *底层 $oo$-范畴* 为
  $ U(C) = X_(bullet,0) in CSS simeq Cat_oo $
  其*核心*也就定义为 $C^simeq = U(C)^simeq simeq X_(0,0)$.
]

#definition(title:[同伦 2-范畴])[
  对于 $(oo,2)$-范畴 $C$ 对应双单纯对象 $X$, 定义其*同伦 2-范畴*为
  $ Hom_(h_2 C) (x,y) = h underline(Hom)_C (x,y) $
]

= 态射的复合

下面统一设 $C$ 是一个 $(oo,2)$-范畴.

#definition(title:[1-态射的复合])[
  对 $x,y,z in C$ 有 *1-态射复合*
  $ compose : underline(Hom)_C (y,z) times underline(Hom)_C (x,y) --> underline(Hom)_C (x,z) $
  由 Segal 映射 $seg_(X_(-,bullet))^2 : X_(2,bullet) -->^~ X_(1,bullet) times_(X_(0,bullet)) X_(1,bullet)$ 给出.
]

#definition(title:[垂直复合])[
  给定 $f,g,h : x -> y$, $alpha : f => g, beta : g => h$ 的 2-态射, 定义其*垂直复合*为
  $ compose_v : Map^((2))(g,h) times Map^((2))(f,g) --> Map^((2))(f,h) $
  由 Segal 映射 $seg_(X_(1,-))^2 : X_(1,2) -->^~ X_(1,1) times_(X_(1,0)) X_(1,1)$ 给出.
]

#definition(title:[水平复合])[
  给定 $f_1,f_2 : x -> y$, $g_1,g_2 : y -> z$, 以及 2-态射 $alpha : f_1 => f_2, beta : g_1 => g_2$, 定义其*水平复合*为
  $ compose_h : Map^((2))(f_1,f_2) times Map^((2))(g_1,g_2) --> Map^((2))(g_1 compose f_1, g_2 compose f_2) $
  由 Segal 映射 $seg_(X_(-,1))^2 : X_(2,1) -->^~ X_(1,1) times_(X_(0,1)) X_(1,1)$ 给出.
]

#remark[
  方便起见, 将竖直复合记作 $dot$, 将水平复合记作 $*$.
]

#definition(title:[Whiskering])[
  给定 $alpha : f => f'$, 以及
  #align(center, diagram(spacing: 32pt, {
    node((-1, -1), [$w$])
    node((0, -1), [$x$])
    node((1, -1), [$y$])
    node((2, -1), [$z$])
    edge((-1, -1), (0, -1), [$h$], label-side: true, "->")
    edge((0, -1), (1, -1), [$f$], name: <quiver-e1>, label-side: true, "->", bend: 54deg)
    edge((0, -1), (1, -1), [$f'$], name: <quiver-e2>, label-side: false, "->", bend: -54deg)
    edge((1, -1), (2, -1), [$g$], label-side: true, "->")
    edge(<quiver-e1.mid>, <quiver-e2.mid>, [$alpha$], label-side: center, shorten: (20%, 20%), "=>", snap-to: (none, none))
  }))
  定义
  $ g alpha := id_g compose_h alpha : g f => g f' \
    alpha h := alpha compose_h id_h : f h => f' h $
  分别称之为*左 Whiskering* 和*右 Whiskering*.
]
