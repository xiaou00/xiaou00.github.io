#import "../../template.typ" : *
#import "@preview/fletcher:0.5.8" : *

#show:note

= Preliminaries on non-Archimedean Analysis

== Convergence

We fix $K$ to be a complete non-Archimedean field with a non-trivial absolute value $abs(-)$.

#proposition[
  For any series in $K$ of form $sum_(m=0)^oo b_m$ converges if and only if $abs(b_m) -> 0$ as $m -> oo$.
]

#proof[
  For $n>m$, we have
  $
  lr(
    abs( sum_(k=m+1)^n b_k )
  )
  <= max_(m < k <= n) abs(b_k)
  $
  If $abs(b_m) -> 0$ partial sum forms a Cauchy sequence, hence converges.
]

#corollary[
  Consider the unit polydisc
  $ DD^n_K = {(x_1,...,x_n) in K^n : abs(x_i) <= 1} $
  then $sum_(I in NN^n) a_I x^I$ converges for all $(x_1,...,x_n) in DD^n_K$ if and only if $abs(a_I) -> 0$ as $abs(I)^+ -> oo$.
] <cor-converge-polydisc>

#remark[
  here $I = (i_1,...,i_n)$ is a multi-index, $x^I = x_1^(i_1) ... x_n^(i_n)$, and $abs(I)^+ = i_1 + ... + i_n$. 
]

= Tate Algebras

== Definitions

First we define the concept of Tate algebra, which is the fundamen tal building block of non-Archimedean geometry.

#definition(title:[Tate Algebra])[
  The _Tate algebra_ in $n$ variables over a complete non-Archimedean field $K$ is the $K$-algebra
  $ K chevron.l zeta_1,...,zeta_n chevron.r = lr({sum_(nu in NN^n) c_nu zeta^nu in K[|zeta_1,...,zeta_n|] : abs(c_nu) -> 0 "as" abs(nu)^+ -> oo }) $
  here $nu = (nu_1,...,nu_n)$ is a multi-index, $zeta^nu = zeta_1^(i_1) ... zeta_n^(i_n)$, and $abs(nu)^+ = nu_1 + ... + nu_n$. 
]

#remark[
  By @cor-converge-polydisc, the previous definition is equivalent to saying that $K chevron.l zeta_1,...,zeta_n chevron.r$ is the algebra of all power series in $n$ variables which converge on the unit polydisc $DD^n_K$.
]

#remark[
  If $K = QQ_p$, then $DD^n_K = ZZ_p^n$.
]

#remark(title:[The Setup])[
  When we speak of non-Archimedian field $K$, denote
  $ R = {a in K : abs(a) <= 1} $
  to be its valuation ring, which is a local ring with maximal ideal
  $ frak(m) = {a in K : abs(a) < 1} $
  Denote $k = R/frak(m)$ to be the residue field. If we already know $K$, we write shortly $T_n = K chevron.l zeta_1,...,zeta_n chevron.r$.

  e.g. for $K = QQ_p$, we have $R = ZZ_p$, $frak(m) = p ZZ_p$ and $k = FF_p$.
]

== Gauss Norm

#definition(title:[Gauss Norm])[
  We can define the _Gauss norm_ on $T_n$ by
  $
  lr(
    norm( sum_(nu in NN^n) c_nu zeta^nu )
  )_G = sup_nu abs(c_nu)
  $
  this norm satisfies the condition of a norm, making $T_n$ a $K$-Banach space.
]

#remark[
  The Tate algebra can be identified using the completion
  $ T_n = hat(K[zeta_1,...,zeta_n])^(||.||_G) $
]

#construction[
  Define $R chevron.l zeta_1 , ... , zeta_n chevron.r$ to be the Tate algebra restricting coefficients onto the valuation ring $R$ with
  $ R chevron.l zeta_1 , ... , zeta_n chevron.r = lr({sum_(nu in NN^n) c_nu zeta^nu in R[|zeta_1,...,zeta_n|] : abs(c_nu) -> 0 "as" abs(nu)^+ -> oo }) $
]

