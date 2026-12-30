# xiaou0 的数学 blog

用 Typst 写文章, 生成可直接打开的静态网页. 站名和首页简介在 [site.typ](site.typ) 开头.

将 [Typst 写作示例](example.typ) 复制到 `posts/` 后, 运行 `./blog edit posts/example.typ`, 把 `#let steps = 4` 改成 `5` 后保存, 对照纸片分割图和表格的变化. 网页里可以展开 "查看本篇 Typst 源码".

## 预览和发布

需要 Python 3.8 以上版本 (仅用标准库) 和 Typst CLI 0.15.x, 本项目用 Typst 0.15.1 验证. 首次编译示例文章时, 若本机没有缓存, Typst 会下载 [Fletcher 0.6.0](https://typst.app/universe/package/fletcher/) 和 CeTZ 0.5.3. 交换图与独立画布共用同一份 CeTZ.

### 实时编辑

```sh
./blog edit posts/example.typ # 直接预览写作示例
./blog edit                   # 从首页开始预览
```

任选一条命令, 在自己的编辑器里写 `.typ`. 首次编译成功后会打开默认浏览器. 保存文件后, 网页自动刷新, 尽量保持正在阅读的段落和首页搜索状态. 编译失败时保留上次成功的页面, 终端显示报错, 修正后保存即可继续. 按 `Ctrl+C` 停止.

编辑模式使用本地 `.preview/` 目录, 不占用端口. 可加 `--no-open` 禁止自动打开浏览器, 手动打开终端打印的文件地址. 删除或改名当前文章后, 预览会回到首页.

### 构建和发布

```sh
./blog build          # 生成 dist/ 后退出
./blog watch          # 持续更新 dist/, 浏览器需手动刷新
./blog dev            # 使用 Typst 自带的 HTTP 实时预览服务
```

发布前运行 `./blog build`, 只上传 `dist/`. 旧命令 `./blog build --once` 仍可用. 自动刷新脚本仅用于编辑模式. 所有监听模式都复用 Typst 编译缓存, 自动跟踪文章的增删和改名, 以及模板和引用资源的变化.

## 写文章

在 `posts/` 下新建 `tangent.typ`, 文件名决定文章地址. 每个文件开头写三个字符串, 后面直接写 Typst 正文.

```typ
#let post = (
  title: "曲线 $$y = x^2$$ 在 $x = 1$ 处的切线",
  date: "2026-12-27",
  summary: "从割线斜率的极限求出切线方程.",
)

#import "/config/math.typ": *
#show: math-style

= 计算斜率

取曲线上横坐标为 $1$ 和 $1 + h$ 的两点. 割线斜率为

$ frac((1+h)^2 - 1, h) = 2 + h. $

令 $h$ 趋于零, 得到切线 $y = 2x - 1$.
```

标题和简介都可用 `$...$` 或 `$$...$$`, 内部写 Typst 数学语法. 正文沿用 Typst 的 `$x^2$` 行内公式和 `$ x^2 $` 独立公式. 日期按 `YYYY-MM-DD` 填写, 首页自动倒序排列.

源码展示默认关闭. 在 `post` 中设置 `show-source: true` 会公开这篇文章的完整源文件, 包括注释. 按示例新建文章时, 可删掉这一行, 并为新文章换用独立的标签.

首页搜索匹配标题, 简介和公式源码. 输入完整的四位 Tag 后, 点击搜索结果可直达对应环境或公式. 按 `/` 聚焦搜索, 按 `Esc` 清空. 关闭 JavaScript 后仍可阅读和跳转.

## 数学环境与引用

沿用 `#import "/config/math.typ": *`. 所有环境都可以省略标题, 标题里可以写公式.

```typ
#definition(title: [偶数])[
  若存在整数 $k$ 使 $n = 2k$, 则称 $n$ 为偶数.
] <def:even>

#example[取 $k = 3$, 就得到偶数 $6$.] <ex:six>

#lemma(title: [偶数的和])[
  两个偶数之和仍是偶数.
] <lem:even-sum>

#proof[
  由 @def:even, 可将两个偶数写成 $2a$ 和 $2b$.
  它们的和为 $2(a+b)$, 这就证明了 @lem:even-sum.
]

#remark[同样的论证也适用于两个偶数的差.]
```

| 首位 | 写法 | 名称 | 首位 | 写法 | 名称 |
| --- | --- | --- | --- | --- | --- |
| D | `definition` | 定义 | T | `theorem` | 定理 |
| P | `proposition` | 命题 | L | `lemma` | 引理 |
| C | `corollary` | 推论 | S | `claim` | 断言 |
| Q | `question` | 问题 | A | `answer` | 解答 |
| R | `remark` | 注 | G | `objective` | 目标 |
| B | `construction` | 构造 | E | `$ ... $ <标签>` | 占行公式 |
| X | `example` | 例 | 无 | `proof` | 证明 |

以上编号环境都用 `<标签>` 标记, 在本站任意文章中用 `@标签` 引用. 例如 `@ex:six` 显示为 "例 X001". 标签名可以自定, `def:` 和 `eq:` 等前缀可省略. 编号首位由环境类型决定.

`#example(title: [标题])[正文]` 和注, 构造一样使用行内标题. 自定义环境默认与例共用 `X` 序号. 如需独立编号, 可指定未占用的字母, 例如 `#let fact = statement.with([事实], prefix: "F")`.

`#proof[...]` 不编号, 默认以 "证明." 开头, 结尾自动添加空心方块. 可以用 `#proof(title: [另一种证明])[...]` 改标题. 证明内带标签的占行公式仍按 `E` 编号.

### 占行公式

在结束的 `$` 后加标签. 环境内的公式也可以独立标记, 与外层环境各占一个全站编号.

```typ
#theorem(title: [勾股定理])[
  设直角三角形的两条直角边长为 $a, b$, 斜边长为 $c$, 则
  $ a^2 + b^2 = c^2. $ <pyth>
] <right-triangle>
```

在同一篇或另一篇文章里直接写 `由 @right-triangle 中的 @pyth 可知...`. 引用会显示为可点击的环境名或公式编号. 行内公式和没有标签的占行公式不占编号. [写作示例](example.typ) 中的 `@demo:half` 和 `@demo:remainder` 分别引用引理及其内部的公式.

### 永久编号

四位编号的首位表示类型, 后三位按前缀分别递增. 同类条目跨文章连续编号, 从 `001` 到 `ZZZ`, 跳过容易与数字 `0` 混淆的字母 `O`. 例如首篇写了定义 `D001`, 定理 `T001` 和公式 `E001`, 下一篇新增的定义就是 `D002`. 使用同一前缀的自定义环境也共用一套序号.

也可以按编号引用, 例如 `@D001`. 右键点击编号可以复制 `tag/D001.html` 这样的永久链接. 在首页搜索时可以输入 `D001` 或 `@D001`.

编号保留规则参考 [Stacks Project](https://stacks.math.columbia.edu/tags). 同一标签改换类型时, 使用新类型的下一个可用编号. 改回原类型时恢复原编号. 新旧编号都能用于引用, 搜索和跳转. `tags.json` 中有多个编号的条目按顺序列出当前编号和历史别名. 分配新号时会跳过历史别名和已删除条目的编号.

- **环境和公式的标签必须全站唯一**. 保留标签即可自由修改内容, 调整顺序, 改文件名或移到另一篇文章. 如需改标签名, 同步修改引用和根目录 [tags.json](tags.json) 中的键名, 保留编号.
- 无标签的环境也会自动编号. 此时通过环境类型和标题辨认, 没有标题时用正文, 重复项按出现顺序区分. 改动这些内容可能得到新编号.
- `./blog edit` 和 `./blog dev` 为新增环境显示临时编号. `./blog build` 或 `./blog watch` 成功后才写入根目录的 `tags.json`. 将它和文章一起保存到版本库, 别用只列出当前环境的 `dist/tags.json` 覆盖它.

## ECMF 数学写法

网站默认横排斜杠并固定普通括号的大小. 标题和简介自动加载 [数学记号](config/math.typ). 在正文前保留 `#import "/config/math.typ": *`, 就可以和 ECMF 一样使用显式的 `frac`, `lr` 及[常用简写](config/abbrev.typ).

| 写法 | 效果 |
| --- | --- |
| `$a/b$`, `$Sm/k$` | 横排斜杠. 单独的斜杠写 `$\/$` |
| `$frac(a, b)$` | 上下分数 |
| `$(frac(a, b))$` | 普通括号保持固定大小 |
| `$lr((frac(a, b)))$` | 括号随分数伸缩 |
| `$#Z$`, `$Z$` | 分别为黑板体和斜体 |
| `$Set$`, `$setof(x, x > 0)$` | 集合范畴和集合构造 |

例如 `title: "从 $$Sm/k$$ 到 $$Cor_k$$"`. 记号保存在本项目内, 无需另外安装 ECMF. `#show: math-style` 让单篇 Typst 预览沿用网页的斜杠和括号规则. 从项目根目录单独编译时加上 `--root .` 以便解析导入路径.

## 表格

直接用 `#table`, 表格和单元格内容默认居中. `table.header` 标记的表头自动使用青色. 宽表可以在网页内横向滚动.

```typ
#table(
  columns: 3,
  table.header([迭代次数 $n$], [近似值 $x_n$], [绝对误差]),
  [1], [$3/2$], [0.08578644],
  [2], [$17/12$], [0.00245310],
  [3], [$577/408$], [0.00000212],
)
```

## 画图

在文章里导入 [draw.typ](draw.typ), 用 `#canvas` 画 CeTZ 图, 用 `#diagram` 画 Fletcher 图. 两个函数会把图形嵌入网页为 SVG. 也可沿用 ECMF 的 `#import "/config/diagrams.typ": *` 和 `pullback()` 角标.

```typ
#import "../draw.typ": canvas, cetz, diagram, node, edge

#canvas(alt: "一个圆", {
  import cetz.draw: *
  circle((0, 0), radius: 1)
})

#diagram(
  alt: "从 A 到 B 的映射 f",
  node((0, 0), $A$),
  node((1, 0), $B$),
  edge((0, 0), (1, 0), $f$, "->", label-side: top),
)
```

完整示例见 [纸片分割与递推交换图](example.typ). 已有的绘图代码也可以导入 `drawing`, 用 `#drawing(alt: "图的说明")[...]` 包起来.

### 从 Quiver 粘贴交换图

文章开头已有 `#import "/config/diagrams.typ": *` 或 `#import "/template.typ": *` 时, 在 Quiver 按 `Ctrl+E`, 复制 Typst 图表代码, 保留外层的 `#align(center, ...)`. 跳过导出面板顶部的 Fletcher 导入行, 以免覆盖博客的 SVG 输出函数.

Fletcher 0.6.0 的 `label-side` 可按页面方向选 `top`、`bottom`、`left`、`right`. 例如向右的箭头用 `top` 把标签放在上方, 斜边可用 `top + right`. 如果旧图的标签按箭头前进方向分左右, 可按下表转换.

| 箭头方向 | 原来在箭头左侧 | 原来在箭头右侧 |
| --- | --- | --- |
| 向右 | `top` | `bottom` |
| 向下 | `right` | `left` |
| 向左 | `bottom` | `top` |
| 向上 | `left` | `right` |

`label-side: center` 把标签放在箭头上. `label-pos: 70%` 让标签沿箭头移动到全长的 70% 处. 如果三角形内的标签重叠, 可以用 `spacing: (8em, 5em)` 分别调宽列距和行距.

三角图中用 `name: <a>` 给顶点命名, 用 `((<a>, 50%, <b>), 100% / 3, <c>)` 定位重心. 拉回方形可用 `pullback()` 或 Fletcher 内置的 `corner` 标记, 例见 [Lefschetz 不动点](posts/lefschetz-fixed-point.typ).

Typst 的 [HTML](https://typst.app/docs/reference/html/) 和 [Bundle](https://typst.app/docs/reference/bundle/) 导出仍属实验功能. 公式默认使用 MathML. 若编译器提示某些排版被忽略, 可用 `#drawing` 将相应内容按原版式渲染为 SVG.
