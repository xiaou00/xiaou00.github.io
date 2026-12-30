#let post = (
  title: "Typst 示例 - 每次取 $$1/2$$",
  date: "2026-12-28",
  summary: "一张纸分了 $n$ 次, 还剩多少? 用这个问题练习公式, 定理, 引用, 表格和绘图.",
  show-source: true, // 新文章可以删掉这一行. 开启后, 网页会展示整份源文件.
)

#import "/config/math.typ": *
#import "/config/diagrams.typ": *
#show: math-style

// 从这里开始试写. 改成 3 或 5, 保存后对照图和表.
#let steps = 4

运行 `./blog edit posts/example.typ`, 把文件开头的 `#let steps = 4` 改成 `5` 并保存. 看看下图的空白和表格的最后一行有什么变化.

= 在纸上画一个级数

#objective[
  一张纸的面积是 $1$. 每次把余下的纸分成两半, 取走一半. 把所有取走的部分拼起来, 能铺满原来的长方形吗?
] <demo:goal>

// CeTZ 的坐标以厘米为单位. 每轮把左半或下半涂成青色.
#canvas(alt: "经过 " + str(steps) + " 次对半分割的长方形, 青色表示取走的部分, 右上角的白色表示余量.", {
  import cetz.draw: *
  let w = 8
  let h = 4
  let x = 0
  let y = 0
  for k in range(1, steps + 1) {
    let dx = if calc.odd(k) { (w - x) / 2 } else { w - x }
    let dy = if calc.even(k) { (h - y) / 2 } else { h - y }
    let shade = accent.lighten(100% - 80% / k)
    rect((x, y), (x + dx, y + dy), fill: shade, stroke: white + 1.5pt)
    if k <= 5 {
      let ink = if k == 1 { white } else { rgb("#18474a") }
      let size = if k < 4 { 11pt } else { 9pt }
      let label = text(fill: ink, size: size)[$1/#(calc.pow(2, k))$]
      content((x + dx / 2, y + dy / 2), label)
    }
    if calc.odd(k) { x += dx } else { y += dy }
  }
  rect((0, 0), (w, h), stroke: accent + .6pt)
  if steps <= 5 {
    content(((x + w) / 2, (y + h) / 2), text(fill: accent, size: 9pt)[$R_#steps$])
  }
})

#construction(title: [交替对折])[
  第一刀竖着切, 取走左半. 第二刀横着切, 取走下半. 交替进行 #steps 次后, 右上角的白色小块就是剩下的纸.
] <demo:cut>

图用 CeTZ 的 `#canvas` 绘制. 试着把源码里的 `accent.lighten(...)` 换成 `accent`, 所有色块就会变成同一种青色.

= 从记号到公式

在标题和简介里可以写 `$$1/2$$`. 正文里, `$1/2$` 排成 $1/2$, `$frac(1, 2)$` 排成 $frac(1, 2)$. 普通括号固定大小, 需要伸缩时显式写 `lr`.

$ (frac(1, 2))^n quad "与" quad lr((frac(1, 2)))^n $

#definition(title: [部分和 $S_n$ 与余量 $R_n$])[
  记前 $n$ 次取走的总面积为 $S_n$, 剩余面积为 $R_n$. 约定 $S_0 = 0$, $R_0 = 1$.
] <demo:area>

#example(title: [前两次分割])[
  第一次取走 $1/2$, 第二次取走 $1/4$, 所以 $S_2 = 3/4$, $R_2 = 1/4$.
] <demo:two>

#claim[
  任意一步都满足 $S_n + R_n = 1$. 每块纸要么已取走, 要么还留在右上角.
] <demo:total>

#lemma(title: [余量每次减半])[
  由 @demo:cut, 每次操作后都有 $R_(n+1) = R_n/2$. 从 $R_0 = 1$ 出发, 反复代入便得
  $ R_n = frac(1, 2^n). $ <demo:remainder>
] <demo:half>

在 `#lemma[...]` 末尾加 `<demo:half>`, 写 `@demo:half` 就会得到 @demo:half. 占行公式的标签写在结束的 `$` 后, 例如 `<demo:remainder>`. 用 `@demo:remainder` 就能跳到 @demo:remainder. 换一篇文章也能用这两个标签.