#claim[
  $ R chevron.l zeta_1 , ... , zeta_n chevron.r = T_n^circle = {f in T_n : norm(f) <= 1} $
]

#proof[
  Recover that
  $ f in T_n^circle <==> sup_(m>=0) norm(f^m) < oo <==> sup_(m>=0) norm(f)^m < oo <==> norm(f) <= 1 $
]

= The Maximum Principle

== Statement and Proof

#theorem(title:[Maximum Principle])[
  Let $K$ be a complete non-Archimedean field, $overline(K)$ to be its algebraic closure, $f in T_n$, then:

  + For all $x in BB^n_(overline(K))$, we have $abs(f(x)) <= norm(f)$.
  + Exists at least one $x in BB^n_(overline(K))$ such that $abs(f(x)) = norm(f)$.
] <thm-max-principle>

#proof[
  Suppose
  $ f = sum_nu c_nu zeta^nu in T_n $
  and $x = (x_1,...,x_n) in BB^n_(overline(K))$, since $abs(x_i) <= 1$, for any $nu = (nu_1,...,nu_n)$, we have
  $ abs(x^nu) = product_(j=1)^n abs(x_j)^(nu_j) <= 1 $
  hence $abs(c_nu x^nu) <= abs(c_nu) <= norm(f)$, by the non-Archimedean property, we have
  $ abs(f(x)) = lr(abs(sum_nu c_nu x^nu)) <= sup_nu abs(c_nu x^nu) <= sup_nu abs(c_nu) = norm(f) $

  The second part is a bit more tricky. If $f = 0$ then the proposition is trivial. Otherwise, we can assume $norm(f) = 1$, this is because, assume that $f != 0$, since the coefficients of $f$ converge to zero, we can find a multi-index $nu_0$ such that $abs(c_(nu_0)) = norm(f)$. Define
  $ g = frac(f,a_(nu_0)) $
  gives $norm(g)=1$, and if we can find $x in BB^n_(overline(K))$ such that $abs(g(x)) = 1$, then we have
  $ abs(f(x)) = abs(a_(nu_0)) dot abs(g(x)) = norm(f) dot 1 = norm(f) $
  $norm(f) = 1$ implies that $f in R chevron.l zeta_1 , ... , zeta_n chevron.r$, we can mod out $frak(m)$ for every coefficient of $f$, thus we get a ring homomorphism
  $ pi : R chevron.l zeta_1 , ... , zeta_n chevron.r &-> k[zeta_1,...,zeta_n] \
  sum_nu c_nu zeta^nu &mapsto sum_nu overline(c_nu) zeta^nu $
  The result is indeed a polynomial in $k[zeta_1,...,zeta_n]$, because $f in T_n$ suffices that $abs(c_nu) -> 0$ as $abs(nu)^+ -> oo$, hence there are only finitely many $nu$ such that $abs(c_nu) >= 1$, and every $abs(c_nu) < 1$ belongs to $frak(m)$, thus after the reduction, we have only finitely many terms left.

  We also claim that $tilde(f) := pi(f) != 0$, because $max_nu abs(a_nu) = 1$, by finiteness there exists at least one $nu_0$ such that $abs(a_(nu_0)) = 1$, hence $a_(nu_0) in R^times$, $overline(a_(nu_0)) != 0$, thus $tilde(f) != 0$.

  #web-diagram(diagram(spacing: 24pt, {
    node((-1, 0), [$R chevron.l zeta_1,...,zeta_n chevron.r$])
    node((0, 0), [$k[zeta_1,...,zeta_n]$])
    node((-1, 1), [$overline(R)$])
    node((0, 1), [$overline(k)$])
    edge((0, 0), (0, 1), [$"ev"_(tilde(x))$], label-side: left, "->")
    edge((-1, 0), (0, 0), [$pi$], label-side: left, "->")
    edge((-1, 0), (-1, 1), [$"ev"_\x$], label-side: right, "->")
    edge((-1, 1), (0, 1), [$mod overline(frak(m))$], label-side: right, "->")
  }))
  
  Write $overline(R)$ for the valuation ring of $overline(K)$, and $overline(k)$ to be the algebraic closure of $k$. By non-zeroness of $tilde(f)$, we can find a point
  $ tilde(x) = (tilde(x)_1,...,tilde(x)_n) in overline(k)^n, quad tilde(f)(tilde(x)) != 0 $
  this is because that algebraically closed field is infinite, and a non-zero polynomial has only finitely many roots. Since $overline(R)/overline(frak(m)) simeq overline(k)$, exists a surjective map $overline(R) ->> overline(k)$, then for any $tilde(x)_i in overline(k)$ we can choose a lift $x_i in overline(R)$, such that $x_i mod overline(frak(m)) = tilde(x)_i$, put them together, we constructed a point
  $ x = (x_1,...,x_n) in overline(R)^n = BB^n_(overline(K)) $
  finished the proof.
]

