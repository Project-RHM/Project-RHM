# 以预算定义难度（Difficulty as a Budget）

*文法如何为题目定价，调用者如何选择难度，以及如何让一套题的平均难度落在指定值上。*
英文原版见 `DIFFICULTY_BUDGET.md`，以英文版为准。

## 0. 各文法的现状

| 文法 | 预算花在 | 默认 | 节 |
| --- | --- | --- | --- |
| `boolean.rhm` | 联结词，按种类和所否定的对象定价；命题是引擎自己求值的值类型 | 10 | 2–4 |
| `arithmetic.rhm` | 运算和数字的位数 | 12 | 6 |
| `calculus.rhm` | 函数所需的求导法则，积分另加 2 | 7 | 7 |
| `complex.rhm` | 运算；求模和 `i` 的幂是固定形式 | 4 | 8 |
| `set.rhm` | 运算和叶子是否为区间 | 7 | 9 |
| `boolean_equiv.rhm` | 定律加上子表达式 | 6 | 10 |
| `vector.rhm`、`sequence.rhm`、`library_*.rhm` | 固定形式，各按其价 | 2、2、3 | 10 |
| `factoring.rhm`、`polynomial_expand.rhm` | 乘积、幂和每个因式的种类 | 5 | QUESTION_TYPES.md |
| `vector_expr.rhm` | 向量的和与倍数，加上顶层的题型 | 4 | QUESTION_TYPES.md |
| `linear_equation.rhm` | 左边的和、括号倍数和分式 | 5 | QUESTION_TYPES.md |
| `logic_forms.rhm` | 所引入的定律或表达式 | 6 | QUESTION_TYPES.md |
| `matrix_expr.rhm`、`determinant.rhm` | 运算和矩阵的阶 | 4、3 | QUESTION_TYPES.md |
| `matrix_inverse.rhm`、`linear_system.rhm` | 固定形式，各按其价 | 2、5 | QUESTION_TYPES.md |
| `counting.rhm`、`number_theory.rhm`、`series.rhm`、`limits.rhm`、`eigen.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `derivative_applications.rhm`、`exponential_log.rhm`、`analytic_geometry.rhm`、`differential_equation.rhm`、`statistics.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `recurrence.rhm`、`trigonometry.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `probability.rhm`、`modular_arithmetic.rhm`、`graph_theory.rhm`、`binomial_theorem.rhm`、`numerical_methods.rhm`、`lines_planes.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `double_integral.rhm`、`implicit_differentiation.rhm`、`markov_chain.rhm`、`regression.rhm`、`complex_polar.rhm`、`relations.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `vector_calculus.rhm`、`improper_integral.rhm`、`linear_programming.rhm`、`graph_algorithms.rhm`、`orthogonality.rhm`、`counting_principles.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `random_variables.rhm`、`laplace_transform.rhm`、`automata.rhm`、`power_series.rhm`、`optimization.rhm`、`linear_transformations.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `fourier_series.rhm`、`integral_applications.rhm`、`parametric_polar.rhm`、`hypothesis_testing.rhm`、`group_theory.rhm`、`conic_sections.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `normal_distribution.rhm`、`graph_coloring.rhm`、`vector_spaces.rhm`、`integral_coordinates.rhm`、`integration_techniques.rhm`、`nonhomogeneous_ode.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `indeterminate_limits.rhm`、`financial_maths.rhm`、`diophantine.rhm`、`related_rates.rhm`、`matrix_powers.rhm`、`triangles.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `polynomial_roots.rhm`、`solid_geometry.rhm`、`sequence_limits.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `circles.rhm`、`surds.rhm`、`quadratic_forms.rhm`、`algorithm_analysis.rhm`、`coding_theory.rhm`、`game_theory.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `hyperbolic.rhm`、`information_theory.rhm`、`rings_fields.rhm`、`polygons.rhm`、`kinematics.rhm`、`cryptography.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `functions.rhm`、`forces.rhm`、`work_energy.rhm`、`machine_numbers.rhm`、`partitions.rhm`、`proportion.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `inverse_trig.rhm`、`discrete_distributions.rhm`、`transformations.rhm`、`binary_trees.rhm`、`network_flows.rhm`、`ode_systems.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `sorting.rhm`、`quadratic_residues.rhm`、`generating_functions.rhm`、`circuits.rhm`、`oscillations.rhm`、`dynamic_programming.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `stacks_queues.rhm`、`hashing.rhm`、`lenses.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `units.rhm`、`waves.rhm`、`gas_laws.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `heat.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `fluids.rhm`、`logarithmic_scales.rhm`、`radioactivity.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `refraction.rhm`、`electromagnetism.rhm`、`solutions.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `projectiles.rhm`、`electrostatics.rhm`、`stoichiometry.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `clock_calendar.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `moments.rhm`、`trig_identities.rhm`、`memory_systems.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `circular_motion.rhm`、`ip_networks.rhm`、`bearings.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `genetics.rhm`、`simple_machines.rhm`、`scheduling.rhm` | 固定形式，价格 1 到 3 | 2 | QUESTION_TYPES.md |
| `partial_fractions.rhm`、`taylor.rhm`、`inequality.rhm`、`partial_derivatives.rhm`、`row_reduction.rhm`、`base_conversion.rhm`、`definite_integral.rhm` | 价格 1 到 3 是固定形式，4 到 8 的题目由带价格的部件构造 | 2 | 12 |

> **套题进了语言。** 有了 `set` 声明（`RHEMA_LANGUAGE_EXTENSIONS.zh.md` 第 6 节），文件里可以写 `3 of calc.derivative(cost ~ 6 spread 2)`，`rhema --run` 围绕均值抽预算并把均值调到精确值，这正是 `tools/rhema_difficulty.py set` 原来在外部做的事。工具的 `report` 和 `levels` 仍用于测量一个文法；它的 `set` 子命令为 `--targets` 形式保留，其余功能已被取代。

## 1. 长度预算的问题

此前所有文法都用长度预算控制难度：`len` 是运算符个数，用 `split` 沿树向下传递，每条产生式花掉一个单位。长度并不能很好地衡量难度。在 `boolean.rhm` 中，旧设置 `len = 3` 生成的题目，其运算符成本（定义见下节）从 4 到 18 不等，均值 10.2：一个套在条件句里的双条件句和三个连续的合取都算作三个运算符，于是一套"中等"题里两者随意混杂。

## 2. 运算符成本

这是老师提出的第一种方法：把每个运算符看作一个函数，输入是操作数的难度，输出是它所构成的复合式的难度。`boolean.rhm` 中的定价如下：

| 结构 | 价格 |
| --- | --- |
| 否定变量，`\neg A` | 1 |
| 合取、析取 | 2 加上操作数 |
| 否定复合式，`\neg (...)` | 3 加上复合式 |
| 条件句 | 4 加上操作数 |
| 双条件句、异或 | 6 加上操作数 |

因此 `p \land q` 成本为 2，`\neg (p \lor q)` 成本为 3 + 2 = 5，`(p \leftrightarrow q) \lor (p \to q)` 成本为 2 + 6 + 4 = 12。命题是引擎的 Boolean 值类型（`bool_and`、`bool_imp` 等）：引擎负责显示、在赋值下求值、判断形状（`bool_is_tidy`、`bool_sensitivity`），文法只负责定价和选择。这些价格是凭判断定下的起始值，尚未用学生成绩校准。它们写在文法的产生式里，因此修改价格只需要改一个文件。

## 3. 成本即预算：构造而不是过滤

成本并不是在生成之后再计算、再过滤的，它本身就是预算。`boolean.rhm` 声明

```
attribute cost = 10 split
```

每条产生式付出自己的价格，把剩余部分拆分给操作数：

```
E -> E "\to" E   when cost >= 4  weight 4 { cost = -4  f = bool_imp($1.f, $3.f) ... }
E -> "\neg" V    when cost = 1   weight 1 { cost = -1  f = bool_not($2.f) }
E -> "\neg" E    when cost >= 4  weight 1 { cost = -3  f = bool_not($2.f) ... }
E -> V           when cost = 0   weight 3 { f = $1.f }
```

三条规则使这个机制成立：

1. **守卫条件是该产生式能花掉的最小值。** `\to` 至少需要自己的价格 4。否定复合式自身需要 3，操作数至少需要 1，所以守卫是 4；操作数至少拿到 1，就不可能是裸变量，这正是"复合式"的含义。
2. **只有预算为零时才允许出现变量**，所以预算总是被精确花完。
3. **每个非负整数都能被花掉。** 0 是一个变量，1 是否定变量，2 和 3 是合取或析取，4 及以上任何规则都可以。节点手里永远不会有一笔没有规则能接的预算，所以预算本身不会引起重试。

引擎没有任何改动：继承属性本来就支持 `split`、产生式内扣减和 `--set`。与旧文法的差别只在于各产生式扣多少、何时允许使用。

## 4. 选择难度

```bash
cd generator
_build/default/rhema/bin/rhema --set cost=6  ag/boolean.rhm    # 容易
_build/default/rhema/bin/rhema --set cost=10 ag/boolean.rhm    # 中等，即默认值
_build/default/rhema/bin/rhema --set cost=14 ag/boolean.rhm    # 困难
```

每档 500 题的实测结果（seed 7），课程的形状规则同时生效（三个叶子以上必须用全部变量、最多两个否定、赋值要让至少两个变量起作用、答案用硬币平衡）：

| 预算 | 不重复题目比例 | 答案为真 |
| --- | --- | --- |
| 4 | 34% | 52% |
| 6 | 63% | 54% |
| 8 | 87% | 51% |
| 10 | 97% | 49% |
| 14 | 100% | 51% |

成本不等于长度：同一预算买到的表达式大小不一。小预算能买到的不同题目很少，所以一套题不应建在大约 6 以下；预算 1 没有题，因为它只买得起一个否定变量，而文法拒绝把否定变量当整个命题。

## 5. 工具：`tools/rhema_difficulty.py`

该工具驱动已构建的 `rhema`，适用于任何以预算定义难度的文法；`--budget NAME` 指定预算属性名（默认 `cost`；`--budget len` 可以用同样的方式测量旧的长度预算）。

```bash
python3 tools/rhema_difficulty.py report generator/stdlib/boolean.rhm --at 6,10,14
python3 tools/rhema_difficulty.py levels generator/stdlib/boolean.rhm
python3 tools/rhema_difficulty.py set generator/stdlib/boolean.rhm --mean 10 --spread 2 --count 10
python3 tools/rhema_difficulty.py set generator/stdlib/boolean.rhm --targets 6,8,10,12 --pg-dir out/
```

- `report` 对每个预算打印：不重复题目的比例、最常见答案所占比例、显示表达式的长度、推导树的节点数和深度。后两项来自 `--ast-out`，因此对所有文法都可用。
- `levels` 建议三个预算：容易档是使至少一半生成题目互不相同的最小预算，中等档是文法的默认值，困难档比中等档高出的量等于容易档比中等档低的量。这是一个起点建议，不是规则。
- `set` 实现期望方法（老师的第二种方法）：一套题的平均预算就是标准。它围绕 `--mean` 以 `--spread` 为标准差为每道题抽一个预算，再调整使平均值精确等于目标，然后按各自的预算逐题生成。加 `--pg-dir` 时同时为每道题写出一个 `.pg` 文件。

## 6. 第二个文法：算术

`arithmetic.rhm` 用同一个预算给两样东西定价，因为一道算术题的难度既取决于运算，也同样取决于数字的大小：

| 结构 | 价格 |
| --- | --- |
| 加法 | 1 加上操作数 |
| 减法 | 2 加上操作数 |
| 乘法 | 3 加上操作数 |
| 除法 | 4 加上操作数 |
| 一个数 | 首位以外每位 1：1 位 0，2 位 1，3 位 2，4 位 3 |

因此 `98 \cdot 347` 成本为 3 + 1 + 2 = 6，`(25 + 536) \div 7` 成本为 4 + 1 + 0 + 2 = 7。运算付出自己的价格，把剩余部分拆分给两个操作数；只要剩余预算买得起它的位数（`when cost <= 3`），一个数就可以出现在那里，并把预算花在位数上。一位数从 2 到 9 中抽取，因为 0 和 1 会让运算变得没有意义。`digit` 保留为位数上限（默认 4，也是定价覆盖的最大位数）。默认预算为 12；旧默认值是四位数上的八次运算，答案动辄十几位，没有保留。

权重在这里比在 `boolean.rhm` 中更重要。运算便宜而数字最多只能花 3，所以沿用旧权重（加法 10，数字 1）时，预算 18 会变成十来个一位数的连加。把数字规则的权重提到 15、四种运算分别设为 6、4、3、2 之后，预算花在更大数字上和花在更多运算上的机会相当。预算 6、12、18 的样本：

```
98 \cdot 347                              7 \cdot (7 + 4) - 9
(347 - (6 + 7)) \cdot (102 + 55)          589 \div (825 - 8) - 7
825 - 8 - (9029 - 4) \cdot (7 \cdot 18)    (25 + 536) \div ((6 + 5) \cdot 3 - 2) + 6203
```

除法和以前一样允许分数答案。要求整除是一个留待以后的类型特有因素；操作数随机时它会拒绝绝大多数候选题。

一个已知的近似：两个四位数相乘成本为 3 + 3 + 3 = 9，与九个一位数相加相同，而手算前者难得多。预算是自顶向下花的，运算在知道操作数大小之前就已付款，所以乘法的真实工作量（大致是两边位数的乘积）无法用这种方式定价。一个自底向上、从生成完的树上计算的 `work` 属性可以用于报告和校准，捕捉这一点而不改变预算机制。

## 7. 第三个文法：微积分

在 `calculus.rhm` 中，"算子"就是求导法则，一个结构的价格就是它迫使学生使用的法则：

| 结构 | 价格 | 法则 |
| --- | --- | --- |
| 和、差 | 1 加上操作数 | 和差法则 |
| 乘积 | 3 加上操作数 | 乘积法则 |
| 叶子的幂，`x^n` 或 `(cx)^n` | 1 加上叶子 | 幂法则 |
| 复合式的幂 | 3 加上复合式 | 链式法则 |
| 作用在叶子上的 sin、cos、exp | 1 加上叶子 | 基本导数表 |
| 作用在复合式上的 sin、cos、exp | 3 加上复合式 | 链式法则 |
| 叶子 `x`、常数 | 0 | |
| 叶子 `cx` | 1 | 需要带着的系数 |

和 `boolean.rhm` 中的否定一样，幂和函数各有两条产生式：作用在叶子上的一条只在预算为 1 或 2 时可用；作用在复合式上的一条自身需要 3，内层至少需要 2。没有任何叶子能花掉 2，所以复合式规则的操作数一定是复合式，每个打印出来的表达式只有一种价格。

积分题由同一个 F 构造，但同一个 F 对应的积分题更难：链式对应换元，乘积对应分部积分。因此积分形式在构造 F 之前先付 2，并要求给 F 至少留 1，使被积函数不会是裸 `x` 的导数。预算低于 3 时只生成求导题。

两个细节保证定价不含糊。综合属性 `constant` 标记裸常数叶子：乘积拒绝常数操作数（常数乘 `x` 打印出来和叶子 `cx` 一样），和、幂、函数拒绝会折叠成常数的操作数。`cx` 叶子的系数不取 1 或 −1，因为公式库会把它们化简掉。

默认预算为 7。用这张表给旧文法（`len = 3`）的题目定价，均值 5.0，众数 7，范围 0 到 9。每档 500 题的实测：

| 预算 | 不重复率 | 样本 |
| --- | --- | --- |
| 3 | 45% | `e^{4x} + x`，`x + \cos x - 7`，`\int (-4)\,dx` |
| 4 | 59% | `\sin(x) \cdot x`，`\cos(4x) - x^2`，`\int \sin(4x) \cdot 4\,dx` |
| 7 | 95% | `\cos(x - (4x + x) - x)`，`((4x)^5 - 4x)^3`，`\int 2(x + 2x) \cdot 3\,dx` |
| 9 | 99% | |
| 12 | 100% | |

测试对生成完的公式树（`Rhema_formula.t`）而不是推导重新定价，`Negate` 只是负系数的显示形式，不计价。

定价时顺带去掉了旧文法的三个习惯，因为每一个都会让题目比它的价格更便宜：导数为零的和或差（`x - (7 + x)`）被拒绝；两个单项式的乘积（`x^5 \cdot x`）被拒绝，因为它会合并成一项；含两个一次项的和（`x^4 - x + x`、`3x + x`）被拒绝，求导题最多带一个加法常数。负系数现在打印成 `-5 \cdot x` 而不是 `-(5 \cdot x)`：公式渲染去掉了被否定的乘积或商外面的括号，数值不变。

## 8. 第四个文法：复数，带固定形式的题型

`complex.rhm` 混合了两类题：递归表达式（计算和共轭）与两种固定形式（勾股三元组数的模，以及 `i` 的幂）。表达式的定价和前面一样：

| 结构 | 价格 |
| --- | --- |
| 和、差 | 1 加上操作数（实部虚部各一次） |
| 乘积 | 3 加上操作数（四个乘积加上 `i^2 = -1`） |
| 叶子 `a + bi` | 0 |

题型决定预算能买什么：

| 题型 | 价格 | 预算 |
| --- | --- | --- |
| 表达式计算 | 表达式的成本 | 至少 1：计算一个裸叶子不成其为题 |
| 共轭 | 表达式的成本，不加价 | 任意，0 就是一个叶子的共轭 |
| 求模 | 固定 2 | 恰好 2 |
| `i` 的幂 | 固定 1 | 恰好 1 |

固定形式不随任何东西伸缩，所以它是一个价格，而不是一笔可以花的预算。为了让预算精确花完，这类题型只在预算恰好等于其价格时提供。由此带来的后果是有意的：默认预算 4 的混合模式只会生成计算题和共轭题；围绕某个均值抽取的套题（`rhema_difficulty.py set --mean 4 --spread 2`）会在低端带出固定形式，`i` 的幂本来就属于那里。让它们伸缩（求模乘上整数因子、`i` 的幂乘上一个表达式）改变的是题目而不是价格。

乘积的权重更重（3，和与差各 2）；沿用旧权重时，预算 4 的题有一半是四个和的连写。默认预算为 4；用这张表给旧文法（`len = 2`）定价，计算题均值 3.1，共轭题 2.9。

| 预算 | 不重复率 | 样本 |
| --- | --- | --- |
| 0 | 30% | `(4 - 6i)` 的共轭 |
| 1 | 80% | `(6 + 2i) + (-2 + 2i)`，`i^{n}` |
| 2 | 86% | `8 + 6i` 的模，`(5i) + (-3 + 2i) + (-2 + 6i)` |
| 3 | 100% | `(6 + 2i) \cdot (-2 + 2i)` |
| 4 | 100% | `(6 + 2i) \cdot ((-6 + i) + (-2 + i))` |
| 6 | 100% | `((-2 + 6i) + (4 + 4i) - (1 - 4i)) \cdot ((5 - 3i) + (3 + 2i))` |

测试对打印出的表达式重新定价：每个叶子都是最内层的括号组，去掉它们之后，剩下的每个 `+` 或 `-` 都是二元运算符，计 1，每个 `\cdot` 计 3；固定形式按题型计价。

## 9. 第五个文法：集合，以及引擎强加的一条规则

`set.rhm` 对三个集合做并、交、差，每个集合是有限集或区间。运算和操作数的种类都定价：

| 结构 | 价格 |
| --- | --- |
| 并 | 1 加上操作数 |
| 交、差 | 2 加上操作数 |
| 有限集叶子，`{3, 5, 10}` | 0 |
| 区间叶子，`(-5, -1]` | 1 |

按种类给叶子定价就是这里的类型特有因素：区间对有限集，如 `[1, 6) \setminus \{3\}`，是难的情形；而每个集合用几次由表达式决定，所以价格应该放在叶子上而不是题目上。

引擎强加了两件事。第一，**一个节点手里的预算如果没有任何规则能接，是错误，不是重试**（`no rule for 'E' fits`）：文法必须保证每个节点可能收到的每笔预算在每种模式下都能花掉。差集若定 3，只用差集的模式会让拿到 2 的节点无路可走，所以差集定 2。第二，按集合种类做守卫的叶子规则（`when cost = 1 and a_uses_interval`）只有在抽到了那种集合时才存在，因此文法保证至少一个集合是有限集、至少一个是区间：`A`、`B` 都是区间时 `C` 是有限集，都是有限集时 `C` 是区间，否则随机。旧文法里三个集合的种类相互独立。

默认预算为 7；用这张表给旧文法（`len = 3`）定价，均值 6.9，范围 3 到 10。测试对每种模式扫描 0 到 12 的每个预算，并对打印出的表达式重新定价，每个叶子字母按题目中该字母所定义集合的种类计价。

| 预算 | 样本 |
| --- | --- |
| 1 | `B \cup A` |
| 2 | `B \cap A`，`C \cup (C \cup A)` |
| 4 | `(C \cup A) \setminus B`，`A \cap B \cap A` |
| 7 | `A \setminus (B \cup (A \cup B) \cap (B \cup A))` |
| 10 | `(B \cup B \cap C \setminus (C \cap B)) \cap (C \cup B)` |

## 10. 其余的文法

**布尔等价**（`boolean_equiv.rhm`，默认 6）。一个断言是课程的三十条定律之一，十五条写对、十五条带一个经典错误，陈述在一个小表达式语言的部分之上；断言是否成立由引擎枚举所有赋值判定（`bool_equivalent`）。定律付出自己的价格：双重否定和单纯换序 1；分配律、输出律、结合律和双条件的两种展开 3；其他定律 2，写错的定律与它所破坏的定律同价，因为学生事先无法区分。剩余部分拆分给各部分，按 `boolean.rhm` 定价。每条定律把价格声明为一个属性，测试检查声明的价格加上重新定价的部分等于预算。最小预算是 1，因为没有免费的定律；预算 1 只有双重否定和换序可用、所有断言都成立，所以套题不应建在大约 2 以下。答案和 `boolean.rhm` 一样用硬币平衡。

**固定形式的文法。** `vector.rhm`、`sequence.rhm` 和四个 `library_*.rhm` 没有递归：每种题型都是一个固定形状，里面填上随机数。因此一种形式是一个价格，而不是一笔可以花的预算，只在预算恰好等于其价格时提供，和 `complex.rhm` 的固定形式一样。单一模式（`vector_mode`、`question_mode`）必须在该形式的价格下运行；混合模式在某个预算下只显示该价格的形式；围绕均值抽取的套题（`rhema_difficulty.py set --allowed ...`）把它们混合起来。

| 文法（默认） | 价格 1 | 价格 2 | 价格 3 | 价格 4 |
| --- | --- | --- | --- | --- |
| `vector.rhm`（2） | 平行向量 | 点积、模、同方向 | 单位向量 | 叉积 |
| `sequence.rhm`（2） | 等差数列第 n 项 | 等比数列第 n 项、等差数列和 | 等比数列和 | |
| `library_linear.rhm`（3） | | 一个括号 | 两边都有括号 | 分式 |
| `library_quadratic.rhm`（3） | | 两个整数根 | 重根、无实根 | 两个有理根 |
| `library_polynomial.rhm`（3） | 求值 | 次数 | 展开、系数 | 求导 |
| `library_formula.rhm`（3） | | 复合 | 对数、根式、正切 | 商、组合乘积 |

定价时还有两处小清理：`boolean.rhm` 和 `boolean_equiv.rhm` 不再对否定再取否定（`\neg \neg C` 读起来像笔误，否定变量嵌进定律时也不再加括号），`arithmetic.rhm` 不再让相等的值相减（`6 - 6`）。

这些价格只在同一个文法内按所需的工作量给形式排序，不同文法之间不可比。预算在固定形式里买不到的是数字的大小，它们仍然随机：`n = 8` 的数列题和 `n = 2` 的同价。给这类形式加上可伸缩的部分（更大的下标、更高的指数）就是改题目了。

`tools/rhema_difficulty.py` 对文法没有题目的预算报告 `no question at this budget`，`set --allowed 1,2,3,4` 只从固定形式文法接受的预算中抽取。

## 11. 给其他文法加上成本预算

1. 为每条产生式定价。按运算符对读者的要求定价，在有必要时让价格依赖于操作数（上文的否定就是例子）。
2. 把长度预算换成 `attribute cost = D split`，其中 `D` 是一道典型题目的预算。
3. 在每条产生式里扣减价格（`cost = -p`），并用它能花掉的最小值做守卫（`when cost >= p + 操作数的最小成本`）。
4. 让叶子规则成为 `cost = 0` 时唯一允许的规则。
5. 检查从 0 开始的每个整数在每个节点、在文法提供的每种模式下都能被花掉。节点手里有一笔没有规则能接的预算是错误，不是重试，所以缺口意味着失败的种子，而不是更少见的题目。如果有花不掉的值，补一条规则填上缺口或降低某个价格；守卫依赖随机值的规则，必须有保证让它需要的值总会被抽到。
6. 加一个类似 `rhema_boolean_test.ml` 第 3 节、`rhema_engine_test.ml` 第 2b 节或 `rhema_calculus_test.ml`、`rhema_set_test.ml` 中 `check_cost_budget` 的测试：范围内每个预算都能成功生成，`Rhema_engine.consumption tree "cost"` 等于预算，并且一个独立的读取器对打印出的表达式重新定价得到同一个数。
7. 运行 `tools/rhema_difficulty.py report`，先看不重复比例，再决定分档。

## 12. 会长大的固定形式

固定形式的文法只接受预算 1 到 3，其余一概拒绝：`taylor.rhm` 在预算 5 时曾经回答“没有适合 `Q` 的规则”。现在其中七个文法可以一直到 8。它们在 1 到 3 的形式没有改动，同样的种子在这几个预算下给出同样的试卷；从 4 起，题目由部件构造，每个部件有价格，而价格的选取使得固定形式正是这些价格在 1 到 3 给出的结果。

| 文法 | 部件与价格 |
| --- | --- |
| `partial_fractions.rhm` | 两个因式 1；每多一个因式 2；因式 `p x + q` 1；重因式 2；商 1 |
| `taylor.rhm` | `e^(kx)`、`1/(1 - kx)` 1；`sin`、`cos`、`ln` 2；自变量换成 `k x^2` 2；乘一次因式 2；和 1；积 3 |
| `inequality.rhm` | 分子中的因式 1，分母中的因式 2，平方因式 3 |
| `partial_derivatives.rhm` | 所问的导数 1 或 2；`ax + by` 的函数 2，乘积的函数 3，再乘 `x` 或 `y` 的幂 5 |
| `row_reduction.rhm` | 秩、行最简形、零空间分别为 1、2、3；第三列之后每多一列 1；零空间每多一个自由变量 1 |
| `base_conversion.rhm` | 二进制或八进制的数 1，十六进制的数 2；加上一个数 1，减去一个数 2；答案换一种进制 1 |
| `definite_integral.rhm` | 二次式 1；两个一次因式之积 2；换元 3；`k |x - m|` 3 |

有三件事必须做对，它们适用于任何这样写的文法。

**只让一个符号拿预算。** 在 `split` 下，凡是文法符号的子节点都会分到一份预算，即使它的规则什么也不花。产生式 `P -> P G`（`G` 是抽取一个因式的辅助符号）会把一部分预算白白分给 `G`，生成的题目就比它的预算便宜。所以逐项构造的题目是一条只有一个符号子节点的链：`P -> P` 后面跟生成器，新的一项就在这条产生式里抽取，剩下的预算全部交给 `P`。

**每一笔余额都要花得掉。** 没有规则能接的预算是错误，不是重试（第 11 节第 5 步）。当各项的价格是 2、3、5 时，守卫要保证产生式不会剩下 1：`when cost = 2 or cost >= 4`。当两个部分分摊预算时（比如两个级数的和），其中一个可能分到 0，而没有哪个函数的价格是 0；`taylor.rhm` 为此设了一条规则——一个不是函数的部分，和与积用 `require` 拒绝它，而不成立的 `require` 会重新抽取。

**限制写成 `require`，并且必须让每个预算都可行。** “最多四个因式”“没有两个同类的项”都是 `require`，不成立时会重试。但嵌套节点的重试次数是相乘的，所以被这些限制变得不可行的预算不会很快失败，而是会运行非常久。因此每个文法都在题目规则的守卫里写明最高预算（`when cost >= 4 and cost <= 8`），高于它的预算立即被拒绝，测试则在不超过它的每个预算下都生成题目。

每个测试都把打印出的题目读回来，按读到的内容定价，并把价格与预算比较，从预算 1 到 8 逐一进行。

第二轮还得到两点教训。一条限制可以在不破坏任何东西的情况下让题目失去意义：自由列最多三个时，三行六列的矩阵秩总是 3，于是“求秩”的答案也总是 3。对单个答案的检查看不出这一点；把答案换成一个常数之后测试仍然通过，这才暴露了问题。另外，一类题目如果要靠一条链碰巧长成某种样子才出现（例如每个数都是二进制），那么不管它的规则权重多大，它都很少出现：`base_conversion.rhm` 为这类题目单独设了一条链。

## 13. 它不做的事

- 它给表达式定价，不给措辞定价。措辞保持不变。
- 它不比较题型之间的难度：`boolean.rhm` 的成本 10 和另一个文法的成本 10 不是同一个难度。
- 它不知道这些价格是否符合学生的真实感受。这需要一个班级的成绩数据，是课程测试完成之后的下一步。
