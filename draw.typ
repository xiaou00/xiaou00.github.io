#import "@preview/fletcher:0.6.0" as fletcher: cetz, node

#let accent = rgb("#00848e")

// 标签外侧留 0.2em, 靠近箭头的一侧再留 0.25em.
// 等边三角图的斜边与水平线成约 60 度, 将留白分到两个方向.
#let edge(label-side: auto, ..args) = {
  let sep = (rest: 0.2em)
  if label-side in (left, right, top, bottom) {
    sep.insert(repr(label-side.inv()), 0.45em)
  } else if label-side in (top + left, top + right, bottom + left, bottom + right) {
    sep.insert(repr(label-side.x.inv()), 0.2em + 0.25em * calc.cos(30deg))
    sep.insert(repr(label-side.y.inv()), 0.2em + 0.25em * calc.sin(30deg))
  } else {
    return fletcher.edge(label-side: label-side, ..args)
  }
  // 箭头末端缩进了半个线宽, 将标签移回两端的中点.
  fletcher.edge(label-side: label-side, label-sep: sep, label-pos: 50% + 0.01em, ..args)
}

// 网页中用 Typst 的排版引擎生成矢量图, 保留原生 Typst 预览.
#let drawing(body, alt: "插图") = context {
  if target() == "html" {
    html.div(class: "drawing", role: "img", aria-label: alt, html.frame(body))
  } else {
    align(center, body)
  }
}

#let canvas(alt: "几何图", ..args) = drawing(cetz.canvas(..args), alt: alt)
#let diagram(alt: "关系图", ..args) = {
  // 用实际字形边界计算节点高度, 给分子和分母留出空间.
  show math.equation: set text(top-edge: "bounds", bottom-edge: "bounds")
  show math.equation: math.text
  // 网格按文字的矩形排版. 近似方形的节点让箭头停在外接圆上.
  let math-node(n) = {
    let inset = n.style.inset
    if n.extrude == 0 or type(inset) != length { return fletcher.shapes.rect(n) }
    inset = inset.to-absolute() / n.unit-length
    let (w, h) = n.size.map(x => x - 2 * inset)
    if calc.max(w, h) < 1.5 * calc.min(w, h) {
      let radius = calc.sqrt(w * w + h * h) / 2 + inset + n.extrude
      cetz.draw.circle((0, 0), radius: radius)
    } else {
      fletcher.shapes.rect(n)
    }
  }

  drawing(fletcher.diagram(
    spacing: (2.35em, 2em),
    edge-stroke-thickness: 0.04em,
    node: (shape: "object", object: (draw: math-node)),
    node-inset: 0.12em,
    node-outset: 0.2em,
    ..args,
  ), alt: alt)
}

#let pullback(at: (0, 0), size: 0.36em, offset: (0.7em, -0.72em)) = {
  cetz.draw.content(
    (rel: offset, to: (uv: at)),
    box(width: size, height: size, stroke: (left: 0.04em, top: 0.04em)),
    padding: 0pt,
  )
}
