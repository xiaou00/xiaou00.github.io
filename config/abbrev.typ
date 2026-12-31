#let colim = $limits(op("colim"))$
#let sol = $square$
#let dsol = $bold("L")square$
#let Tot = math.op("Tot")
#let Spec = $op("Spec")$
#let AnSpec = $op("AnSpec")$
#let Spm = $op("Spm")$
#let Spa = $op("Spa")$
#let Spf = $op("Spf")$
#let Specm = $op("Specm")$
#let Frac = $op("Frac")$
#let Coeq = $op("coeq")$
#let res = $op("res")$
#let char = $"char"$
#let Eq = $op("Eq")$
#let Jac = $"Jac"$
#let Deck = "Deck"
#let tr = "tr"
#let rk = "rk"
#let ord = "ord"
#let vol = "vol"
#let pfin = $pi"fin"$
#let sep = "sep"
#let pro = "pro"
#let Hoch = "HH"
#let Ho = "H"
#let Th = "Th"
#let Res = "Res"
#let Gal = "Gal"
#let rad = "rad"
#let Ann = "Ann"
#let Lift = "Lift"
#let Shape = "Shape"
#let Amp = "Amp"
#let dR = "dR"
#let FH = $"F"_"H"$
#let FHKR = $"F"_"HKR"$
#let gr = "gr"
#let Frob = "Frob"
#let act = $arrow.half.cw$
#let cn = "cn"
#let coev = "coev"
#let wedge = $or$
#let smash = $and$
#let cop = $union.sq$
#let cup = $union$
#let cap = $inter$
#let tens = $times.o$
#let dtens = $times.o^bold("L")$
#let RHom = $bold("R")"Hom"$
#let dtimes = $times^bold("R")$
#let semidirect = $\u{22ca}$
#let pairarrow = $\u{21c9}$
#let rarr = $stretch(->)$
#let larr = $stretch(<-)$
#let smile = $op(smile)$
// Typst 的 rotate 在网页导出时会被忽略.
#let vertical-relation(body) = context {
  if target() == "html" {
    html.elem("mrow", attrs: (style: "display: inline-block; transform: rotate(90deg)"), body)
  } else {
    rotate(90deg, body)
  }
}
#let veq = vertical-relation($=$)
#let vdeq = vertical-relation($=:$)


#let GL = $"GL"$
#let SL = $"SL"$

#let et = "ét"
#let fet = "fét"
#let proet = "proét"
#let DK = "DK"
#let Ner = $"N"_bullet$
#let fib = $"fib"$
#let cofib = $"cofib"$
#let coker = $"coker"$
#let dg = $"dg"$
#let trunl(args) = $tau_(<= args)$
#let trunr(args) = $tau_(>= args)$

#let Hom = "Hom"
// MathML 导出会忽略数学下划线, 网页中的内部 Hom 用 CSS 标出.
#let iHom = context if target() == "html" {
  html.elem("mrow", attrs: (style: "text-decoration: underline"), Hom)
} else {
  math.underline(Hom)
}
#let Nat = "Nat"
#let Mater = "Mat"
#let SqExt = $"SqExt"$
#let Map = "Map"
#let Cov = "Cov"
#let Mul = "Mul"
#let Der = "Der"
#let Aut = "Aut"
#let Lan = "Lan"
#let Ran = "Ran"
#let Pic = "Pic"
#let Ext = "Ext"
#let Tor = "Tor"
#let Bar = "Bar"
#let Nm = "Nm"
#let Tr = "Tr"
#let Sym = "Sym"
#let LSym = "LSym"
#let LGamma = $"L"Gamma$
#let LLambda = $"L"Lambda$
#let Gr = "Gr"
#let Wh = "Wh"
#let Hilb = "Hilb"
#let Quot = "Quot"
#let Assem = "Assem"
#let opp = "op"
#let co = "co"
#let coop = "coop"
#let pr = "pr"
#let ev = "ev"
#let Spf = "Spf"
#let CH = "CH"
#let SqZ = $"SqZ"$
#let yo = context if target() == "html" {
  html.elem("mrow", attrs: (style: "font-style: normal; font-size: 0.9em"), [よ])
} else {
  text(size: 0.9em, style: "normal")[よ]
}

#let gl = $frak("gl")$
#let sl = $frak("sl")$

