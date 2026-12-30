#let post = (
  title: "Lefschetz 不动点",
  date: "2026-12-30",
  summary: "",
  show-source: true,
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

= Weil 上同调

#let SmProj = math.sans("SmProj")
#let GrVect = math.sans("GrVect")
#let cl = math.op("cl")

#definition(title:[Weil 上同调论])[
  一个 *Weil 上同调论*是一个函子
  $ H^* : SmProj^opp_k --> CAlg(GrVect_K) $
  其中 $k$ 代数闭, $K$ 是特征为零的域, 满足如下公理:

  + *有限性与归一性公理*, 即 $dim_K H^i (X) < oo$ 对任意 $X in SmProj_k$ 和 $i in ZZ$ 成立, 且 $H^i (X) = 0$ 对 $i<0$ 和 $i>2 dim(X)$ 成立, 此外 $H^*(Spec k) simeq K[0]$. 若 $X$ 几何连通, 则要求单位映射是同构 $K ->^~ H^0(X)$.
  + *Künneth 公式*, 即投影诱导的映射是分次代数同构
    $ H^n (X times_k Y) simeq plus.o.big_(i+j=n) H^i (X) times.o_K H^j (Y) $
    范畴地说就是 $H^*$ 是强对称幺半函子.
  + *Tate 扭转*需要被指定, 即给定一个对象 $K(1) in Pic(Vect_K)$, 利用张量积推广到 $K(n)$, 并定义 $V(n) = V times.o_K K(n)$;
  + *Poincaré 对偶*指定了*迹映射*
    $ Tr_X = integral_X : H^(2d)(X)(d) -> K $
    并且要求下面的配对是完美配对
    $ H^i (X) times.o_K H^(2d-i)(X)(d) -->^smile integral_X K $
    这诱导同构 $H^i (X)^or simeq H^(2d-i)(X)(d)$. 若 $X$ 几何连通则迹映射当与 Künneth 相容, 即
    $ integral_(X times_k Y)(alpha smile beta) = integral_X alpha integral_Y beta $
  + *代数闭链公理*要求对每个 $X$ 指定闭链类映射
    $ cl^r_X : CH^r (X)_QQ --> H^(2r)(X)(r) $
    给余维数 $r$ 的闭链指定 $2r$ 次的上同调类, 满足下述兼容性条件:
      - 与交积兼容, 即 $cl_X (alpha dot beta) = cl_X (alpha) smile cl_X (beta)$, 这等价于说存在分次环同态
        $ cl_X : CH^*(X)_QQ --> plus.o.big_(r>=0) H^(2r)(X)(r) $
      - 与拉回兼容, 即对 $f:X->Y$, $cl_X (f^! alpha) = f^* cl_Y (alpha)$;
      - 与推前兼容, 即对 $f:X->Y$, $cl_Y (f_* alpha) = f_* cl_X (alpha)$.
      - 归一化, 即 $integral_(Spec k)cl[Spec k] = 1$. 这推出对任意零维闭链 $alpha$ 有
        $ integral_X cl_X (alpha) = deg(alpha) $
]

Weil 上同调为基础可以发展出很多很多有趣的理论, 例如纯母题, 以及各种各样的上同调比较. 我们先关注一个 Weil 上同调的应用: Lefschetz 不动点公式.

= 结论的陈述

设 $X/k$ 是光滑射影簇, 纯维数 $d$, 给定一个自态射 $f : X -> X$, 考虑两个闭嵌入
$ Delta : X arrow.hook X times X, quad x |-> (x, x) $
以及
$ gamma_f : X arrow.hook X times X, quad x |-> (x,f(x)) $
其像分别记作 $Delta_X$ 和 $Gamma_f$, 显然不动点概形是下述 Cartesian 方形所决定的
#align(center, diagram(spacing: 24pt, {
  node((-1, -1), [$"Fix"(f)$])
  node((0, -1), [$X$])
  node((-1, 0), [$X$])
  node((0, 0), [$X times X$])
  edge((-1, -1), (0, -1), "->")
  edge((-1, -1), (-1, 0), "->")
  edge((-1, 0), (0, 0), [$Delta$], label-side: bottom, "->")
  edge((0, -1), (0, 0), [$gamma_f$], label-side: right, "->")
  edge(
    (rel: (0.12em, 0pt), to: (-1, -1)), (0, 0),
    marks: ((inherit: "corner", pos: 0, rev: false, size: 8, stroke: (join: "round", cap: "round")),),
    extrude: (),
  )
}))

由于 $dim Delta_X = dim Gamma_f = d$, 以及 $dim (X times X) = 2d$, 其期望相交维数为零.

#theorem(title:[Lefschetz 不动点公式])[
  对任意 Weil 上同调论 $H^*$, 有
  $ L(f) := deg(Delta_X dot Gamma_f) = sum_(i=0)^(2d) (-1)^i Tr(f^* | H^i (X)) $
  左端称之为 $f$ 的 *Lefschetz 数*.
]

#let Fix = math.op("Fix")

若所有的不动点都是孤立的 (恰当相交), 即 $dim Fix(f) = 0$ (非空假设), 此时可以将全局相交重数分解成局部相交重数的和, 即
$ L(f) = sum_(x in Fix(f)) i_x (Delta_X, Gamma_f) $
进一步若所有不动点都是横截相交点, 则
$ \#Fix(f) = L(f) $

= 核心引理

