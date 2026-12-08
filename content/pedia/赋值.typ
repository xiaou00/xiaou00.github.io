#import "../template.typ": *
#import "../abbrev.typ": *
#import "../refs.typ": *
#let ZZ = math.bb("Z")
#let QQ = math.bb("Q")
#let RR = math.bb("R")
#let CC = math.bb("C")
#let NN = math.bb("N")
#let FF = math.bb("F")
#let Fld = math.sans("Fld")
#show: note

= 定义

#definition(title: [赋值])[
设 $K$ 是一个域, $Gamma$ 为全序 Abel 群, 域 $K$ 上的*赋值* (valuation) 是一个映射
$ v : K --> Gamma cup {+oo} $
满足:

+ (VA1) 非退化性, 即 $v(x) = +oo <==> x =0$;
+ (VA2) 乘性, 即 $v(x y) = v(x) + v(y)$;
+ (VA3) 超三角不等式, 即 $v(x+y) >= min{v(x),v(y)}$.
]
#remark[
习惯上, 我们称配备了赋值的域 $(K,v)$ 为一个*赋值域* (valued field).
]
#remark[
通常我们要求 $v : K^times -> Gamma$ 满, 此时称 $Gamma$ 为*赋值群* (value group). 若非满, 则可将 $Gamma$ 替换为 $v(K^times)$.
]
#remark[
若 $Gamma simeq ZZ$, 则称之为一个*离散赋值* (discrete valuation).
]
#proposition(title: [赋值的基本运算性质])[
由定义立即可以得到:

+ $v(1) = 0$;
+ $v(-1) = 0$;
+ $v(-x) = v(x)$;
+ $v(x^(-1)) = -v(x)$;
+ $v(x/y) = v(x) - v(y)$;
+ $v(x^n) = n v(x)$.
]
#proposition[
若 $v(x) != v(y)$, 则 $v(x + y) = min{v(x), v(y)}$.
]
#proof[
不妨设 $v(x) < v(y)$, 由定义有 $v(x+y) >= v(x)$, 另一方面有
$ v(x) = v((x+y)-y) >= min{v(x+y),v(y)} $
因为 $v(y) > v(x)$, 从而必然有 $v(x+y) <= v(x)$, 证毕.
]
= 赋值环


#definition(title: [赋值环])[
给定赋值域 $(K,v)$, 定义
$ cal(O)_v = {x in K : v(x) >= 0} $
构成一个环, 称之为该赋值域的*赋值环*  (valuation ring). 同时定义
$ frak(m)_v = {x in K : v(x) > 0}, quad k_v = cal(O)_v / frak(m)_v $
容易验证这是 $cal(O)_v$ 唯一的极大理想, 称 $k_v$ 为赋值域的*剩余域* (residue field).
]
#proposition[
赋值环 $cal(O)_v$ 中, $a divides b$ 当且仅当 $v(a) <= v(b)$.
]
事实上, 不需要预先指定有序的 Abel 群, 纯粹从交换代数的角度也可以定义赋值:

#proposition(title: [赋值环的等价定义])[
设 $R subset K$ 是域 $K$ 的子环, 则下列条件等价:

+ $R$ 是某个赋值的赋值环;
+ 对任意 $x in K^times$, 有 $x in R$ 或 $x^(-1) in R$.
] <prop-def-valuation-ring>

#proof[
设 $R$ 满足第二个条件, 定义 $Gamma_R = K^times/R^times$, 将商群写成加法记号后, 赋予全序
$ [x] <= [y] <==> y/x in R $
由赋值环的定义, 这确实是与群运算相容的全序. 于是商映射 $v_R : K^times -> K^times / R^times$ 就是一个赋值.
]
#remark[
这个构造确定了短正合列
$ 1 --> R^times --> K^times -->^(v_R) Gamma_R --> 0 $
]

#definition(title: [赋值的等价性])[
设一个域 $K$ 上的两个赋值
$ v_1 : K^times -> Gamma_1, quad v_2 : K^times -> Gamma_2 $
均为满射, 若存在保序的群同构 $phi : Gamma_1 ->^~ Gamma_2$, 使得 $v_2 =  phi compose v_1$, 则称 $v_1$ 和 $v_2$ 是*等价的赋值*. 记作 $v_1 tilde v_2$.
]
#proposition[
两个赋值等价当且仅当其对应的赋值环相同, 即
$ v_1 tilde v_2 <==> cal(O)_(v_1) = cal(O)_(v_2) $
]
也就是说, 对于固定的域 $K$, 存在典范的一一对应
$ frac({"域" K "上的赋值"},"赋值的等价") <--> {"域" K "的赋值子环"} $
