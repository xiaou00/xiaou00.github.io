#let name = "xiaou0 的数学 blog"
#let intro = "As if summoned from the void"
#import "config/math.typ" as notation
#import "config/environments.typ" as env
#let current-post = state("blog-path", "")
#let href(path) = path.replace("%", "%25").replace("#", "%23").replace("?", "%3F").replace(" ", "%20")

#for file in ("style.css", "search.js", "simplex.svg") {
  asset(file, read("assets/" + file, encoding: none))
}

#let editing = "edit" in sys.inputs
#if editing { asset("preview.js", read("assets/preview.js")) }

// 标题和简介只在美元符号之间使用数学模式, 其余文字原样保留.
#let inline(s) = {
  let parts = s.replace("$$", "$").split("$")
  assert(calc.odd(parts.len()), message: "公式的美元符号没有配对: " + s)
  for (i, part) in parts.enumerate() {
    if calc.odd(i) {
      eval(part.trim(), mode: "math", scope: dictionary(notation))
    } else { part }
  }
}

#let posts = json(sys.inputs.manifest).map(file => {
  import file as article
  let (title, date, summary) = article.post
  let (y, m, d) = date.split("-").map(int)
  let day = datetime(year: y, month: m, day: d)
  (
    title: inline(title),
    plain: title.replace("$", ""),
    source: if article.post.at("show-source", default: false) { read(file) },
    summary: summary,
    date: day,
    url: file.slice(0, -4) + ".html",
    body: include article,
  )
}).sorted(key: p => p.date).rev()

#let page(path, title, description, body) = {
  let home = path == "index.html"
  let base = if home { "" } else { "../" }
  document(path, title: title, {
    set text(lang: "zh")
    show: notation.math-style
    // Firefox 会放大占行公式中的 ⊕ 和 ⊗. 保持行内字形和二元运算符间距.
    show math.equation.where(block: true): eq => context {
      if target() != "html" { return eq }
      show regex("[⊕⊗]"): op => math.class("binary", html.elem("mstyle", attrs: (displaystyle: "false"), op))
      eq
    }
    // 保留原生表格的列宽和表头, 宽表只在容器内滚动.
    show table: it => html.div(class: "table-scroll", it)
    html.html(lang: "zh-CN")[
      #html.head[
        #html.meta(charset: "utf-8")
        #html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
        #html.title(title)
        #html.meta(name: "description", content: description)
        #html.link(rel: "icon", href: base + "simplex.svg")
        #html.link(rel: "stylesheet", href: base + "style.css")
        #if home { html.script(src: "search.js", defer: true) }
        #if editing { html.script(src: base + "preview.js", defer: true) }
      ]
      #html.body[#html.main(body)]
    ]
  })
}

#let stamp(day) = html.time(datetime: day, day.display("[year].[month].[day]"))

#let homepage(tags) = page("index.html", name, intro)[
  #html.header(class: "intro")[
    #html.div[
      #html.h1(name)
      #html.p(intro)
    ]
    #html.img(src: "simplex.svg", width: 132, height: 112, alt: "三维单纯形")
  ]
  #html.search(hidden: true)[
    #html.input(type: "search", aria-label: "搜索文章", placeholder: "搜索文章")
    #html.kbd(aria-hidden: true)[/]
  ]
  #html.ul(aria-label: "文章列表")[
    #for post in posts {
      html.elem("li", attrs: (
        data-search: post.plain + " " + post.summary,
        data-tags: tags.at(post.url, default: ("",)).join(" "),
      ))[
        #html.a(href: href(post.url))[
          #html.span(post.title)
          #stamp(post.date)
        ]
      ]
    }
  ]
  #html.p(role: "status", hidden: posts.len() > 0)[
    #if posts.len() == 0 [还没有文章.] else [没有找到相关文章.]
  ]
]

// 每个 Tag 都有固定地址. 文章改名后只需更新跳转目标.
#let permalink(tag, path, target: none) = {
  let url = if path != none { "../" + href(path) + "#tag-" + target }
  document("tag/" + tag + ".html", html.html(lang: "zh-CN")[
    #html.head[
      #html.meta(charset: "utf-8")
      #html.title("Tag " + tag + " - " + name)
      #html.link(rel: "stylesheet", href: "../style.css")
      #if url != none {
        html.meta(http-equiv: "refresh", content: "0; url=" + url)
      }
    ]
    #html.body[#html.main[
      #if url != none {
        html.a(href: url)[Tag #tag]
      } else [
        Tag #tag 对应的内容已移除. #html.a(href: "../index.html")[返回首页]
      ]
    ]]
  ])
}

#context {
  let book = env.catalog()
  let tags = (:)
  for tag in book.active.values() {
    let path = current-post.at(book.by-tag.at(tag).location())
    let codes = (tag,) + book.previous.at(tag)
    tags.insert(path, tags.at(path, default: ()) + codes)
    for code in codes { permalink(code, path, target: tag) }
  }
  for (key, codes) in env.registry {
    if key not in book.active {
      for code in codes { permalink(code, none) }
    }
  }
  asset("tags.json", json.encode(book.active))
  homepage(tags)

  for post in posts {
    page(post.url, post.plain + " - " + name, post.summary)[
      #current-post.update(post.url)
      #html.a(class: "back", href: "../index.html")[#name]
      #html.article[
        #html.header[
          #html.h1(post.title)
          #stamp(post.date)
          #html.p(inline(post.summary))
        ]
        #if post.source != none {
          html.details(class: "post-source")[
            #html.summary[查看本篇 Typst 源码]
            #raw(post.source, block: true, lang: "typ")
          ]
        }
        #show: env.reference-style.with(book)
        // Quiver 默认在 diagram 外加 align(center, ...). HTML 会忽略整个 align 元素.
        #show align: it => context {
          if target() == "html" and it.alignment == center {
            html.div(style: "text-align: center", it.body)
          } else { it }
        }
        #post.body
      ]
    ]
  }
}