= 用表格核对

#proposition[
  将 @demo:remainder 代入 @demo:total, 就能算出前 $n$ 块纸的总面积.
  $ S_n = 1 - frac(1, 2^n). $ <demo:sum>
] <demo:finite>

// table.header 声明表头. 循环每次生成一行的三个单元格.
#table(
  columns: 3,
  table.header([次数 $n$], [已取走 $S_n$], [剩余 $R_n$]),
  ..range(1, steps + 1).map(n => {
    let d = calc.pow(2, n)
    ([#n], [$#(d - 1)/#d$], [$1/#d$])
  }).flatten(),
)

可以用 @demo:two 核对表格的第二行数据. 表格用 `#table` 写成, `table.header` 指定表头. 它与上面的图共用 `steps`, 每多切一次就多一行.

= 用交换图读递推式

#question[
  只知道 $S_n$ 时, 怎样得到 $S_(n+1)$?
] <demo:question>

#answer[
  在已取走的部分上加上余量的一半, 就得到
  $ S_(n+1) = S_n + frac(1-S_n, 2) = frac(1+S_n, 2). $
] <demo:answer>

// Fletcher 用节点和带标签的箭头描述两条路径.
#diagram(
  alt: "从部分和到余量的交换图, 上边是 x 映到 (1+x)/2, 下边是余量减半, 两条竖边都是取补.",
  spacing: (7em, 4em),
  node((0, 0), $S_n$),
  node((1, 0), $S_(n+1)$),
  node((0, 1), $R_n$),
  node((1, 1), $R_(n+1)$),
  edge((0, 0), (1, 0), $x |-> (1+x)/2$, "->", label-side: top, stroke: accent),
  edge((0, 0), (0, 1), $x |-> 1-x$, "->", label-side: left),
  edge((1, 0), (1, 1), $x |-> 1-x$, "->", label-side: right),
  edge((0, 1), (1, 1), $x |-> x/2$, "->", label-side: bottom),
)

青色箭头给出 @demo:question 的答案. 从左上角出发, 先向下再向右, 就是先求余量再减半. 先向右再向下, 则是先更新部分和再求余量. 两条路通向同一个 $R_(n+1)$.

这个交换图用 Fletcher 的 `#diagram` 绘制. 用 `node` 放置四个节点, 用 `edge` 画出带公式的箭头.

= 从有限步到无穷步

#theorem(title: [等比级数求和])[
  若 $r in #R$ 且 $abs(r) < 1$, 则
  $ sum_(k=1)^infinity r^k = frac(r, 1-r) $ <demo:geometric>
] <demo:theorem>

#proof[
  令 $T_n = r + r^2 + dots + r^n$. 将 $T_n$ 与 $r T_n$ 相减, 中间的项恰好抵消, 只剩下 $(1-r) T_n = r - r^(n+1)$. 因为 $abs(r) < 1$, 右边趋于 $r$. 两边除以 $1-r$ 即得 @demo:geometric.
]

#corollary[
  在 @demo:theorem 中取 $r = 1/2$, 取走的总面积便是
  $ 1/2 + 1/4 + 1/8 + dots = 1. $
] <demo:unit>

#remark[
  回到 @demo:goal. 对每个有限的 $n$, @demo:remainder 中的余量都大于零. 当 $n$ 趋于无穷时, 余量趋于零, 取走的总面积才趋于 $1$.
] <demo:limit>

// 用同一个构造器给自己的环境命名.
#let exercise = statement.with([练习], prefix: "H")
#exercise(title: [换一个比例])[
  如果每次取走余下纸张的三分之一, 第 $n$ 次取走的面积是多少? 试着用 @demo:geometric 验证总面积.
] <demo:exercise>

最后的练习用 `#let exercise = statement.with([练习], prefix: "H")` 定义, 按 `H` 独立编号. 右键点击它的编号可以复制永久链接. 回到首页按 `/`, 输入这四个字符再打开搜索结果, 就能直接跳回这里.
