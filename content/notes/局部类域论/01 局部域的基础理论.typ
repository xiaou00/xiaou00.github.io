#import "../../template.typ": *
#import "../../abbrev.typ": *
#import "../../refs.typ": *
#let Fld = math.sans("Fld")
#show: note
#import "@preview/fletcher:0.5.8": diagram, node, edge

= 局部域基础


回顾#pedia("局部域")的定义, 下面我们提及局部域, 皆指非 Archimedes 局部域. 一个局部域总是配备一个非平凡的离散赋值
$ v_K : K^times ->> ZZ $
并且关于赋值拓扑完备, 其剩余域是有限域. 我们可以定义下述概念:

- $cal(O)_K = {x in K : v_K (x) >= 0}$ 为局部域的赋值环, 局部域的赋值环一定是离散赋值环.
- $frak(m)_K = {x in K : v_K (x) > 0}$ 是赋值理想.
- $k_K = cal(O)_K / frak(m)_K$ 是剩余域, 并且是有限域.
- 满足 $v_K (pi.alt _K) = 1$ 的元素 $pi.alt_K$ 称之为局部域的*一致化元* (uniformizer).

#lemma[
若 $pi.alt$ 是局部域 $K$ 的一致化元, 则 $frak(m)_K = (pi.alt)$.
]
#proof[
一行流
$ x in frak(m)_K <==> v(x) > 0 <==>_"离散性" v(x) >= 1 <==>_"赋值计算" v(x pi.alt ^(-1)) >= 0 <==> x pi.alt^(-1) in cal(O)_K <==> x in pi.alt cal(O)_K $
]
#corollary(title: [乘法群正合列])[
存在典范的短正合列
$ 1 --> cal(O)^times_K --> K^times -->^(v_K) ZZ --> 0 $
选定一致化元 $pi.alt$ 后, 映射
$ ZZ -> K^times, quad n |-> pi.alt^n $
给出了一个截面, 从而正合列是分裂的, 即 $K^times simeq pi.alt^ZZ times cal(O)^times_K$.
]

#construction[
定义主单位群的滤过
$ U^0_K = cal(O)^times_K, quad U^n_K = 1 + frak(m)^n_K quad (n>=1) $
于是有 $U^0_K supset U^1_K supset U^2_K supset ...$.
]
#proposition[
存在同构 $U^0_K/U^1_K simeq k^times_K$, 以及对于 $n>=1$ 有 $U^n_K/U^(n+1)_K simeq (frak(m)^n_K/frak(m)^(n+1)_K,+)$. 选取一致化元后同构于 $(k_K, +)$. 具体地有
$ k_K -->^~ frak(m)^n_K/frak(m)^(n+1)_K, quad overline(a) |-> [a pi.alt^n] $
]
#proof[
暂略
]
#corollary[
有同构
$ cal(O)^times_K simeq varprojlim(n)cal(O)^times_K / U^n_K $
从而 $cal(O)^times_K$ 是逆有限群, $U^1_K$ 是逆 $p$-群.
]
#remark[
进一步, 若使用 #pedia("Teichmüller 提升"), 有
$ cal(O)^times_K simeq mu_(q-1) (K) times U^1_K $
]
= 局部域的扩张


#theorem(title: [赋值的延拓])[
设 $L/K$ 是有限扩张, $K$ 是非 Archimedes 局部域, 则 $L$ 也是非 Archimedes 局部域, 并且赋值 $v_K$ 唯一延拓为 $v_L$.
]
#proof[
通过绝对值考虑会方便一点, 此时只需令
$ abs(x)_L = abs(Nm_(L/K)(x))_K^(1/[L:K]) $
即可, 其余读者可自行验证.
]
有了上述结论后, 我们可以很轻易地定义下述概念. 注意我们默许选取了 $pi.alt_K$ 作为一致化元.

#definition(title: [分歧指数])[
设 $L/K$ 是有限扩张, $K$ 是局部域, 定义局部域扩张的*分歧指数*
$ e(L/K) := v_L (pi.alt_K) $
以及*剩余次数*为
$ f(L/K) = [k_L : k_K] $
]
#theorem(title: [基本等式])[
我们有 $[L:K] = e(L/K)f(L/K)$.
]
#proof[
因为 $cal(O)_L$ 是秩为 $[L:K]$ 的有限自由 $cal(O)_K$-模, 于是有 $dim_(k_K) cal(O)_L/pi.alt_K cal(O)_L = [L:K]$. 另一方面 $pi.alt_K cal(O)_L = frak(m)^e_L$. 于是利用滤过 $cal(O)_L supset frak(m)_L supset ... supset frak(m)^e_L$ 以及 $frak(m)^i_L/frak(m)^(i+1)_L simeq k_L$, 得到 $dim_(k_K) cal(O)_L/frak(m)^e_L = e f$. 从而 $[L:K]=  e f$.
]
根据这些指标, 我们可以分类局部域的扩张:

