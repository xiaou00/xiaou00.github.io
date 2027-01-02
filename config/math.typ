// ECMF 的数学记号, 本地副本.
#import "abbrev.typ": *
#import "environments.typ" as env: (
  statement, definition, theorem, proposition, lemma, corollary, claim, question,
  answer, remark, objective, construction, example, proof,
)

// / 默认横排, 显式 frac(a, b) 保留竖式分数.
#let frac = math.frac.with(style: "vertical")
// 普通括号使用模板的固定大小, 显式 lr(...) 自动适配内容.
#let lr = math.lr.with(size: 100%)
#let N = math.bb("N")
#let Z = math.bb("Z")
#let Q = math.bb("Q")
#let R = math.bb("R")
#let C = math.bb("C")
#let A = math.bb("A")
#let P = math.bb("P")
#let id = math.upright("id")
#let div = math.upright("div")
#let xto(label) = math.attach(sym.arrow.r.long, t: label)
#let abs(body) = math.abs(body)
#let norm(body) = math.norm(body)
// Set 沿用 Website 的集合范畴记号, 集合构造使用 setof.
#let setof(a, b) = $lr({thin #a mid(|) #b thin})$
#let Supp = math.op("Supp")
#let Ass = math.op("Ass")
#let Div = math.op("Div")
#let codim = math.op("codim")
#let im = math.op("im")
#let Sm = math.sans("Sm")
#let Pcat = math.sans("P")
#let PST = math.sans("PST")

#let term(zh, en) = [#strong(zh)~(#en)]

#let HTT(section: none) = link("https://www.math.ias.edu/~lurie/papers/HTT.pdf")[[HTT#if section != none [, #section]]]
#let HA(section: none) = link("https://www.math.ias.edu/~lurie/papers/HA.pdf")[[HA#if section != none [, #section]]]
#let Kerodon(tag) = link("https://kerodon.net/tag/" + tag)[[Kerodon, Tag #tag]]
#let Stacks(tag) = link("https://stacks.math.columbia.edu/tag/" + tag)[[Stacks, Tag #tag]]

// ECMF 正文与图中的公式共用这一套排版.
#let math-style(body) = {
  set math.frac(style: "horizontal")
  set math.lr(size: 0.95em)
  show math.accent.where(accent: "\u{302}"): set math.accent(size: 100% + 0.3em)
  show math.equation: set text(font: ("Libertinus Math", "New Computer Modern Math", "Source Han Serif"))

  // Typst 导出 MathML 时会忽略数学下划线. 让横线随内容伸缩, 上下标留在外面.
  show math.underline: it => context {
    if target() != "html" { return it }
    html.elem("munder", attrs: (accentunder: "true"), {
      html.elem("mrow", it.body)
      math.stretch(math.class("unary", sym.underscore))
    })
  }

  // HTML 导出只为固定大小设置 minsize, 浏览器仍会拉长括号.
  // 直接输出内部符号, 让 MathML 禁用伸缩. 显式 lr 和图中的原生排版照常保留.
  show math.lr: it => context {
    if target() == "html" and it.size == 0.95em { it.body } else { it }
  }
  if "manifest" in sys.inputs { body } else {
    set text(font: ("Libertinus Serif", "Source Han Serif"))
    // 单篇排版沿用网页的表格对齐和浅青色间隔行.
    show table: set align(center)
    show table: set text(size: .94em)
    set table(
      align: center + horizon,
      inset: (x: 1em, y: .55em),
      stroke: none,
      fill: (_, y) => if calc.odd(y) { rgb("#f2f8f8") },
    )
    show table: it => {
      let header = it.children.any(cell => cell.func() == table.header)
      show table.cell.where(y: 0): set text(fill: rgb("#007a82"), weight: "bold") if header
      let rule = .6pt + rgb("#91bfc1")
      block(stroke: (top: rule, bottom: rule), it)
    }
    context env.reference-style(env.catalog(), body)
  }
}
