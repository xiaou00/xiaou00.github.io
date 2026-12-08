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
#import "@preview/fletcher:0.5.8": diagram, node, edge

= 设定与引入

设 $K$ 是非 Archimedes 的#pedia("局部域"), 记 $A = cal(O)_K$, $frak(m) = (pi.alt )$, $k = A/frak(m) simeq FF_q$ 其中 $q = p^f$. 考虑自然的剩余映射 $rho : A ->> k$, 由于 $a^q = a$ 对任意 $a in k$ 成立, 我们希望每个 $a in k$ 都能提升为 $A$ 中满足相同代数关系的元素. 这就是所谓的 Teichmüller 提升.

= 存在与唯一性

#definition(title: [Teichmüller 提升])[
元素 $a in k$ 的 *Teichmüller 代表元*. 是满足
$ rho([a]) = a, quad [a]^q = [a] $
的唯一元素 $[a] in A$. 相应的映射 $tau : k -> A, a |-> [a]$ 称之为 *Teichmüller 提升* (Teichmüller lift).
]
下面我们来证明其满足存在性和唯一性:

#proof[
不妨考虑 $F(X) = X^q - X in A[X]$, 那么在剩余域 $k$ 中有 $overline(F)(a) = a^q - a = 0$. 另一方面
$ F'(X) = q X^(q-1) - 1 $
由于 $char k  =p$, 且 $q = p^f$, 从而 $overline(F')(a) = -1 != 0$. 因此 $a$ 是 $overline(F)$ 的一个单根. 由#pedia("Hensel 引理"), 存在唯一的 $alpha in A$ 使得 $F(alpha) = 0$, $rho(alpha) = a$. 此时令 $[a] = alpha$ 即可.
]
= 极限公式

#lemma[
设 $A$ 是剩余特征为 $p$ 的交换局部环, 若 $x equiv y  space (mod frak(m)^r)$, 其中 $r>=1$, 那么 $x^p equiv y^p space (mod frak(m)^(r+1))$.
] <lem-local-comm-x-y-xp-yp>

#proof[
不妨记 $x = y + delta$, 其中 $delta in frak(m)^r$, 由二项式定理有
$ x^p - y^p = sum_(i=1)^(p-1) binom(p,i) y^(p-i) delta^i + delta^p $
而对于 $1<=i<=p-1$, 有 $p divides binom(p,i)$, 又因为 $p in frak(m)$, 所以 $binom(p,i)y^(p-i)delta^i in frak(m)^(r i+ 1) subset frak(m)^(r+1)$. 最后由于 $delta^p in frak(m)^(r p) subset frak(m)^(r+1)$, 因此 $x^p - y^p in frak(m)^(r+1)$.
]
#corollary[
反复应用#link(<lem-local-comm-x-y-xp-yp>)[引理 3.1] 得到 $x equiv y space (mod frak(m)^r) ==> x^(p^n) equiv y^(p^n) space (mod frak(m)^(r+n))$.
]
#theorem(title: [极限公式])[
对任意 $a in k$, 任取代表元 $tilde(a) in rho^(-1)(a)$, 则
$ [a] = lim_(n->oo) tilde(a)^(q^n) $
极限存在且不依赖代表元的选择.
] <thm-limit-formla>

#proof[
由于 $k = FF_q$, 有 $tilde(a)^q equiv tilde(a) space (mod frak(m))$. 利用上述引理以及 $q = p^f$, 得到
$ tilde(a)^(q^(n+1)) equiv tilde(a)^(q^n) quad (mod frak(m)^(f n + 1)) $
因此, 序列 $(tilde(a)^(q^n))_(n>=0)$ 是 Cauchy 列, 由 $A$ 的完备性, 存在极限 $alpha = lim_(n->oo) tilde(a)^(q^n)$. 由乘法的连续性可知 $alpha^q = lim_(n->oo) tilde(a)^(q^(n+1)) = alpha$. 另一方面对任意 $n>=0$, $rho(tilde(a)^(q^n)) = a^(q^n) = a$, 从而 $rho(alpha) = a$. 由 Teichmüller 提升的唯一性, 证毕.
]
= 基本性质

#proposition(title: [Teichmüller 提升的运算性质])[
Teichmüller 提升满足:

+ 乘法相容性 $[a b] = [a] [b]$ (也即 $tau$ 是乘法幺半群同态);
+ 零元和幺元的相容性 $[0]=0, [1] = 1$;
+ 幂相容性 $[a^n] = [a]^n$;
+ 逆相容性 $[a^(-1)] = [a]^(-1)$, 其中 $a != 0$.
]
#remark[
Teichmüller 提升*一般不是*环同态, 不过我们可以用下述范畴论意义来刻画之: 

记 $sans("CMon")$ 为交换幺半群的范畴, 考虑底层的遗忘函子 $U : CAlg -> sans("CMon")$, 那么剩余映射 $U(rho) : U(A) -> U(k)$ 具有典范的截面 $tau : U(k) -> U(A)$, 换句话说, $k$ 是 $A$ 在 $sans("CMon")$ 中的收缩对象.
]
#proposition(title: [函子性])[
对环同态 $f:A->B$ 有交换图表:
#web-diagram[
#align(center, diagram(spacing: 24pt, {
	node((0, 0), [$k_A$])
	node((1, 0), [$k_B$])
	node((0, 1), [$A$])
	node((1, 1), [$B$])
	edge((0, 1), (1, 1), [$f$], label-side: right, "->")
	edge((1, 0), (1, 1), [$[-]_B$], label-side: left, "->")
	edge((0, 0), (0, 1), [$[-]_A$], label-side: right, "->")
	edge((0, 0), (1, 0), [$overline(f)$], label-side: left, "->")
}))
]
]
= 一般 Teichmüller 提升

之前的讨论在局部域的设定中进行, 不过 Teichmüller 提升可以在更一般的完美条件下就能成立:

#theorem(title: [一般 Teichmüller 提升])[
设 $A$ 为交换环, $I ideal A$ 是理想, 并且满足:

+ $A$ 关于 $I$-进拓扑完备且分离, 即 $A ->^~ varprojlim(n) A/I^n$;
+ $p dot 1_A in I$, 其中 $p$ 是素数;
+ $R = A/I$ 是特征 $p$ 的完美环, 即 Frobenius 自同态 $x|->x^p$ 是同构.
 
那么自然映射 $rho : A ->> R$ 存在唯一保持 $0,1$ 的乘法截面 $[-]:R->A$, 称之为 *Teichmüller 提升*.
]