#definition(title: [非分歧扩张 & 分歧扩张 & 全分歧扩张])[
称有限扩张 $L/K$ 为*非分歧扩张* (ramified extension), 若 $e(L/K)=1$, 否则称为*分歧扩张* (ramified extension). 特别地, 若 $f(L/K)=1$, 则称为*全分歧扩张* (totally ramified extension).
]
#definition(title: [驯分歧扩张 & 野分歧扩张])[
称有限扩张 $L/K$ 为*驯分歧扩张* (tamely ramified extension), 若 $p = char k_K$ 不整除 $e(L/K)$, 否则称为*野分歧扩张* (wildly ramified extension).
]

#theorem[
对每个正整数 $n$, 在固定的可分闭包 $K^sep$ 中, 都存在唯一的 $n$ 次非分歧扩张 $K_n/K$ 且
$ Gal(K_n/K) simeq Gal(FF_(q^n)/FF_q) simeq ZZ/n ZZ $
]
#proof(title: [证明概要])[
只需取 $FF_(q^n)/FF_q$ 的一个生成元, 其极小多项式记作 $overline(g)$, 将其提升为 $g in cal(O)_K [X]$. 由于有限域完美, $overline(g)$ 可分, 利用 #pedia("Hensel 引理")就得到了对应的非分歧扩张. 唯一性由 #pedia("Hensel 引理") 保证.
]
#definition(title: [算术 Frobenius 元])[
非分歧扩张的*算术 Frobenius 元* (arithmetic Frobenius element)  $Frob_(L/K) in Gal(L/K)$ 满足
$ overline(Frob_(L/K)(x)) = overline(x)^q $
这是唯一确定的, 可以等同为 $Frob_(L/K) = rho^(-1)(Frob_q)$. 并且 $Frob_(L/K)$ 生成 $Gal(L/K)$.
]
#remark[
非分歧才能定义!!!
]
#remark[
代数几何和概形论中, 我们采用的 Frobenius 元是对偶的版本, 因此算术 Frobenius 元是几何 Frobenius 元的逆元. 这在后续的算术几何中会提及.
]
#definition[
局部域 $K$ 的最大非分歧扩张为 $K^"nr" := union.big_(n>=1) K_n$, 其 Galois 群为 $Gal(K^"nr"/K) simeq hat(ZZ)$.
]

并不是每个情况都像分歧的情况那样简单, 惯性群是处理分歧程度的工具. 设 $L/K$ 是有限 Galois 扩张, 我们作下述定义:

#definition(title: [惯性群])[
*惯性群* (inertia group) 定义为剩余域作用的核
$ I_(L/K) = ker lr([Gal(L/K) --> Gal(k_L/k_K)]) $
即典范地有正合列 $1 --> I_(L/K) --> Gal(L/K) --> Gal(k_L/k_K) --> 1$.
]
#proposition[
有等式 $abs(I_(L/K)) = e(L/K)$.
]
#proof[
令 $E = L^(I_(L/K))$, 恰为 $L/K$ 的最大非分歧子扩张. 因此 $[E:K] = f(L/K)$, 而
$ abs(I_(L/K)) = [L:E] = e(L/K) $
]
#remark[
对上述正合列取逆极限可以得到绝对 Galois 群的惯性正合列
$ 1 --> I_K --> G_K --> hat(ZZ) --> 1 $
注意这个正合列和乘法群的正合列在结构上相似
$ 1 --> cal(O)^times_K --> K^times --> ZZ --> 1 $
局部类域论将说明这并非巧合, 而是两者之间有着深刻的联系.
]

范数的定义非常的初等, 当 $L/K$ 是有限扩张时, 可以考虑 $K$-线性映射 $m_a : L -> L, x |-> a x$. 此时作定义