= Weierstrass Theorems

== Statement and Proof

We retain the notation above and use the Gauss norm throughout. Set $T_0=K$ and $deg 0=-oo$. A finite homomorphism means one whose target is a finitely generated module over its source. The following results are accompanied by brief proof sketches.

#definition(title:[Distinguished Elements])[
  Write $A=T_(n-1)$, $X=zeta_n$, and $g=sum_(nu>=0) g_nu X^nu in A chev(X)$. The series $g$ is _$X$-distinguished of order $s$_ if
  $ g_s in A^times, quad norm(g_s)=norm(g), quad norm(g_nu)<norm(g) quad (nu>s) $
  When $norm(g)=1$, this is equivalent to $tilde(g)$ having degree $s$ in $X$ with leading coefficient in $k^times$.
]

#lemma(title:[Distinguished Coordinates])[
  For finitely many nonzero $f_1,...,f_r in T_n$, there is a norm-preserving continuous automorphism making them all $zeta_n$-distinguished. It can be chosen in the form
  $ sigma(zeta_i)=zeta_i+zeta_n^(alpha_i) quad (i<n), quad sigma(zeta_n)=zeta_n $
  with suitable positive integers $alpha_i$.
] <lem-distinguished-coordinates>

#proofsketch[
  Normalize each $f_j$ to norm $1$. Choose $t$ larger than every exponent appearing in their finite reductions, and set $alpha_i=t^(n-i)$. The resulting weighted degrees of distinct monomials are distinct, so each transformed reduction has a unique highest power of $zeta_n$ with constant leading coefficient. The inverse substitution uses minus signs; both substitutions are contractive, hence isometric.
]

#theorem(title:[Weierstrass Division])[
  If $g in T_n$ is $zeta_n$-distinguished of order $s$, every $f in T_n$ has a unique decomposition
  $ f=q g+r, quad q in T_n, quad r in T_(n-1)[zeta_n], quad deg_(zeta_n) r<s $
  Moreover,
  $ norm(f)=max(norm(q) norm(g),norm(r)) $
] <thm-weierstrass-division>

#proofsketch[
  Normalize $g$ by its coefficient $g_s$ to obtain $G=P+h$, where $P$ is monic of degree $s$, $norm(P)=1$, and $norm(h)<1$. Polynomial division by $P$ extends by continuity to bounded quotient and remainder maps $Q,R$ on $T_n$, both of norm at most $1$. The equation
  $ u=Q(f-u h) $
  has a unique solution by contraction. Setting $r=R(f-u h)$ gives $f=u G+r$ with $norm(u),norm(r)<=norm(f)$; the reverse inequality follows from $norm(G)=1$. Finally, put $q=u g_s^(-1)$ and use multiplicativity of the Gauss norm. For $s=0$, the remainder is zero.
]

#corollary(title:[Weierstrass Preparation])[
  If $g in T_n$ is $zeta_n$-distinguished of order $s$, there are unique $e in T_n^times$ and a monic polynomial $omega in T_(n-1)[zeta_n]$ of degree $s$ such that
  $ g=e omega, quad norm(omega)=1 $
] <cor-weierstrass-preparation>

