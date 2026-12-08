#import "../../template.typ": *
#import "../../abbrev.typ": *
#import "../../refs.typ": *
#let ZZ = math.bb("Z")
#let QQ = math.bb("Q")
#let RR = math.bb("R")
#let CC = math.bb("C")
#let NN = math.bb("N")
#let FF = math.bb("F")
#let Fld = math.sans("Fld")
#show: note

= 核心目标

局部类域论的核心目标是通过#pedia("局部域") $K$ 自身的乘法群 $GL_1 (K)$ 完整的描述 $K$ 的所有有限 Abel 扩张, 以及绝对 Galois 群的最大 Abel 商的理论. 其最终目标是架构一个拓扑群的同构
$ hat(K^times) -->^~ G^"ab"_K $
其中 $G_K = Gal(K^sep/K)$ 是绝对 Galois 群, $hat(K^times)$ 代表相对于有限指数子群的逆有限完备化.

= 目录

#note-ref("01 局部域的基础理论")
#note-ref("02 Galois 上同调")
