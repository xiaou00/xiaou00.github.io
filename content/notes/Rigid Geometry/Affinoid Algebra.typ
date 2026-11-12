#import "../../template.typ" : *
#import "@preview/fletcher:0.5.8" : *

#show:note

= Affinoid Algebras

== Introduction

After introducing the notion of a Tate algebra, we now take a step further and define the notion of an affinoid algebra.

#construction(title:[Vanishing set $V(frak(a))$])[
  The idea of the construction is simple, just as what we did for affine varieties, we are looking for a way to define the sub-geometry of $DD^n_(overline(K))$, if $frak(a) ideal T_n$ is an ideal, then we can define
  $ V(frak(a)) := {x in DD^n_(overline(K)) : f(x) = 0, quad  forall f in frak(a)} $
  We take the algebraic closure of $K$ to ensure that we have considered all the geometric points.
]

The core idea is, we view $T_n/frak(a)$ to be the algebra of functions on the vanishing set $V(frak(a))$. Giving meaning to the following definition:

#definition(title:[Affinoid Algebra])[
  A $K$-algebra $A$ is called an _affinoid algebra_ if there is a epimorphism $T_n ->> A$ for some $n in NN$. Define the _category of affinoid algebras_ $Afd_K$ to be the full subcategory of $Alg_K$ spanned by the affinoid algebras.
]

And we immediately can claim the trivial facts that follows directly from the properties of the Tate algebras:

#claim[
  Let $A$ be an affinoid $K$-algebra, then:

  + $A$ is Noetherian;
  + $A$ is Jacobson;
  + $A$ satisfies Noether normalization. i.e. there exists a finite monomorphism $T_d arrow.hook A$ for some $d in NN$.
]

== Basic Properties

#proposition[
  Let $A$ be an affinoid $K$-algebra, and $frak(q) ideal A$ is an ideal with $nil frak(q)$ is maximal, then $A/frak(q)$ is finite dimension over $K$.
]

#proof[
  Let $frak(m) = nil frak(q)$, apply Noether normalization, there is a finite monomorphism $T_d arrow.hook A/frak(q)$ for some $d in NN$. We must have $d = 0$ since dividing out nilpotent elements yields a finite monomorphism $K arrow.hook A/frak(m)$, and $A/frak(m)$ is a field, so it is finite dimension over $K$.
]

= Key Facts

== Complete Tensor Product 

#claim[
  The category of affinoid algebras $Afd$ admits pushouts, and the pushout of $A <- B -> C$ is given by the _complete tensor product_ $A ctens_B C$.
]

#web-diagram(diagram(spacing: 24pt, {
	import "@preview/fletcher:0.5.8": cetz
	let quiver-corner(mark) = cetz.draw.get-ctx(ctx => {
		let m = ctx.transform
		let angle = calc.atan2(m.at(0).at(0), m.at(1).at(0))
		let determinant = m.at(0).at(0) * m.at(1).at(1) - m.at(0).at(1) * m.at(1).at(0)
		let orientation = if determinant < 0 { -1 } else { 1 }
		let target = mark.angle + if mark.rev { 180deg } else { 0deg }
		cetz.draw.rotate((target - angle) * orientation)
		cetz.draw.line((135deg, mark.size), (0, 0), (225deg, mark.size))
	})
	node((-2, -1), [$A$])
	node((-2, 0), [$B$])
	node((-1, -1), [$C$])
	node((-1, 0), [$B ctens_A C$])
	edge((-2, -1), (-2, 0), "->")
	edge((-2, 0), (-1, 0), "->")
	edge((-2, -1), (-1, -1), "->")
	edge((-1, -1), (-1, 0), "->")
	edge((-1, 0), (-2, -1), marks: ((inherit: "straight", pos: 0, rev: true, size: 8, sharpness: 45deg, tip-origin: 0, tail-origin: 0, angle: -135deg, draw: quiver-corner, stroke: (cap: "round", join: "round")),), extrude: ())
}))

#remark[
  The key calculation of this constructions follows
  $ K chevron.l X_1 , ... , X_n chevron.r / I ctens_K K chevron.l Y_1 , ... , Y_m chevron.r / J simeq K chevron.l X_1 , ... , X_n , Y_1 , ... , Y_m chevron.r / (I + J) $
  similarly
  $ A chevron.l X_1 , ... , X_n chevron.r simeq A ctens_K K chevron.l X_1 , ... , X_n chevron.r $
  where
  $ A chevron.l X_1 , ... , X_n chevron.r := lr({sum_(nu in NN^n) a_nu X^nu : a_nu in A, norm(a_nu) -> 0 quad "as" quad abs(nu)^+ -> oo}) $
]