#proofsketch[
  After scalar normalization, assume $norm(g)=1$. Divide $zeta_n^s=q g+r$ and put $omega=zeta_n^s-r$. Then $norm(omega)=norm(q)=1$, and reduction of $omega=q g$ shows $tilde(q) in k^times$. Thus $q$ is a unit by a geometric series, giving $e=q^(-1)$. Any other preparation gives another division of $zeta_n^s$ by $g$, so uniqueness follows from @thm-weierstrass-division.
]

#corollary(title:[The One-Variable Case])[
  The ring $T_1=K chev(X)$ is Euclidean, with Euclidean function
  $ delta(f)=max{m : abs(a_m)=norm(f)}, quad 0!=f=sum_(m>=0) a_m X^m $
  In particular, $T_1$ is a principal ideal domain. Also, $delta(f h)=delta(f)+delta(h)$ for nonzero $f,h$.
] <cor-tate-euclidean>

#proofsketch[
  Every nonzero $g in T_1$ is distinguished of order $delta(g)$. Division gives a remainder $r=0$ or $delta(r)<=deg r<delta(g)$. Choosing an element of minimal $delta$ in a nonzero ideal proves principality. Additivity follows by normalizing and taking degrees of reductions in $k[X]$.
]

#remark(title:[General Coefficients])[
  Over a commutative non-Archimedean Banach $K$-algebra $A$ with submultiplicative norm and $norm(1)=1$, the same contraction argument applies to
  $ G=X^s+sum_(i=0)^(s-1) a_i X^i+h, quad norm(a_i)<=1, quad h in X^(s+1) A chev(X), quad norm(h)<1 $
  Every $f in A chev(X)$ has a unique division $f=u G+r$ with $deg r<s$ and $norm(f)=max(norm(u),norm(r))$. For an unnormalized distinguished $g$, the original norm formula also holds if $norm(g_s^(-1))=norm(g_s)^(-1)$; this condition makes multiplication by $g_s$ scale norms exactly.
]

== Algebraic Properties of Tate Algebras

#proposition(title:[Noetherianity])[
  Every ideal of $T_n$ is finitely generated; equivalently, $T_n$ is Noetherian.
] <prop-tate-noetherian>

#proofsketch[
  Induct on $n$. For a nonzero proper ideal $frak(a)$, make some $0!=g in frak(a)$ distinguished. Division makes $T_n/(g)$ finite over the Noetherian ring $T_(n-1)$, so its submodule $frak(a)/(g)$ is finitely generated. Lift generators and adjoin $g$.
]

#corollary(title:[Noether Normalization])[
  For every proper ideal $frak(a) subset T_n$, there is an embedding $T_d arrow.hook T_n$, with $0<=d<=n$, such that
  $ T_d arrow.hook T_n -> T_n/frak(a) $
  is finite and injective. The integer $d$ is uniquely determined by
  $ d=op("dim")(T_n/frak(a)) $
] <cor-tate-noether-normalization>

#proofsketch[
  If $frak(a)=0$, take $d=n$. Otherwise choose a distinguished $0!=g in frak(a)$ after changing coordinates. Division makes $T_n/frak(a)$ finite over $T_(n-1)$; quotient by the kernel and repeat in fewer variables. Composing the embeddings and undoing coordinate changes gives the result. Integral injective maps preserve dimension, so the formula follows from @prop-tate-dimension below; only existence is used before that point.
]

#corollary(title:[Finite Residue Extensions])[
  For every maximal ideal $frak(m) subset T_n$, the field $T_n/frak(m)$ is finite over $K$.
] <cor-tate-finite-residue>

#proofsketch[
  Normalization gives a finite injection $T_d arrow.hook T_n/frak(m)$. A subring over which a field is integral is a field, forcing $d=0$ and $T_d=K$.
]

#proposition(title:[Unique Factorization and Normality])[
  The ring $T_n$ is a unique factorization domain, and hence integrally closed in $Frac(T_n)$.
] <prop-tate-factorial>

#proofsketch[
  Induct on $n$. Preparation reduces factorization to a monic polynomial of norm $1$ in $A[X]$, where $A=T_(n-1)$ is factorial. Its monic prime factors also have norm $1$. Polynomial and Weierstrass division identify
  $ A[X]/(omega) simeq T_n/(omega) $
  for each such factor, so it remains prime in $T_n$. This proves factoriality. For normality, a monic equation for a reduced fraction $f/g$ forces every prime divisor of $g$ to divide $f$, so $g$ is a unit.
]

