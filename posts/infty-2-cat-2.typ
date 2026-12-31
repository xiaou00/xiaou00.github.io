#let post = (
title: "$(oo,2)$-范畴的等价和伴随",
date: "2026-12-31",
summary: "",
show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

下设 $C,D$ 都是 $(oo,2)$-范畴.

= $(oo,2)$-范畴对象的等价

对于 $f,g : x -> y$ 和一个 2-态射 $alpha : f => g$, 称之为*可逆的 2-态射*, 是指它是 $oo$-范畴 $underline(Hom)_C (x,y)$ 的等价.

#definition(title:[等价])[
  称一个 1-态射 $f : x -> y$ 是*等价*, 是指存在 1-态射 $g : y -> x$ 以及两个可逆的 2-态射
  $ eta : id_x ==>^~ g compose f, quad epsilon : f compose g ==>^~ id_y $
  此时称 $g$ 为 $f$ 的*拟逆*. 记作 $x simeq y$.
]

#claim[
  下列条件等价:

  + $f : x -> y$ 是等价;
  + 对任意 $z in C$ 后复合诱导 $oo$-范畴等价
    $ f_* : underline(Hom)_C (z,x) -> underline(Hom)_C (z,y) $
  + 对任意 $z in C$ 前复合诱导 $oo$-范畴等价
    $ f^* : underline(Hom)_C (y,z) -> underline(Hom)_C (x,z) $
  + $f$ 在底层 $(oo,1)$-范畴 $U(C)$ 中是等价.
  + $f$ 在同伦 2-范畴 $h_2(C)$ 中是等价.
]

= $(oo,2)$-范畴的等价

#definition(title:[局部等价])[
  称一个函子 $F:C->D$ 是*局部等价*, 是指对任意 $x,y$, 诱导的函子
  $ F_(x,y) : underline(Hom)_C (x,y) --> underline(Hom)_D (F x, F y) $
  是 $oo$-范畴的等价.
]

#definition(title:[本质满])[
  称一个函子 $F:C->D$ 是*本质满*, 是指对任意 $y in D$, 存在 $x in C$ 以及一个等价 $F x simeq y$.
]

#definition(title:[$(oo,2)$-范畴等价])[
  称一个函子 $F:C->D$ 是*$(oo,2)$-范畴等价*, 或 *Dwyer--Kan 等价*, 是指它是局部等价且本质满.
]

= 伴随

伴随是 $(oo,2)$-范畴中一个重要的概念. 我们知道在 $(oo,1)$-范畴中, 我们定义了函子的伴随. 而在 $(oo,2)$-范畴中, 我们描述的伴随是 1-态射的伴随, 这推广了之前的伴随函子的概念.

#definition(title:[伴随])[
  设两个 1-态射 $f : x -> y$ 和 $g : y -> x$, 称它们是*伴随* (称 $f$ 是 $g$ 的*左伴随*), 是指存在两个 2-态射
  $ eta : id_x ==> g compose f, quad epsilon : f compose g ==> id_y $
  分别称之为*单位*和*余单位*, 并且它们满足三角恒等式:
  $ f ==>^(f eta) f g f ==>^(epsilon f) f simeq id_f, quad g ==>^(eta g) g f g ==>^(g epsilon) g simeq id_g $
  此处 $simeq$ 是指可逆的 3-态射.
]

回顾一般的 $oo$-范畴伴随, 伴随函子
$ F : cal(C) arrows.lr cal(D) : G, quad F tack.l G $
实际上要求了自然同构 $Map_(cal(D))(F x, y) simeq Map_(cal(C))(x, G y)$. 在 $(oo,2)$-范畴中 $f:x->y$ 的 $x,y$ 未必是范畴, 解决方法是广义元素, 对任意测试对象 $z$ 取 $a : z -> x$ 和 $b : z -> y$, 我们要求自然同构
$ Map^((2))_C (f a, b) simeq Map^((2))_C (a, g b) $
正是抽象伴随所表达的泛性质:

#theorem[
  若 $f tack.l g$, 则对任意 $z in C$, 诱导了 $oo$-范畴之间的伴随
  $ f_* : underline(Hom)_C (z,x) arrows.lr underline(Hom)_C (z,y) : g_* $
  和
  $ g^* : underline(Hom)_C (x,z) arrows.lr underline(Hom)_C (y,z) : f^* $
]

#proof[
  给定 $a : z -> x$ 和 $b : z -> y$, 构造
  $ Phi : Map^((2))_C (f a, b) --> Map^((2))_C (a, g b) $
  对 $alpha : f a => b$, 定义
  $ Phi(alpha) = lr((a ==>^(eta a) g f a ==>^(g alpha) g b)) $
  反过来构造
  $ Psi : Map^((2))_C (a, g b) --> Map^((2))_C (f a, b) $
  对 $beta : a => g b$, 定义
  $ Psi(beta) = lr((f a ==>^(f beta) f g b ==>^(epsilon b) b)) $
  由三角恒等式可知互逆性.
]

#claim[
  同样, 反过来假设存在对 $z, a, b$ 相容的自然等价
  $ Phi_(a,b) : Map^((2))_C (f a, b) -->^~ Map^((2))_C (a, g b) $
  取 $z=x$, $a=id_x$, $b=f$, 可以还原出单位 $eta : id_x ==> g f$, 同理取 $z=y$, $a=g$, $b=id_y$ 可以还原出余单位 $epsilon : f g ==> id_y$. 由自然性可以验证三角恒等式成立.
]

