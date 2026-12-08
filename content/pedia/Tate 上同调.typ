#import "../template.typ": *
#import "../abbrev.typ": *
#import "../refs.typ": *

#show: note

= Tate 上同调的引入

所谓 Tate 上同调是将群上同调和群同调的理论, 通过范数映射, 拼接成一个完整的上同调理论.

群上同调无非是不变量函子
$ (-)^G : Mod_(ZZ[G]) -> Ab, quad M |-> {m in M : forall g in G, g m = m} $
的右导出函子
$ H^n (G,M) = Ext^n_(ZZ[G]) (ZZ, M) $
群同调则是余不变量函子
$ (-)_G : Mod_(ZZ[G]) -> Ab, quad M |-> M / chevron.l g m - m : g in G, m in M chevron.r $
的左导出函子
$ H_n (G,M) = Tor_n^(ZZ[G]) (ZZ, M) $

等价地, 从范畴论的角度看, 将 $M$ 视作函子
$ M : "B"G -> Ab $
那么
$ M^G = lim_("B"G) M, quad M_G = colim_("B"G) M $

= 范数映射

下面我们假设 $G$ 是有限群, $M$ 是 $G$-模. 由于 $G$ 有限, 我们可以在群环中定义*范数元*
$ Nm_G := sum_(g in G) g in ZZ[G] $