== Ideals and Quotients of Tate Algebras

In this section, put $A=T_n$.

#proposition(title:[Closedness of Ideals])[
  Every ideal $frak(a) subset.eq A$ is closed and complete for the Gauss norm. More generally, every $A$-submodule of $A^s$ is closed for the maximum norm.
] <prop-tate-ideals-closed>

#proofsketch[
  The closure $J$ is finitely generated by @prop-tate-noetherian. The open mapping theorem for $A^r->J$, together with density, approximates generators $bold(a)$ by elements $bold(b)$ of the original submodule so that
  $ (I_r-E)bold(a)=bold(b), quad norm(E)<1 $
  Since $I_r-E$ is invertible by a geometric series, $J$ equals the original submodule. See also #link("https://www.mat.uc.cl/~rmenares/TateAlgebras.pdf#page=6")[Menares, Section 2.6].
]

#corollary(title:[Uniform Coefficient Bounds])[
  For fixed generators $frak(a)=(a_1,...,a_r)$, there is $C>0$ such that every $f in frak(a)$ can be written
  $ f=sum_i u_i a_i, quad max_i norm(u_i)<=C norm(f) $
  Thus null sequences in $frak(a)$ admit coefficientwise null lifts. The same holds for submodules of finite free modules; linear maps between finite free modules have closed image with the quotient topology.
] <cor-tate-bounded-coefficients>

#proofsketch[
  Apply the non-Archimedean open mapping theorem to the continuous surjection from a finite free Banach module onto the closed submodule, and scale the resulting bound near zero.
]

#proposition(title:[Quotient Banach Algebras])[
  For $B=A/frak(a)$, the quotient norm
  $ norm(overline(f))_q=inf_(h in frak(a)) norm(f+h) $
  is complete, non-Archimedean, and submultiplicative. The projection $A->B$ is contractive and open, and all ideals of $B$ are closed.
] <prop-tate-quotient-banach>

#proofsketch[
  A Banach space modulo a closed subspace is Banach for the quotient norm. Multiplication descends with the same bound. Ideals of $B$ have closed inverse images in $A$, so are closed in the quotient topology.
]

#remark[
  Quotients $T_n/frak(a)$ are _strictly $K$-affinoid algebras_. Their quotient norms depend on the presentation and need not be multiplicative: in $K chev(X)/(X^2)$, one has $norm(overline(X))_q=1$ but $overline(X)^2=0$.
]

#proposition(title:[Adding Variables])[
  For additional variables $Y=(Y_1,...,Y_m)$, coefficientwise projection gives an isomorphism of Banach $K$-algebras
  $ A chev(Y)/(frak(a) A chev(Y)) simeq (A/frak(a)) chev(Y) $
  Thus a restricted series belongs to $frak(a) A chev(Y)$ exactly when all its coefficients belong to $frak(a)$. If $frak(a)$ is maximal, its extension is prime.
] <prop-tate-extend-ideal>

#proofsketch[
  Lift quotient coefficients with at most twice their quotient norms to obtain surjectivity. For the kernel, use @cor-tate-bounded-coefficients to express coefficients in fixed generators of $frak(a)$; the coefficient bounds make each resulting series restricted. The open mapping theorem gives continuity of the inverse. In the maximal case, the quotient is a Tate algebra over the finite complete field $A/frak(a)$, hence a domain.
]

= Geometric Points and Dimension

Write $BB^n_(overline(K))={x in overline(K)^n : abs(x_i)<=1 "for all" i}$.

#corollary(title:[Maximal Ideals and Geometric Points])[
  The map
  $ BB^n_(overline(K)) -> op("Max") T_n, quad x mapsto frak(m)_x={f in T_n : f(x)=0} $
  is surjective. Every $K$-algebra homomorphism $phi:T_n->overline(K)$ is contractive: $abs(phi(f))<=norm(f)$.
] <cor-tate-geometric-points>