#definition(title: [范数 & 迹])[
*范数* (norm) 定义为
$ Nm_(L/K)(a) := det(m_a) $
*迹* (trace) 定义为
$ Tr_(L/K)(a) := Tr(m_a) $
]
可以验证当 $L/K$ 是 Galois 扩张时, 这些可以显示地计算, 即
$ Nm_(L/K)(a) = product_(sigma in Gal(L/K)) sigma(a), quad Tr_(L/K)(a) = sum_(sigma in Gal(L/K)) sigma(a) $
从而范数给出了群同态 $Nm_(L/K) : L^times -> K^times$. 对连续的扩张塔 $M/L/K$, 有 $Nm_(M/K) = Nm_(L/K) compose Nm_(M/L)$.

#proposition[
设 $L/K$ 是有限扩张, 则
$ v_K (Nm_(L/K)(x)) = f(L/K) v_L (x) $
]
#proof[
不妨先假设 $L/K$ 是 Galois 扩张, 设 $G = Gal(L/K)$, 由于赋值延拓唯一,  有 $v_L (sigma(x)) = v_L (x)$. 因此
$ v_L (Nm_(L/K)(x)) = sum_(sigma in G) v_L (sigma(x)) = [L:K] v_L (x) $
另一方面, 范数属于 $K^times$, 故
$ v_L (Nm_(L/K)(x)) = e(L/K)v_K (Nm_(L/K)(x)) $
结合 $[L:K] = e f$ 即证. 对一般的有限扩张, 通过定义和范数的赋值延拓性质得到同一个等式.
]
#definition(title: [范数子群])[
有限扩张 $L/K$ 的*范数子群* (norm subgroup) 定义为
$ bold(Nm)_(L/K) := Nm_(L/K)(L^times) <= K^times $
]
#remark[
范数的传递性提示我们 $L subset M$ 意味着 $bold(Nm)_(M/K) subset bold(Nm)_(L/K)$, 这揭示了一个反变对应
$ {"局部域" K "的域扩张"} <--> {"乘法群" K^times "的子群"} $
而局部类域论的最终目的就是说明限制在 Abel 扩张时, 这个对应其实是一个完美的分类.
]
= 非分歧局部互反律

#theorem[
若 $L/K$ 为 $n$ 次的非分歧扩张, 则 $Nm_(L/K)(cal(O)^times_L) = cal(O)^times_K$. 更强地, 对任意 $r>=1$, 有 $Nm_(L/K)(U^r_L) = U^r_K$.
]
#proof[
由非分歧性, 可选取共同的一致化元 $pi.alt$. 首先剩余域范数 $Nm_(k_L/k_K) : k^times_L -> k^times_K$ 是满射, 并且是有限循环群之间的映射
$ x |-> x^((q^n-1)/(q-1)) $
其像恰有 $q-1$ 个元素. 其次对于主单位群, 有
$ Nm_(L/K) (1+pi.alt ^r a) = product_(sigma in G) (1+pi.alt ^r sigma(a)) equiv 1 + pi.alt^r Tr_(L/K)(a) quad (mod pi.alt^(r+1)) $
因此, 在相邻的滤过商上, 范数诱导的映射就是剩余域的迹
#web-diagram[
#align(center, diagram(spacing: 24pt, {
	node((0, 0), [$U^r_L/U^(r+1)_L$])
	node((1, 0), [$U^r_K/U^(r+1)_K$])
	node((0, 1), [$k_L$])
	node((1, 1), [$k_K$])
	edge((0, 0), (1, 0), [$"Nm"$], label-side: left, "->")
	edge((1, 0), (1, 1), [$~$], label-side: left, "->")
	edge((0, 0), (0, 1), [$~$], label-side: right, "->")
	edge((0, 1), (1, 1), [$"Tr"$], label-side: right, "->")
}))
]
由于有限扩张必然可分, 迹映射满. 利用该满射性, 可以逐次修正元素的范数, 使其模越来越高次幂的一致化元时等于指定目标. 最后利用完备性取极限, 得到
$ Nm_(L/K)(U^r_L) = U^r_K $
结合剩余域的范数映射, 就得到单位群上的满射.
]
#corollary(title: [非分歧局部互反律])[
若 $L/K$ 为 $n$ 次非分歧扩张, 则
$ Nm_(L/K)(L^times) = pi.alt_K^(n ZZ) cal(O)^times_K $
因此赋值诱导同构 $K^times/Nm_(L/K)(L^times) ->^~ ZZ/n ZZ$, 右边同构于 $Gal(L/K)$, 并且有
$ K^times / Nm_(L/K)(L^times) &->^~ Gal(L/K), quad x |-> Frob_(L/K)^(v_K(x)) $
] <cor-unramified-local-reciprocity>
