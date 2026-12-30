// 编号环境共用一种 figure, 因而可以直接用 Typst 的 <标签> 和 @引用.
#let statement(name, title: none, compact: false, prefix: "X", body) = {
  assert(prefix.contains(regex("^[A-NP-Z]$")), message: "Tag 前缀应为除 O 外的一位大写字母.")
  figure(
    kind: "blog-statement", supplement: name, numbering: "1", outlined: false,
    metadata((title: title, body: body, compact: compact, prefix: prefix)),
  )
}
#let definition = statement.with([定义], prefix: "D")
#let theorem = statement.with([定理], prefix: "T")
#let proposition = statement.with([命题], prefix: "P")
#let lemma = statement.with([引理], prefix: "L")
#let corollary = statement.with([推论], prefix: "C")
#let claim = statement.with([断言], prefix: "S")
#let question = statement.with([问题], prefix: "Q")
#let answer = statement.with([解答], prefix: "A")
#let remark = statement.with([注], prefix: "R", compact: true)
#let objective = statement.with([目标], prefix: "G")
#let construction = statement.with([构造], prefix: "B", compact: true)
#let example = statement.with([例], prefix: "X", compact: true)

// 证明本身不进入编号表, 其中的公式和引用仍按正文处理.
#let proof(body, title: [证明]) = context {
  let heading = if title != none and title != [] { [#title.] }
  if target() == "html" {
    html.div(class: "proof")[
      #if heading != none { html.strong(class: "proof-head", heading) }
      #body
      #html.span(class: "qed", aria-hidden: true)[□]
    ]
  } else {
    block(width: 100%, breakable: true, above: .8em, below: .65em)[
      #set align(left)
      #set par(first-line-indent: 0pt)
      #if heading != none { text(weight: "bold", fill: rgb("#007a82"), heading) }
      #body #h(1fr) #text(fill: rgb("#627476"))[$square$]
    ]
  }
}

#let statements = figure.where(kind: "blog-statement")
#let displays = math.equation.where(block: true)

// 首位表示类型. 后三位按前缀分别递增, 同类条目跨文章共用序号.
#let serial(n) = {
  let alphabet = "0123456789ABCDEFGHIJKLMNPQRSTUVWXYZ"
  assert(n < 35 * 35 * 35, message: "三位序号已用完.")
  let code = ""
  for _ in range(3) {
    code = alphabet.at(calc.rem(n, 35)) + code
    n = calc.quo(n, 35)
  }
  code
}

// 同一个标签改过编号时, 第一项是当前编号, 后面都是可用的旧编号.
#let (registry, issued) = {
  let saved = (:)
  let used = (:)
  for (key, value) in json("/tags.json") {
    let codes = if type(value) == str { (value,) } else { value }
    assert(codes.len() > 0, message: "tags.json 缺少编号: " + key)
    for code in codes {
      assert(code.contains(regex("^[0A-NP-Z][0-9A-NP-Z]{3}$")) and code.slice(1) != "000",
        message: "tags.json 编号格式错误: " + key)
      assert(code not in used, message: "tags.json 编号重复: " + code)
      used.insert(code, key)
    }
    saved.insert(key, codes)
  }
  (saved, used)
}

// 没有标签时, 优先用标题辨认, 否则用正文. 相同内容按出现次序区分.
#let anonymous-key(item) = {
  let (title, body) = item.body.value
  let source = if title == none or title == [] { body } else { title }
  let data = bytes(repr((item.supplement, source)))
  let fingerprint = array(data).fold(0, (n, b) => calc.rem(n * 257 + b, 9007199254740881))
  "@" + str(fingerprint, base: 36)
}

