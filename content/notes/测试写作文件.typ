#import "../template.typ": *
#import "@preview/fletcher:0.5.8": diagram, node, edge

#show:note

#definition(title:[测试])[
  常规测试 *粗体测试*.
] <def-test>

#note-ref("./测试写作文件.typ","引用测试")

#note-ref("./测试写作文件.typ", target:<def-test>, "引用标签测试")

#theorem(title:[测试定理])[
  $1+1=2$.
]

#proof[
  测试证明.
]

#construction(title:[构造])[
  构造
]

#remark(title:[测试备注])[
  测试备注.
]
