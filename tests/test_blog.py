"""在独立目录中测试整个构建过程, 不改动笔记和正式编号."""

import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[1]


class BlogTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        for name in ("blog", "site.typ"):
            shutil.copy(ROOT / name, self.root)
        for name in ("config", "assets"):
            shutil.copytree(ROOT / name, self.root / name)
        (self.root / "posts").mkdir()
        (self.root / "tags.json").write_text("{}")

    def post(self, name, body, day=1, show_source=False):
        options = ", show-source: true" if show_source else ""
        source = (
            f'#let post = (title: "{name}", date: "2026-01-{day:02}", summary: ""{options})\n'
            '#import "/config/math.typ": *\n#show: math-style\n\n' + body
        )
        (self.root / "posts" / f"{name}.typ").write_text(source, encoding="utf-8")

    def read(self, name):
        return (self.root / name).read_text(encoding="utf-8")

    def build(self, error=None):
        result = subprocess.run(["./blog", "build"], cwd=self.root, capture_output=True,
                                encoding="utf-8", timeout=30)
        if error:
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(error, result.stderr)
        else:
            self.assertEqual(result.returncode, 0, result.stderr)
        return json.loads(self.read("tags.json"))

    def test_source_is_opt_in(self):
        self.post("demo", "// demo-comment\n#lemma[正文] <demo:lemma>", show_source=True)
        self.post("regular", "// private-comment\n普通文章")
        self.assertEqual(self.build(), {"demo:lemma": "L001"})
        demo = self.read("dist/posts/demo.html")
        regular = self.read("dist/posts/regular.html")
        self.assertIn('<details class="post-source">', demo)
        self.assertIn("demo-comment", demo)
        self.assertNotIn("post-source", regular)
        self.assertNotIn("private-comment", regular + demo + self.read("dist/index.html"))

    def test_circled_operators(self):
        self.post("operators", """正文 ⊗ 和 ⊕. $A times.o B$

$ A times.o_R B plus.o C $
$ X tens Y $
$ plus.o.big_i X_i times.o.big_j Y_j $""")
        self.build()
        page = self.read("dist/posts/operators.html")
        self.assertIn("正文 ⊗ 和 ⊕.", page)
        self.assertEqual(page.count('<mstyle displaystyle="false">'), 3)
        self.assertIn('<msub><mstyle displaystyle="false">', page)
        self.assertRegex(page, r'<mspace [^>]+/><mstyle displaystyle="false"><mo[^>]*>⊕</mo></mstyle><mspace ')
        self.assertIn("⨁", page)
        self.assertIn("⨂", page)

    def test_math_underline(self):
        self.post("underline", """$ A^or simeq underline(Ext)^1 (A, GG_m) $

行内 $underline(Hom)_C$ 和 $Ext^1$.""")
        self.build()
        page = self.read("dist/posts/underline.html")
        self.assertEqual(page.count('<munder accentunder="true">'), 2)
        self.assertRegex(page, r'<msup><mrow><munder accentunder="true"><mrow><mtext>Ext</mtext></mrow>'
                               r'<mo [^>]*stretchy="true"[^>]*>_</mo></munder></mrow><mn>1</mn></msup>')
        self.assertIn('<msub><mrow><munder accentunder="true"><mrow><mtext>Hom</mtext>', page)
        self.assertIn('<msup><mtext>Ext</mtext><mn>1</mn></msup>', page)

    def test_tables(self):
        self.post("tables", """#table(columns: 2, [a], [b])

#figure(
  table(columns: 2, table.header([次数], [近似值]), [1], [$3/2$]),
  caption: [迭代],
) <tab:step>

#remark[见 @tab:step. #table(columns: 2, [1], [2])]
""")
        self.build()
        page = self.read("dist/posts/tables.html")
        self.assertEqual(page.count('<div class="table-scroll"><table>'), 3)
        self.assertIn("<thead><tr><th>次数</th><th>近似值</th></tr></thead>", page)
        self.assertIn("</table></div><figcaption>", page)
        self.assertIn("迭代</figcaption>", page)

    def test_quiver_diagrams(self):
        shutil.copy(ROOT / "draw.typ", self.root)
        # 同一篇文章里使用 Fletcher 的直角标记、三角形重心和独立的 CeTZ 画布.
        self.post("figures", """#import "/config/diagrams.typ": *
#remark[
  #align(center, diagram(spacing: 24pt, {
    node((0, 0), [$X$])
    node((1, 0), [$Y$])
    node((0, 1), [$Z$])
    node((1, 1), [$W$])
    edge((0, 0), (1, 0), [$f$], label-side: bottom, "->")
    edge((0, 0), (1, 1), marks: ((inherit: "corner", pos: 0, rev: false,
      size: 8, stroke: (cap: "round", join: "round")),), extrude: ())
  }))
]

#diagram(spacing: 32pt, {
  node((0.5, -0.866025), [$A$], name: <a>)
  node((1, 0), [$B$], name: <b>)
  node((0, 0), [$C$], name: <c>)
  node(((<a>, 50%, <b>), 100% / 3, <c>), [$"//"$], inset: 0pt)
  edge(<a>, <b>, [$g$], label-side: top + right, label-pos: 40%, "->")
})

#diagram(node((0, 0), [$X$]), pullback())

#canvas({ cetz.draw.circle((0, 0), radius: 1) })""")
        self.build()
        page = self.read("dist/posts/figures.html")
        self.assertEqual(page.count('class="drawing"'), 4)
        self.assertEqual(page.count("<svg "), 4)
        self.assertIn('stroke-linejoin="round"', page)
        subprocess.run(["typst", "compile", "--root", ".", "posts/figures.typ", "figures.pdf"],
                       cwd=self.root, check=True, timeout=30)

    def test_proof_is_unnumbered(self):
        self.post("proofs", """#theorem[结论] <first>

#proof[
  由 @first 得
  $ x = 1 $ <eq:step>

  代入 @eq:step 即可.
]

#proof(title: [另证])[直接计算.]

#theorem[下一条] <second>""")
        self.assertEqual(self.build(), {"first": "T001", "eq:step": "E001", "second": "T002"})
        page = self.read("dist/posts/proofs.html")
        self.assertEqual(page.count('class="proof"'), 2)
        self.assertEqual(page.count('class="qed"'), 2)
        self.assertIn('class="proof-head">证明.</strong>', page)
        self.assertIn('class="proof-head">另证.</strong> 直接计算.', page)
        self.assertIn('href="#tag-T001">定理 T001</a>', page)
        self.assertIn('href="#tag-E001">式 (E001)</a>', page)

    def test_statements(self):
        names = ("definition theorem proposition lemma corollary claim question "
                 "answer remark objective construction example").split()
        self.post("a", "\n\n".join(f"#{k}(title: [$x$])[正文] <x:{k}>" for k in names)
                  + "\n\n#definition(title:[])[]\n\n#for i in range(34) { lemma[#i] }", day=2)
        self.post("b", " ".join("@x:" + k for k in names) + " @D002 @L010")
        tags = self.build()
        self.assertEqual(len(tags), len(names) + 35)
        self.assertTrue(all("O" not in tag for tag in tags.values()))
        expected = "D001 T001 P001 L001 C001 S001 Q001 A001 R001 G001 B001 X001".split()
        self.assertEqual([tags["x:" + name] for name in names], expected)
        page = self.read("dist/posts/a.html")
        self.assertEqual(page.count('class="statement compact"'), 3)
        self.assertIn('<span class="statement-head"><a href="../tag/B001.html" '
                      'title="永久链接">[构造 <span>B001</span>]</a> (<math>', page)
        for code in expected + ["D002", "L010"]:
            self.assertIn(f'id="tag-{code}"', self.read("dist/posts/a.html"))
            self.assertIn(f'href="a.html#tag-{code}"', self.read("dist/posts/b.html"))

    def test_standalone_post_with_cross_reference(self):
        self.post("first", "#theorem[结论] <adjunction>")
        self.post("second", "由 @adjunction[伴随定理] 得 $iHom_A (M,N)$.")
        self.build()
        page = self.read("dist/posts/second.html")
        self.assertIn('href="first.html#tag-T001">伴随定理 T001</a>', page)
        self.assertIn('<munder accentunder="true"><mrow><mtext>Hom</mtext>', page)
        subprocess.run(["typst", "compile", "--root", ".", "posts/second.typ", "second.pdf"],
                       cwd=self.root, check=True, timeout=30)

    def test_equations_have_their_own_sequence(self):
        self.post("source", """#theorem[
  $ a^2 + b^2 = c^2 $ <pyth>
] <triangle>

普通公式 $x$. 另有
$ x + y = 0 $

#remark[匿名环境]

$ a/b = frac(a, b) $ <eq:ratio>

见 @pyth 和 @triangle.""", day=2)
        self.post("links", "#answer[由 @triangle 和 @pyth 知 @eq:ratio. 另见 @E001.] <answer>", day=1)
        tags = self.build()
        self.assertEqual(len(tags), 5)
        self.assertEqual([tags[k] for k in ("triangle", "pyth", "eq:ratio", "answer")],
                         ["T001", "E001", "E002", "A001"])
        source = self.read("dist/posts/source.html")
        self.assertEqual(source.count('class="equation"'), 2)
        self.assertIn('class="statement compact" id="tag-R001"', source)
        self.assertIn('[注 <span>R001</span>]</a></span> 匿名环境', source)
        self.assertIn('href="#tag-E001">式 (E001)</a>', source)
        self.assertIn('href="../tag/E001.html"', source)
        links = self.read("dist/posts/links.html")
        self.assertEqual(links.count('href="source.html#tag-E001">式 (E001)</a>'), 2)
        self.assertIn('href="source.html#tag-T001">定理 T001</a>', links)
        self.assertIn('data-tags="T001 E001 R001 E002"', self.read("dist/index.html"))

        self.post("source", "#theorem[正文] <triangle>", day=1)
        self.post("other", "$ a/b = c $ <eq:ratio>\n\n$ c^2 = a^2 + b^2 $ <pyth>", day=3)
        self.assertEqual(self.build(), tags)
        self.assertIn("other.html#tag-E001", self.read("dist/tag/E001.html"))
        self.assertIn('href="other.html#tag-E001"', self.read("dist/posts/links.html"))

        self.post("dup", "$ x = 1 $ <triangle>")
        self.assertEqual(self.build(error="标签重复"), tags)

    def test_migrate_and_change_type(self):
        old = {"result": "0001", "eq": "0002", "removed": "0003"}
        (self.root / "tags.json").write_text(json.dumps(old))
        self.post("a", "#theorem[正文] <result>\n\n$ x = 2 $ <eq>")
        self.post("ref", "@0001 @T001 @result @0002 @E001 @eq @0003")
        tags = self.build()
        self.assertEqual(tags["result"], ["T001", "0001"])
        self.assertEqual(tags["eq"], ["E001", "0002"])
        self.assertEqual(self.build(), tags)
        page = self.read("dist/posts/a.html")
        links = self.read("dist/posts/ref.html")
        for old, new in (("0001", "T001"), ("0002", "E001")):
            self.assertIn(f'id="tag-{old}"', page)
            self.assertIn(f'a.html#tag-{new}', self.read(f"dist/tag/{old}.html"))
            self.assertEqual(links.count(f'href="a.html#tag-{new}"'), 3)
        self.assertIn("T001 0001 E001 0002", self.read("dist/index.html"))
        self.assertIn("已移除", self.read("dist/tag/0003.html"))

        self.post("a", "#lemma[新的表述] <result>\n\n$ y = 3 $ <eq>")
        changed = self.build()
        self.assertEqual(changed["result"], ["L001", "T001", "0001"])
        self.assertEqual(self.read("dist/posts/ref.html").count('href="a.html#tag-L001"'), 3)
        self.assertIn("a.html#tag-L001", self.read("dist/tag/T001.html"))

    def test_examples_across_posts(self):
        self.post("a", "#example[第一个例子] <sample>", day=2)
        self.post("b", "#example(title: [另一个例子])[见 @sample 和 @X001.] <other>")
        self.assertEqual(self.build(), {"sample": "X001", "other": "X002"})
        self.assertIn('[例 <span>X001</span>]</a></span> 第一个例子', self.read("dist/posts/a.html"))
        page = self.read("dist/posts/b.html")
        self.assertIn('[例 <span>X002</span>]</a> (另一个例子)', page)
        self.assertEqual(page.count('href="a.html#tag-X001">例 X001</a>'), 2)

    def test_custom_prefix(self):
        self.post("a", """#let note = statement.with([笔记])
#let fact = statement.with([事实], prefix: "F")
#note[正文] <note>
#fact[正文] <fact>""")
        self.assertEqual(self.build(), {"note": "X001", "fact": "F001"})

    def test_prefix_counters_across_posts_and_reserved_aliases(self):
        # 两种前缀共用 001. 原来发布过的 D003 仍指向第一条定义.
        saved = {"a": ["D001", "D003", "0003"], "old": "R001"}
        (self.root / "tags.json").write_text(json.dumps(saved))
        self.post("first", "#definition[甲] <a>\n\n#theorem[结论] <t>\n\n#definition[乙] <b>", day=2)
        self.post("second", "#remark[@D003] <r>\n\n#definition[丙] <c>\n\n#theorem[结论] <u>")
        tags = self.build()
        self.assertEqual(tags, {**saved, "t": "T001", "b": "D002", "r": "R002",
                                "c": "D004", "u": "T002"})
        self.assertIn('href="first.html#tag-D001"', self.read("dist/posts/second.html"))
        self.assertIn("first.html#tag-D001", self.read("dist/tag/D003.html"))
        self.assertIn("已移除", self.read("dist/tag/R001.html"))

    def test_change_to_existing_type_and_back(self):
        self.post("a", "#lemma[甲] <a>\n\n#theorem[乙] <b>")
        self.assertEqual(self.build(), {"a": "L001", "b": "T001"})
        self.post("a", "#lemma[甲] <a>\n\n#lemma[乙] <b>\n\n@T001")
        self.assertEqual(self.build()["b"], ["L002", "T001"])
        self.post("a", "#theorem[乙] <b>\n\n#lemma[丙] <c>\n\n@L002")
        self.assertEqual(self.build(), {"a": "L001", "b": ["T001", "L002"], "c": "L003"})
        self.assertIn('href="#tag-T001"', self.read("dist/posts/a.html"))

    def test_move_delete_and_failed_build(self):
        self.post("old", "#lemma[旧正文] <lem:one>\n\n#claim[另一个] <claim:two>")
        self.post("ref", "@lem:one")
        original = self.build()
        code = original["lem:one"]
        (self.root / "posts/old.typ").unlink()
        self.post("ref", "@lem:one @S001")
        self.post("new", "#remark[新条目] <rem:three>\n\n#lemma[修改] <lem:one>", day=3)
        current = self.build()
        self.assertEqual(current, {**original, "rem:three": "R001"})
        self.assertIn(f"new.html#tag-{code}", self.read(f"dist/tag/{code}.html"))
        self.assertIn("已移除", self.read("dist/tag/S001.html"))
        self.assertIn('href="../tag/S001.html"', self.read("dist/posts/ref.html"))
        self.assertFalse((self.root / "dist/posts/old.html").exists())
        self.post("dup", "#theorem[冲突] <lem:one>\n\n#claim[草稿]")
        self.assertEqual(self.build(error="环境标签重复"), current)
        self.assertFalse((self.root / "dist/posts/dup.html").exists())


if __name__ == "__main__":
    unittest.main()