我们的核心工作是计算出上同调类 $cl[Delta_X] in H^(2d)(X times X)(d)$. 由 Künneth 公式有
$ H^(2d) (X times X) simeq plus.o.big_(i=0)^(2d) H^(2d - i)(X) times.o H^i (X) $
对于每个 $i$ 都选取一族基 $e_1^i,...,e_(b_i)^i in H^i (X)$, 其中 $b_i = dim_K H^i (X)$. 利用 Poincaré 对偶存在唯一的对偶基
$ e^or_(i,1), ..., e^or_(i,b_i) in H^(2d-i)(X)(d) $
满足
$ integral_X e^i_a smile e^or_(i,b) = delta_(a b) $

#lemma[
  在上述的约定下, 有
  $ cl[Delta_X] = sum_(i=0)^(2d)sum_(a=1)^(b_i) e^or_(i,a) times.square e^i_a = sum_(i,a)(-1)^i e^i_a times.square e^or_(i,a) $
  其中对 $alpha in H^i (X)$, $beta in H^j (Y)$, 
  $alpha times.square beta := pr_1^* alpha smile pr_2^* beta in H^(i+j)(X times Y)(m+n)$.
]

#proof[
  首先对任意 $alpha in H^r (X)$, 以及 $beta in H^(2d-r)(X)(d)$, 有
  $
  integral_(X times X) (alpha times.square beta) smile cl[Delta_X] stretch(=)_("闭链类与推前相容") integral_(X times X) (alpha times.square beta) smile Delta_* 1 \ 
  stretch(=)_("投影公式") integral_(X times X) Delta_* (Delta^* (alpha times.square beta) smile 1) = integral_(X times X) Delta_* Delta^* (alpha times.square beta) \
  stretch(=)_("推前的函子性") integral_X Delta^* (alpha times.square beta) = integral_X alpha smile beta
  $
  再设 $D = sum_(i,a) e^or_(i,a) times.square e^i_a$, 我们证明其满足同样的恒等式.
  $
  integral_(X times X) (alpha times.square beta) smile D stretch(=) sum_a (-1)^((2d-r)(2d-r)) lr((integral_X alpha smile e^or_(r,a))) lr((integral_X beta smile e^r_a)) \ 
  = integral_X lr((sum_a lr((integral_X alpha smile e^or_(r,a))) e^r_a )) smile beta stretch(=)_("展开对偶基") integral_X alpha smile beta
  $
  由 Künneth 公式以及 Poincaré 对偶的完美性, 这就推出了 $cl[Delta_X] = D$.
]

现在, 由 Poincaré 对偶, 有
$
H^(2d)(X times X) simeq plus.o.big_i H^(2d-i)(X) times.o H^i (X) \
simeq plus.o.big_i H^i (X)^or times.o H^i (X) \
simeq plus.o.big_i End_K (H^i (X))
$
在这一同构下, $[Delta_X] <--> id_(H^*(X))$, 从代数对应的视角看的话, 对角线就是恒等对应, 上同调将其视作是恒等线性映射.

= Lefschetz 不动点公式的证明

#proof[
  我们直接计算相交数. 我们有
  $
  deg(Delta_X dot Gamma_f) stretch(=)_"零维闭链的归一化" integral_(X times X) cl[Delta_X] smile cl[Gamma_f] \
  = integral_(X times X) cl[Delta_X] smile gamma_(f,*)1 stretch(=)_"投影公式" integral_X gamma_f^* cl[Delta_X] 
  $
  由于 $pr_1 compose gamma_f = id_X$ 以及 $pr_2 compose gamma_f = f$, 从而
  $ gamma_f^* (alpha times.square beta) = alpha smile f^* beta $
  继续刚才的等式有
  $
  deg(Delta_X dot Gamma_f) = integral_X gamma_f^* cl[Delta_X] stretch(=) integral_X gamma^*_f lr((sum_(i,a) e^or_(i,a) times.square e^i_a)) = sum_(i,a) integral_X e^or_(i,a) smile f^* e^i_a \
  $
  此时注意到 $deg e^or_(i,a) = 2d - i$, $deg f^* e^i_a = i$. 由 Koszul 交换律
  $
  e^or_(i,a) smile f^* e^i_a = (-1)^(i(2d-i)) f^* e^i_a smile e^or_(i,a) = (-1)^i f^* e^i_a smile e^or_(i,a)
  $
  于是
  $
  deg(Delta_X dot Gamma_f) = sum_i (-1)^i sum_a integral_X f^* e^i_a smile e^or_(i,a)
  $
  现在设 $f^*$ 在 $H^i (X)$ 的所选基下的矩阵为 $A_i$, 即
  $ f^* e^i_a = sum_b (A_i)_(b a) e^i_b $
  那么作线性代数
  $
  integral_X f^* e^i_a smile e^or_(i,a) = sum_b (A_i)_(b a) integral_X e^i_b smile e^or_(i,a) \
  = sum_b (A_i)_(b a) delta_(b a) = (A_i)_(a a)
  $
  于是
  $
  sum_a integral_X f^* e^i_a smile e^or_(i,a) = sum_a (A_i)_(a a) = Tr(A_i) = Tr(f^* | H^i (X))
  $
  综上, 我们证明了 Lefschetz 不动点公式.
]

= Gauss--Bonnet 公式 

取 $f = id_X$, 由 Lefschetz 公式有 $chi(X) = deg(Delta_X dot Delta_X)$, 另一方面自交公式给出 $Delta^*Delta_*1 = c_d (N_(Delta/(X times X)))$. 而对角线的法从满足 $N_(Delta/(X times X)) simeq T_X$, 于是我们得到 Gauss--Bonnet 公式
$ chi(X) = integral_X c_d (T_X) $
