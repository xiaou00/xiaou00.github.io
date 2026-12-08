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

= 定义

#definition[
一个*局部域* (local field) 是一个非离散, 局部紧的 Hausdorff 拓扑域.
]
#remark[
按照其拓扑是否由 Archimedes 绝对值诱导, 可以分为两大类: 

+ *Archimedes 局部域*, 例如 $RR$ 和 $CC$.
+ *非 Archimedes 局部域*, 例如 $QQ_p$ 的有限扩张和 $FF_q ((t))$.
]
其中 $QQ_p$ 的赋值是经典的 $p$-进赋值. $FF_q ((t))$ 是有限域 $FF_q$ 上的 Laurent 级数域, 具体而言
$ FF_q ((t)) = lr( {sum_(n = N)^oo a_n t^n : N in ZZ, a_n in FF_q} ) $
赋值则定义为
$ v_t : FF_q ((t))^times -> ZZ \\
v_t lr((sum_(n = N)^oo a_n t^n)) = min{n in ZZ : a_n != 0} $
其拓扑由 $v_t$ 诱导. 赋值环为
$ cal(O)_(v_t) = {f in FF_q ((t)) : v_t (f) >= 0} = FF_q [|t|] $
赋值理想为 $(t)$, 剩余域为 $FF_q$.

= 非 Archimedes 局部域

非 Archimedes 的情形是我们尤为关注的. 对于非 Archimedes 的情形, 我们有下述刻画:

#proposition[
设 $K$ 是一个域, 则下列条件等价:

+ $K$ 是非 Archimedes 的局部紧赋值域.
+ $K$ 关于#pedia("赋值")[离散赋值]完备且剩余域有限.
+ $K$ 是某个完备离散赋值环的分式域, 且其剩余域有限.
]
从代数几何的角度看, 一个 (非 Archimedes) 局部域对应于一个局部几何对象 $X = Spec cal(O)_K$, 其泛点编码局部域 $K$, 闭点编码剩余域 $k_K$, 极大理想的各次幂编码无穷小的邻域.
