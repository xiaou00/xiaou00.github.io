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

== 对应范畴

我们知道 Chow 群的概念, 设 $X$ 是光滑射影 $k$-概形, 余维 $r$ 的代数闭链群
$ Z^r (X) = plus.o.big_(Z subset X "整" \ "codim"_X Z = r) ZZ dot [Z] $
在此基础上商掉有理等价关系, 得到余维 $r$ 的 *Chow 群* (Chow group):
$ CH^r (X) = Z^r (X) / tilde_"rat" $
下面统一取有理系数, 即 $CH^r (X)_QQ = CH^r (X) times.o_ZZ QQ$. 并且由于 $X$ 光滑, Chow 群存在交积
$ CH^r (X)_QQ times.o CH^s (X)_QQ --> CH^(r+s) (X)_QQ $
使得 $CH^* (X)_QQ$ 构成交换分次代数.

Grothendieck 的构思是: 将普通代数几何中的态射 $f : X -> Y$ 拓宽, 可以用其图像 $Gamma_f subset X times Y$ 来表示. 我们不必要求图像必然来自于某个态射, 取而代之可以令一般的代数闭链也视作一种广义态射.

#construction(title:[Chow 对应])[
  设 $X,Y$ 是光滑射影 $k$-概形, $X$ 纯维数 $d_X$, 定义 $X$ 到 $Y$ 的次数 $r$ 的 *Chow 对应* (Chow correspondence) 为
  $ Corr^r (X,Y) = CH^(d_X + r) (X times_k Y)_QQ $
  特别地
  $ Corr^0 (X,Y) = CH^(d_X) (X times_k Y)_QQ $
]

#construction(title:[对应的复合])[
  现在给定 $alpha in Corr^r (X,Y)$ 和 $beta in Corr^s (Y,Z)$, 考虑三重乘积 
]