#let catalog() = {
  let active = (:)
  let by-tag = (:)
  let previous = (:)
  let statement-tags = ()
  let counts = (:)
  let last = (:)
  // 一次查询保留正文顺序, 包括环境内部的公式. 无标签公式不占号.
  for item in query(statements.or(displays)) {
    if item.func() == math.equation and not item.has("label") { continue }
    let key = if item.has("label") {
      str(item.label)
    } else {
      let base = anonymous-key(item)
      let n = counts.at(base, default: 0) + 1
      counts.insert(base, n)
      base + "-" + str(n)
    }
    let prefix = if item.func() == math.equation { "E" } else { item.body.value.prefix }
    let saved = registry.at(key, default: ())
    // 改回原类型时沿用旧号. 已删除条目和历史别名占用的完整编号不能再分配.
    let tag = saved.find(code => code.starts-with(prefix))
    if tag == none {
      let n = last.at(prefix, default: 0) + 1
      while (prefix + serial(n)) in issued { n += 1 }
      last.insert(prefix, n)
      tag = prefix + serial(n)
    }
    let aliases = saved.filter(code => code != tag)
    active.insert(key, tag)
    previous.insert(tag, aliases)
    for code in (tag,) + aliases { by-tag.insert(code, item) }
    if item.func() == figure { statement-tags.push(tag) }
  }
  (active: active, by-tag: by-tag, previous: previous, statement-tags: statement-tags)
}

#let reference-style(book, body) = {
  // 兼容已分享的文章地址中的旧 #tag-XXXX 锚点.
  let old-anchors(tag) = {
    for code in book.previous.at(tag, default: ()) {
      html.div(class: "tag-alias", id: "tag-" + code)[]
    }
  }
  let tag-of(el) = {
    if el.has("label") {
      assert(query(el.label).len() <= 1, message: "环境标签重复 (含占行公式): " + repr(el.label))
      book.active.at(str(el.label), default: "0000")
    } else {
      // 只有匿名环境需要按位置查找. 此计数器不包含公式.
      let index = counter(statements).at(el.location()).first() - 1
      book.statement-tags.at(index, default: "0000")
    }
  }
  show statements: it => context {
    let (title, body, compact) = it.body.value
    let tag = tag-of(it)
    let heading = if compact and title != none and title != [] { [(#title)] } else { title }
    if target() == "html" {
      let head = if compact { html.span } else { html.div }
      let class = if compact { "statement compact" } else { "statement" }
      let mark = [#it.supplement #html.span(tag)]
      html.section(class: class, id: "tag-" + tag)[
        #old-anchors(tag)
        #head(class: "statement-head")[
          #html.a(href: "../tag/" + tag + ".html", title: "永久链接",
            if compact { [\[#mark\]] } else { mark })
          #heading
        ]
        #body
      ]
    } else if compact {
      block(width: 100%)[
        #set align(left)
        #strong[\[#it.supplement #tag\]] #heading #body
      ]
    } else {
      block(width: 100%, inset: (left: 0.9em), stroke: (left: 0.7pt + rgb("#82c2c6")))[
        #strong[#it.supplement #tag] #if title != none { title }

        #body
      ]
    }
  }
  show displays: it => context {
    if not it.has("label") { return it }
    let tag = tag-of(it)
    if target() == "html" {
      html.div(class: "equation", id: "tag-" + tag)[
        #old-anchors(tag)
        #it
        #html.div(class: "equation-tag")[
          #html.a(href: "../tag/" + tag + ".html", title: "永久链接")[(#tag)]
        ]
      ]
    } else {
      math.equation(block: true, numbering: _ => [(#tag)], it.body)
    }
  }
  show ref: it => context {
    let key = str(it.target)
    let el = if it.element != none { it.element } else { book.by-tag.at(key, default: none) }
    if el != none and el.func() == math.equation and el.block and el.has("label") {
      let prefix = if it.supplement == auto { [式] } else { it.supplement }
      link(el.location(), [#prefix (#tag-of(el))])
    } else if el != none and el.func() == figure and el.kind == "blog-statement" {
      let prefix = if it.supplement == auto { el.supplement } else { it.supplement }
      link(el.location(), [#prefix #tag-of(el)])
    } else if el == none and target() == "paged" and key in registry {
      // 单篇预览不加载其他文章, 跨篇引用沿用已登记的编号.
      let prefix = if it.supplement == auto { [Tag] } else { it.supplement }
      [#prefix #registry.at(key).first()]
    } else if el == none and target() == "html" and key in issued {
      // 按编号引用的旧条目仍能访问移除说明. 未知标签保留 Typst 的报错.
      html.a(href: "../tag/" + key + ".html")[Tag #key (已移除)]
    } else { it }
  }
  body
}
