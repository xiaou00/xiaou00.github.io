#import "../../template.typ": *
#import "../../abbrev.typ": *
#import "@preview/fletcher:0.5.8": *

#show: note

#let SmProj = math.sans("SmProj")
#let GrVect = math.sans("GrVect")
#let Chow = math.sans("Chow")

= Chow 母题

#objective[
  我们的目标是构造:

  + $QQ$-线性, 加性, 幂等完备的对称幺半范畴 $Chow(k)_QQ$;
  + 反变的对称幺半函子 $M : SmProj_k^opp -> Chow(k)_QQ$, 使得对任意系数域为 $K$ 的 Weil 上同调理论 $H^* : SmProj_k^opp -> CAlg(GrVect_K)$, 存在实现函子 $R_H : Chow(k)_QQ -> GrVect_K^"fd"$ 使得下图交换
    #web-diagram(diagram(spacing: 24pt, {
      node((-1, 0), [$SmProj_k^opp$])
      node((0, 0), [$Chow(k)_QQ$])
      node((-0.5, 0.866025), [$GrVect^"fd"_K$])
      edge((-1, 0), (0, 0), [$M$], label-side: left, "->")
      edge((0, 0), (-0.5, 0.866025), [$R_H$], label-side: left, "->")
      edge((-1, 0), (-0.5, 0.866025), [$H^*$], label-side: right, "->")
    }))
]