#proofsketch[
  Evaluation surjects onto the finite complete field $K(x_1,...,x_n)$, so its kernel is maximal. Conversely, embed the finite residue field into $overline(K)$. To prove contractivity, normalize a counterexample to $norm(f)=1<abs(phi(f))$. All conjugates of $phi(f)$ have the same absolute value; its minimal polynomial therefore evaluates at $f$ to a unit, yet maps to zero, a contradiction. Continuity then identifies $phi$ with evaluation at $(phi(zeta_1),...,phi(zeta_n))$.
]

#proposition(title:[Jacobson Property])[
  For every ideal $frak(a) subset.eq T_n$,
  $ sqrt(frak(a))=inter.big_(frak(m) in op("Max") T_n, frak(a) subset.eq frak(m)) frak(m) $
] <prop-tate-jacobson>

#proofsketch[
  The intersection of all maximal ideals of $T_d$ is zero by geometric points and @thm-max-principle. For prime $frak(p)$, normalize $T_d arrow.hook B=T_n/frak(p)$. Lying over gives $J inter T_d=0$, where $J$ is the intersection of maximal ideals of $B$. A nonzero $f in J$ has a monic integral equation of least degree whose constant term is nonzero but belongs to $J inter T_d$, a contradiction. Pull back to $T_n$ and intersect over primes.
]

#proposition(title:[Height and Dimension])[
  Every maximal ideal of $T_n$ is generated by $n$ elements and has height $n$. In particular,
  $ op("dim") T_n=n $
] <prop-tate-dimension>

#proofsketch[
  The case $n=0$ is immediate. For maximal $frak(m)$, each contraction $frak(n)_i=frak(m) inter T_i$ is maximal because $T_i/frak(n)_i$ is a finite-dimensional domain over $K$. By @prop-tate-extend-ideal and the one-variable Euclidean property, generators lift inductively, adding one at each step. The same quotient description gives a chain of prime ideals
  $ 0 subset.neq frak(n)_1 T_n subset.neq ... subset.neq frak(n)_n T_n=frak(m) $
  Each inclusion is strict because the new variable satisfies a monic relation in its residue field but remains an indeterminate in the preceding quotient. Thus height is at least $n$; Krull's height theorem applied to the $n$ generators gives the reverse bound.
]

#definition(title:[Zero Sets and Vanishing Ideals])[
  For an ideal $frak(a) subset.eq T_n$ and $S subset.eq BB^n_(overline(K))$, put
  $ V(frak(a))={x in BB^n_(overline(K)) : f(x)=0 "for all" f in frak(a)}, \
    cal(I)(S)={f in T_n : f(x)=0 "for all" x in S} $
]

#theorem(title:[Analytic Nullstellensatz])[
  One has $cal(I)(V(frak(a)))=sqrt(frak(a))$. Thus radical ideals correspond, with inclusions reversed, to zero sets of the form $V(frak(a))$.
] <thm-tate-nullstellensatz>

#proofsketch[
  The maximal ideals containing $frak(a)$ are precisely the $frak(m)_x$ for $x in V(frak(a))$. Their intersection is both $cal(I)(V(frak(a)))$ and $sqrt(frak(a))$ by @prop-tate-jacobson. Taking radicals does not change zero sets.
]

#corollary(title:[No Common Zero])[
  Elements $f_1,...,f_r in T_n$ have no common zero in $BB^n_(overline(K))$ if and only if
  $ sum_i g_i f_i=1 quad "for some" g_1,...,g_r in T_n $
] <cor-tate-bezout>

#proofsketch[
  An empty zero set forces $sqrt((f_1,...,f_r))=T_n$, hence $1 in (f_1,...,f_r)$. The converse follows by evaluation.
]

#remark(title:[Nilpotents])[
  The evaluation map from $T_n/frak(a)$ to functions on $V(frak(a))$ has kernel $sqrt(frak(a))/frak(a)$. Thus the quotient embeds into this function algebra exactly when $frak(a)$ is radical, and two ideals have the same zero set exactly when their radicals agree.
]