= Walking Adjunction

先贴一副超级猎奇的图表:

#align(center, diagram(spacing: 32pt, {
	node((-2, -3), [$0$])
	node((3, -3), [$1$])
	node((3, 2), [$1$])
	node((-2, 2), [$0$])
	edge((-2, -3), (3, -3), [$L$], name: <quiver-e0>, label-side: true, "->", bend: 54deg)
	edge((3, 2), (-2, 2), [$R$], name: <quiver-e1>, label-side: true, "->", bend: 54deg)
	edge((3, -3), (3, 2), [$id_1$], name: <quiver-e2>, label-side: false, "->", bend: -54deg)
	edge((-2, -3), (-2, 2), [$id_0$], name: <quiver-e3>, label-side: false, "->", bend: -54deg)
	edge((-2, -3), (-2, 2), [$R L$], name: <quiver-e4>, label-side: true, "->", bend: 54deg)
	edge((3, -3), (3, 2), [$L R$], name: <quiver-e5>, label-side: true, "->", bend: 54deg)
	edge((3, 2), (-2, 2), [$R$], name: <quiver-e6>, label-side: false, "->", bend: -54deg)
	edge((-2, -3), (3, -3), [$L$], name: <quiver-e7>, label-side: false, "->", bend: -54deg)
	edge((-2, -3), (3, 2), [$L$], name: <quiver-e8>, label-side: false, label-pos: 30%, "->", bend: -72deg)
	edge((-2, -3), (3, 2), [$L R L$], name: <quiver-e9>, label-side: true, "->", bend: 72deg)
	edge((3, -3), (-2, 2), [$R L R$], name: <quiver-e10>, label-side: true, "->", bend: 72deg)
	edge((3, -3), (-2, 2), [$R$], name: <quiver-e11>, label-side: false, label-pos: 70%, "->", bend: -72deg)
	edge(<quiver-e3.mid>, <quiver-e4.mid>, [$eta$], label-side: false, shorten: (20%, 20%), "=>", snap-to: (none, none))
	edge(<quiver-e2.mid>, <quiver-e5.mid>, [$epsilon$], label-side: false, shorten: (20%, 20%), "=>", snap-to: (none, none))
	edge(<quiver-e6.mid>, <quiver-e1.mid>, [$id_R$], label-side: true, shorten: (20%, 20%), "=>", snap-to: (none, none))
	edge(<quiver-e0.mid>, <quiver-e7.mid>, [$id_L$], label-side: true, shorten: (20%, 20%), "=>", snap-to: (none, none))
	edge(<quiver-e8.mid>, <quiver-e9.mid>, [$L eta$], label-side: false, shorten: (20%, 20%), "=>", bend: -36deg, snap-to: (none, none))
	edge(<quiver-e9.mid>, <quiver-e8.mid>, [$epsilon L$], label-side: false, shorten: (20%, 20%), "=>", bend: -36deg, snap-to: (none, none))
	edge(<quiver-e11.mid>, <quiver-e10.mid>, [$eta R$], label-side: false, shorten: (20%, 20%), "=>", bend: -36deg, snap-to: (none, none))
	edge(<quiver-e10.mid>, <quiver-e11.mid>, [$R epsilon$], label-side: false, shorten: (20%, 20%), "=>", bend: -36deg, snap-to: (none, none))
}))

我们引入 Walking Adjunction 的概念, 是为了处理伴随之间的更高阶相容性.

#definition(title:[Walking Adjunction])[
  定义 *Walking Adjunction* 是一个 2-范畴 $Adj$, 它有两个对象 $0,1$, 两个 1-态射 $L : 0 -> 1$ 和 $R : 1 -> 0$, 两个 2-态射 $eta : id_0 => R L$ 和 $epsilon : L R => id_1$, 并且施加关系
  $ (epsilon L) dot (L eta) = id_L, quad (R epsilon) dot (epsilon R) = id_R $
  也将其典范地视作 $(oo,2)$-范畴.
]

#definition(title:[同伦融贯伴随])[
  一个 $(oo,2)$-范畴 $C$ 中的一对*同伦融贯伴随*是指一个函子
  $ A : Adj --> C $
  定义*伴随空间*为
  $ Adj(C) := Map_(Cat_((oo,2)))(Adj,C) $
]

下面的结论是伴随理论的核心之一: 一个 1-态射 $f : x -> y$ 在 $(oo,2)$-范畴 $C$ 中有同伦融贯的右伴随当且仅当其在 $h_2 C$ 中具有右伴随. 可以更具体地描述成下面的定理

#let Arr = math.sans("Arr")

#theorem(title:[Riehl--Verity 伴随提升定理])[
  记 $Arr(C) = Map_(Cat_((oo,2)))([1],C)$, 并令 $Arr^L (C) subset Arr(C)$ 是所有具有右伴随的 1-态射的子空间, 则取左右伴随给出等价
  $ ev_L : Adj(C) -->^~ Arr^L (C), quad ev_R : Adj(C) -->^~ Arr^R (C) $
]