#let Fun = $sans("Fun")$
#let BiFun = $sans("BiFun")$
#let Exc = $sans("Exc")$
#let Act = $sans("Act")$
#let Env = $sans("Env")$
#let Set = $sans("Set")$
#let Open = $sans("Open")$
#let PShv = $sans("PShv")$
#let Sh = $sans("Sh")$
#let LRep = $sans("LRep")$
#let Ab = $sans("Ab")$
#let Ring = $sans("Ring")$
#let CRing = $sans("CRing")$
#let Mod = $sans("Mod")$
#let End = $"End"$
#let QCoh = $sans("QCoh")$
#let Coh = $sans("Coh")$
#let Grp = $sans("Grp")$
#let Sch = $sans("Sch")$
#let Top = $sans("Top")$
#let LRS = $sans("LRS")$
#let Aff = $sans("Aff")$
#let Cat = $sans("Cat")$
#let CAT = $sans("CAT")$
#let Grpd = $sans("Grpd")$
#let Ani = $sans("Ani")$
#let Stk = math.sans("Stk")
#let St = $sans("St")$
#let PSt = $sans("PSt")$
#let sSet = $sans("sSet")$
#let CG = $sans("CG")$
#let QCat = $sans("QCat")$
#let Sp = $sans("Sp")$
#let Ch = $sans("Ch")$
#let dgCat = $sans("dgCat")$
#let Kcat = $sans("K")$
#let KK = $bb(K)$
#let Dcat = $sans("D")$
#let Fin = $sans("Fin")$
#let Op = $sans("Op")$
#let POp = $sans("POp")$
#let Comm = $sans("Comm")$
#let Assoc = $sans("Assoc")$
#let Alg = $sans("Alg")$
#let CAlg = $sans("CAlg")$
#let Mon = $sans("Mon")$
#let CMon = $sans("CMon")$
#let AlgSp = $sans("AlgSp")$
#let DMSt = $sans("DMSt")$
#let ArtSt = $sans("ArtSt")$
#let LieAlg = $sans("LieAlg")$
#let Vect = $sans("Vect")$
#let Rep = $sans("Rep")$
#let Lie = $sans("Lie")$
#let Perf = $sans("Perf")$
#let LMod = $sans("LMod")$
#let dga = $sans("dgAlg")$
#let Ind = $sans("Ind")$
#let Pro = $sans("Pro")$
#let sInd = $sans("sInd")$
#let cdga = $sans("cdgAlg")$
#let scdga = $sans("scdgAlg")$
#let aRing = $sans("aRing")$
#let AniAlg = $sans("AniAlg")$
#let aCAlg = $sans("aCAlg")$
#let aMod = $sans("aMod")$
#let AugAlg = $sans("AugAlg")$
#let Poly = $sans("Poly")$
#let Rex = math.sans("Rex")
#let Pr = $sans("Pr")$
#let PrR = $sans("Pr")^"R"$
#let PrL = $sans("Pr")^"L"$
#let Cell = $sans("Cell")$
#let Idem = $sans("Idem")$
#let dCAlg = $sans("dCAlg")$
#let dRing = $sans("dRing")$
#let dMod = $sans("dMod")$
#let dSch = $sans("dSch")$
#let Mnd = $sans("Mnd")$
#let Mfd = $sans("Mfd")$
#let DF = $sans("DF")$
#let Euc = $sans("Euc")$
#let Desc = $sans("Desc")$
#let Topos = $sans("Topos")$
#let Gerb = $sans("Gerb")$
#let EM = $sans("EM")$
#let dAff = $sans("dAff")$
#let dPSt = $sans("dPSt")$
#let dSt = $sans("dSt")$
#let Word = $sans("Word")$
#let Mat = $sans("Mat")$
#let Et = $sans("Et")$
#let dEt = $sans("dEt")$
#let FEt = $sans("FEt")$
#let dFEt = $sans("dFEt")$
#let CooRing = $bold(sans("C"^oo"Ring"))$
#let CooAlg = $bold(sans("C"^oo"Alg"))$
#let ProFin = $sans("ProFin")$
#let ProAni = $sans("ProAni")$
#let FGrp = $sans("FGrp")$
#let PFGrp = $sans("PFGrp")$
#let PFAni = $sans("PFAni")$
#let PFAb = $sans("PFAb")$
#let FCov = $sans("FCov")$
#let Cov = $sans("Cov")$
#let LocSys = $sans("LocSys")$
#let Span = $sans("Span")$
#let FF3 = $sans("3FF")$
#let FF6 = $sans("6FF")$
#let Ell = $sans("Ell")$
#let Lat = $sans("Lat")$
#let CW = $sans("CW")$
#let psh = $sans("P")$
#let Mot = $sans("Mot")$
#let SpM = $sans("SpM")$
#let Hcat = $sans("H")$
#let SH = $sans("SH")$
#let Var = $sans("Var")$
#let Cor = $sans("Cor")$
#let DM = $sans("DM")$
#let Ban = $sans("Ban")$
#let Afd = $sans("Afd")$
#let Prof = $sans("Prof")$
#let Cond = $sans("Cond")$
#let CHaus = $sans("CHaus")$
#let ED = $sans("ED")$
#let Sol = $sans("Sol")$
#let Bool = $sans("Bool")$
#let An = $sans("An")$
#let AnRing = $sans("AnRing")$

#let StRing = $sans("StRing")$
#let Gest = $sans("Gest")$
#let Seg = $sans("Seg")$
#let CSS = $sans("CSS")$
#let Adj = $sans("Adj")$ 

#let seg = math.op("seg")

#let Inj = $sans("Inj")$
#let Proj = $sans("Proj")$

#let ideal = $op(lt.closed)$
#let ad = $"ad"$
#let simeq = $tilde.eq$
#let brac = (
  l:$bracket.l.stroked$,
  r:$bracket.r.stroked$
)
#let chev(cont) = $chevron.l cont chevron.r$

#let simp(str) = $sans("s")str$
#let cat(name) = $bold(sans(name))$

#let rightarrow = $stretch(->, size: #15pt)$
#let movebase(size, x) = text(baseline: size)[#x]
#let injlim = $display(limits(lim_(movebase(#(-1.9pt),rightarrow))))$
#let varinjlim(subscript) = $injlim_movebase(#(-2.8pt), subscript)$

#let leftarrow = $stretch(<-, size: #15pt)$
#let projlim = $display(limits(lim_(movebase(#(-1.9pt),leftarrow))))$
#let varprojlim(subscript) = $projlim_movebase(#(-2.8pt), subscript)$

#let quot(content) = $op(#h(0pt)''content#h(0pt)'')$
