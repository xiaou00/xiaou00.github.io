#import "../../template.typ": *
#import "../../abbrev.typ": *

#show: note

= 核心思想

母题 (动机 / 恒机) 论的核心是考察代数簇的各类上同调之间的联系. Grothendieck 的设想是: 既然 Betti 上同调, 平展上同调, de Rham 上同调, 晶体上同调等具有相似的结构, 是否存在先于这些理论的内在对象. 换句话说, 存在一个范畴 $DM(k)$, 我们将其称为动机范畴. 动机范畴将代数几何对象的上同调理论 $H : Sm_k^opp -> Dcat(k)$, 过 $DM(k)$ 分解. 也就是说:

+ 存在一个函子 $M : Sm_k -> DM(k)$, 将代数簇送到其对应的动机对象;
+ 存在一个函子 $R : DM(k)^opp -> Dcat(k)$, 将动机对象送到其对应的上同调对象.

= 笔记目录

#note-ref("01 Weil 上同调论")

#note-ref("02 Chow 母题")
