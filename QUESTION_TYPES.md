# Question Types

*Every grammar shipped in `generator/stdlib/`, what it asks, how its difficulty
budget is spent, and what WeBWorK context its answer needs. A Chinese
version is in `QUESTION_TYPES.zh.md`; the budget mechanism itself is
described in `DIFFICULTY_BUDGET.md`.*

Every grammar is a single `.rhm` file: its shape, its prices, its wording
and its answer. The engine is the same for all of them, and a new type is a
new file, not a change to the engine. A file may hold several question
forms (`complex.rhm` has four, `vector_expr.rhm` four); each form is a `Q ->`
rule with its own text, answer and price, selected by weight, by a mode
attribute, or by the budget.

<!-- --8<-- [start:tables] -->
## Expressions: a recursive tree spends the budget

| grammar | asks for | the budget buys | default | context |
| --- | --- | --- | --- | --- |
| `arithmetic.rhm` | the value of a four-operation expression | `+` 1, `-` 2, `*` 3, `/` 4; a number pays one per digit beyond its first, a fraction in lowest terms 2 | 12 | Numeric |
| `boolean.rhm` | the truth value of a proposition in p, q, r under an assignment; propositions are the engine's Boolean type | and/or 2, conditional 4, biconditional and xor 6, a negated variable 1, a negated compound 3 | 10 | Numeric |
| `boolean_equiv.rhm` | whether one of thirty laws, stated correctly or with a classic mistake, holds; decided by enumeration | the law 1–3, the parts as in `boolean.rhm` | 6 | Numeric |
| `calculus.rhm` | a derivative, or an antiderivative built by differentiating; the named questions `derivative` and `integral` ask one form only | sum 1, product 3, quotient 4; a power or function of a leaf 1, of a compound 3 (chain rule); an integral pays 2 up front | 7 | Numeric |
| `complex.rhm` | a complex expression, its conjugate, the modulus of a product / conjugate / multiple of Pythagorean-triple numbers, or `i^n` times an expression | sum 1, product 3; modulus 2 plus its expression (product 2, conjugate 1, multiple 1); power of `i` 1 plus its expression | 4 | Complex |
| `set.rhm` | a set expression over three given sets | union 1, intersection and difference 2, an interval leaf 1 | 7 | Interval |
| `polynomial_expand.rhm` | the expansion of a product of factors | product 2, square 1, cube 2, factor `x + b` 0, `ax + b` 1, quadratic 2 | 5 | Numeric |
| `factoring.rhm` | the factored form of a polynomial built from its factors | the same prices as the expansion; the factors are distinct and primitive | 5 | PolynomialFactors |
| `vector_expr.rhm` | a vector expression, or a dot product, cross product or norm of expressions | sum 1, a multiple of a bracket 1; dot 2, norm 2, cross 4 on top | 4 | Vector |
| `linear_equation.rhm` | the solution of a linear equation whose left side is built from a chosen root | sum 1, a multiple of a bracket 1, a fraction 2 | 5 | Numeric |
| `polynomial_forms.rhm` | the same tree of factors, expanded or factored, each form in its own context | as `factoring.rhm` | 5 | Numeric / PolynomialFactors |
| `sequence_parts.rhm` | one sequence, two blanks: its nth term and the sum of its first n terms | arithmetic 2, geometric 3 (fixed) | 2 | Numeric |
| `derivative_or_boolean.rhm` | a derivative or a Boolean evaluation, from the two grammars imported as modules | each grammar's own prices | 8 | Numeric |
| `logic_forms.rhm` | classify a proposition (tautology / contradiction / neither), count its models, or rewrite it without the conditional family; built on `boolean.rhm` and `boolean_equiv.rhm` | the law's or expression's own price | 6 | Numeric / Boolean |
| `matrix_expr.rhm` | compute an expression in the matrices A, B, C of `matrix_core.rhm` | sum 1, multiple 1, transpose 1, product 3; 3 by 3 matrices 2 | 4 | Matrix |
| `determinant.rhm` | the determinant of a matrix or of a product, transpose or multiple | 2 by 2 1, 3 by 3 3; product 2, transpose 1, multiple 1 | 3 | Numeric |

## Fixed forms: each form is a price

| grammar | forms by price | default | context |
| --- | --- | --- | --- |
| `vector.rhm` | 1 parallel vector; 2 dot product, norm, same direction; 3 unit vector; 4 cross product | 2 | Vector |
| `sequence.rhm` | 1 arithmetic nth term; 2 geometric nth term, arithmetic sum; 3 geometric sum | 2 | Numeric |
| `library_linear.rhm` | 2 one bracket; 3 brackets on both sides; 4 a fraction | 3 | Numeric |
| `library_quadratic.rhm` | 2 two integer roots; 3 repeated root, no real root; 4 two rational roots | 3 | Interval |
| `library_polynomial.rhm` | 1 evaluation; 2 degree; 3 expansion, coefficient; 4 derivative | 3 | Numeric |
| `library_formula.rhm` | 2 composition; 3 logarithm, radical, tangent; 4 quotient, combined | 3 | Numeric |
| `matrix_inverse.rhm` | 2 a 2 by 2 with whole inverse; 3 the same scaled (fractions); 5 a 3 by 3; 6 scaled | 2 | Matrix |
| `linear_system.rhm` | 3 a triangular system in three unknowns; 5 a full one; three answer blanks | 5 | Numeric |
| `counting.rhm` | 1 a row, a ranked choice, a committee; 2 arrangements of a word, at least one of a kind, two people not together, the probability of a dice sum; 3 drawing all of one colour, at least one six, exactly k heads; the questions `counting` and `probability` ask one family | 2 | Numeric |
| `number_theory.rhm` | 1 gcd, lcm; 2 the remainder of a power, an inverse modulo n; 3 a linear congruence | 2 | Numeric |
| `series.rhm` | 1 an infinite geometric series, a sum of squares; 2 a geometric series in sigma notation, the sum of a quadratic, a telescoping sum; 3 a telescoping sum with a gap (finite or infinite), the sum of two geometric series | 2 | Numeric |
| `limits.rhm` | 1 a removable discontinuity, a ratio of quadratics at infinity; 2 a factor shared above and below, `sin(kx)/(mx)`, `(e^{kx} - 1)/(mx)`; 3 a ratio of two sines, `(1 - cos(kx))/(mx^2)` | 2 | Numeric |
| `eigen.rhm` | 1 the eigenvalues of a triangular matrix; 2 the eigenvalues of a 2 by 2, its characteristic polynomial; 3 an eigenvector, the eigenvalues of a 3 by 3 | 2 | Interval / Numeric / Vector |
| `inequality.rhm` | 1 linear; 2 quadratic, the absolute value of `x - a`; 3 the absolute value of `px - q`, rational; 4 to 8 a sign chart of two to five factors: a factor of the numerator 1, of the denominator 2, a squared factor 3 | 2 | Interval |
| `definite_integral.rhm` | 1 `k x^n` from 0 to q, a quadratic between two bounds; 2 a product of two linear factors to expand first, the area between a parabola and the x-axis; 3 the area between a parabola and a line, `k x (a x^2 + c)^n` by substitution; 4 to 8 the integral of a sum of two or three pieces, no two of a kind: a quadratic 1, a product 2, a substitution 3, `k |x - m|` 3 | 2 | Numeric |
| `derivative_applications.rhm` | 1 the slope of a tangent to a cubic, where a parabola has a horizontal tangent; 2 the tangent line to a parabola, the critical points of a cubic; 3 the absolute maximum or minimum of a cubic on a closed interval, the interval on which it decreases or increases | 2 | Numeric / Interval |
| `exponential_log.rhm` | 1 the logarithm of a power of its base, `b^(x + c) = b^k`; 2 two bases that are powers of one number, `log_b(p x + q) = k`; 3 a sum of two logarithms with one root rejected, a quadratic in `b^x` | 2 | Numeric |
| `analytic_geometry.rhm` | 1 the distance between two points, their midpoint, the slope through them; 2 the line through two points, the perpendicular to a line through a point; 3 the centre and the radius of a circle given expanded (two blanks), the intersection of two lines | 2 | Numeric (a point answer carries the Point context) |
| `differential_equation.rhm` | initial value problems: 1 `y' = 2a x + b`, `y' = k y`; 2 `y' + a y = b`, `y' = 2k x y`; 3 `y'' + p y' + q y = 0` with two real roots or one repeated | 2 | Numeric |
| `statistics.rhm` | 1 the mean, median or range of a data set; 2 the variance of a data set, a value missing from a known mean, the expectation of a random variable; 3 the variance of a random variable, at least two successes in n trials | 2 | Numeric |
| `partial_fractions.rhm` | the constants of a decomposition, one blank each: 1 two different factors; 2 a factor `p x + q`, a numerator of the denominator's degree with the quotient given; 3 three factors, a repeated factor; 4 to 8 built term by term, up to five constants: each further factor 2, a factor `p x + q` 1, a repeated factor 2, a quotient 1 | 2 | Numeric |
| `recurrence.rhm` | 1 a term of a first-order or a second-order recurrence; 2 `A` and `B` in the solution `A r^n + B`, the roots of a characteristic equation; 3 `r`, `s`, `A`, `B` in `A r^n + B s^n`, and `r`, `A`, `B` in `(A + B n) r^n` | 2 | Numeric / Interval |
| `taylor.rhm` | the Taylor polynomial at 0: 1 `e^(kx)`, `1/(1 - kx)`; 2 `sin(kx)`, `cos(kx)`, `ln(1 + kx)`; 3 `(a + bx) e^(kx)`, `e^(k x^2)`; 4 to 8 functions built from those: the argument `k x^2` 2, a linear factor 2, a sum 1, a product 3 | 2 | Numeric |
| `row_reduction.rhm` | 1 the rank of a 3 by 3 matrix; 2 the reduced row echelon form of a 2 by 3 matrix; 3 the reduced form of a 3 by 4 matrix, a vector of a null space; 4 to 8 the same of 3 by 4 to 3 by 6 matrices: each column beyond the third 1, each free variable of a null space beyond the first 1 | 2 | Numeric / Matrix / Vector |
| `base_conversion.rhm` | 1 binary to decimal and back; 2 hexadecimal to decimal, decimal to octal, binary to octal; 3 a sum in binary, hexadecimal to binary; 4 to 8 sums and differences of two to four numbers in binary, octal and hexadecimal: a number 1 (hexadecimal 2), adding one 1, subtracting one 2, an answer in another base 1 | 2 | Numeric |
| `trigonometry.rhm` | 1 degrees and radians, an exact value in the first quadrant; 2 an exact value in any quadrant, the other functions from one and the quadrant; 3 the two solutions of `sin x = v`, `cos x = v` or `tan x = v` on one turn, with argument `x` or `2x` | 2 | Numeric (plain answers) |
| `partial_derivatives.rhm` | 1 a first partial derivative; 2 both, the mixed second derivative, the gradient at a point; 3 a tangent plane, the critical point of a quadratic; 4 to 8 the same derivatives (first 1, both or a second one 2) of a function with sin, cos and e: of `ax + by` 2 each, of a product such as `x^2 y` 3, times a power of `x` or `y` 5 | 2 | Numeric (answers in `x` and `y`) |
| `probability.rhm` | 1 `P(A or B)` from `P(A)`, `P(B)` and `P(A and B)`, two independent events both happening; 2 a conditional probability from a table of counts, `P(A given B)` from `P(A)`, `P(B)` and `P(A or B)`, at least one of two independent events; 3 a ball drawn from one of two bags chosen by a die: the probability of its colour, the probability of the bag given the colour | 2 | Numeric |
| `modular_arithmetic.rhm` | 1 Euler's function of `p q` or of a prime power, the number of divisors of `p^a q^b`; 2 two simultaneous congruences, the sum of the divisors of `p^a q^b`; 3 three simultaneous congruences, an RSA key: its private exponent and a message deciphered (two blanks) | 2 | Numeric |
| `graph_theory.rhm` | 1 the edges of a graph from its degrees, of `K_n`, of `K_{m,n}`, of a forest; 2 a degree missing from a list, the leaves of a tree, the walks of length 2 between two vertices; 3 the faces of a regular planar graph, the walks of length 3 between two vertices | 2 | Numeric |
| `binomial_theorem.rhm` | 1 a coefficient of `(1 + x)^n`, of `(x + b)^n`; 2 a coefficient of `(ax + b)^n`, of `(ax + by)^n`, the sum of the coefficients of `(ax + b)^n`; 3 the term independent of `x` in `(a x^p + b/x^q)^n`, a coefficient of `(c + dx)(1 + ax)^n` | 2 | Numeric |
| `numerical_methods.rhm` | 1 one step of Newton's method for `x^2 - a = 0`, the trapezoidal rule with two strips; 2 two steps of Newton's method, the third midpoint of a bisection, the trapezoidal rule with four strips, two steps of Euler's method for `y' = ax + by`; 3 Simpson's rule with four strips, two steps of Euler's method for `y' = ax + y^2` or `ax - y^2` | 2 | Numeric |
| `lines_planes.rhm` | 1 the constant of a plane through a point with a given normal, the point of a line at a value of its parameter; 2 the distance from a point to a plane, the point where a line meets a plane, the cosine of the angle between two planes; 3 the foot of the perpendicular from a point to a plane, the reflection of a point in a plane | 2 | Numeric (a point answer carries the Point context) |
| `double_integral.rhm` | 1 a monomial `c x^m y^n` or `p x + q y` over a rectangle; 2 an inner limit that is `x` or `k x`, the average value of a function over a rectangle; 3 a region given in words: the triangle cut off by the axes and a line, the region between `y = x^2` and `y = k x` | 2 | Numeric |
| `implicit_differentiation.rhm` | 1 the slope of a circle or of `p x^2 + q y^2 = c` at a point; 2 the slope of `x^2 + k x y + y^2 = c` or of `x^3 + y^3 = k x y + c` at a point, `dy/dt` from `dx/dt` for a point moving on a circle; 3 where the tangent at a point meets the `y`-axis, the second derivative at a point | 2 | Numeric |
| `markov_chain.rhm` | 1 the probability of the next two days in order, tomorrow from a forecast for today; 2 the weather two days ahead, the long-run share of sunny days, the expected length of a run of days of one kind; 3 the weather three days ahead, two steps of a chain with three states from its matrix, the chance that a walk on a line reaches the top before the bottom | 2 | Numeric |
| `regression.rhm` | 1 the slope from `S_xx`, `S_yy` and `S_xy`, the intercept from the slope and the two means, a residual; 2 the slope from five data points, and from the sums of `x`, `y`, `x^2` and `x y`; 3 a prediction from five data points, the coefficient of determination `r^2` | 2 | Numeric |
| `complex_polar.rhm` | 1 the modulus and argument of a product or a quotient of two numbers in polar form, a number in polar form written as `a + bi`; 2 the modulus and principal argument of `a + bi`, and of a power of a number in polar form; 3 a power of `a + bi` by De Moivre's theorem, the modulus and the two smallest arguments of the roots of `z^n = w` | 2 | Numeric (plain answers) |
| `relations.rhm` | 1 the number of relations, of functions and of one-to-one functions from one set to another; 2 the number of reflexive and of symmetric relations on a set, the functions onto a set of two or three, the pairs missing from a symmetric relation, the pairs of an equivalence relation from the sizes of its classes; 3 the pairs of a composite and of a transitive closure, the equivalence relations with exactly two classes | 2 | Numeric |
| `vector_calculus.rhm` | 1 the gradient of a function at a point, the divergence of a field at a point; 2 the curl of a field at a point, a directional derivative, the Laplacian at a point; 3 the work of a field along a straight segment, a circulation round a rectangle by Green's theorem | 2 | Numeric / Vector |
| `improper_integral.rhm` | 1 `k / x^p` from `a` to infinity, an exponential tail; 2 `k / (x + a)^p` and `k x e^(-ax)` from 0 to infinity, `k / sqrt(x)` from 0 to `b`; 3 `k x^2 e^(-ax)` and `k x e^(-a x^2)` from 0 to infinity, `k / (x^2 + a^2)` over a half line or the whole line (a multiple of pi) | 2 | Numeric (the multiple of pi is a plain answer) |
| `linear_programming.rhm` | 1 the greatest value of `p x + q y` over a region given by its corners; 2 the greatest value under `x + y <= s`, `x <= a`, `y <= b`, and under `x + 2y <= c`, `2x + y <= d`; 3 the greatest value under two constraints with other slopes, the corner at which it is taken, the least value over the region above two lines | 2 | Numeric (a point answer carries the Point context) |
| `graph_algorithms.rhm` | 1 a minimum spanning tree of a weighted cycle, the edges an Euler circuit still needs from a list of degrees; 2 a shortest path and a minimum spanning tree in a weighted graph on four vertices with every edge; 3 a shortest path in a weighted graph on five vertices with seven edges, the number of spanning trees of a graph on four vertices | 2 | Numeric |
| `orthogonality.rhm` | 1 the component of one vector along another, the entry that makes two vectors orthogonal; 2 the projection of one vector onto another, the part of a vector orthogonal to another; 3 the second vector of a Gram-Schmidt process, the projection of a vector onto a plane, the matrix of the projection onto a line | 2 | Numeric / Vector / Matrix |
| `counting_principles.rhm` | 1 the size of a union of two sets, the pigeonhole principle; 2 the numbers up to `N` divisible by one of two numbers, the size of a union of three sets, the solutions of `x_1 + ... + x_k = n` in non-negative whole numbers; 3 the numbers up to `N` divisible by none of three primes, the solutions of `x_1 + x_2 + x_3 = n` with an upper limit on each, letters in envelopes with none, exactly one or at least one in its own | 2 | Numeric |
| `random_variables.rhm` | 1 `E(aX + b)` from `E(X)`, the mean of a binomial variable, a probability of a uniform variable, the expected number of attempts up to the first success; 2 `Var(aX + b)` from `Var(X)`, a variance from `E(X)` and `E(X^2)`, the variance of a binomial variable, the variance of `aX + bY` or `aX - bY` for independent `X` and `Y`, the probability that the first success comes at a given attempt; 3 a density `c x^n` on `[0, b]`: its constant, a probability, its mean and its variance; the covariance of two variables that take the values 0 and 1 | 2 | Numeric |
| `laplace_transform.rhm` | 1 the transform of `k t^n`, of `k e^(at)`; 2 the transform of `k sin(bt)` or `k cos(bt)`, of `p + q t + k e^(at)`, the inverse of `c / s^n` and of `k / (s - a)`; 3 the transform of `k t^n e^(at)`, of `e^(at) sin(bt)` or `e^(at) cos(bt)`, the inverse of `(p s + q) / ((s - a)(s - b))`, shown multiplied out, and of `(p s + q) / (s^2 + b^2)` | 2 | Numeric (answers in `s` and `t`) |
| `automata.rhm` | 1 the state a three-state automaton reaches on a word of four letters, the number of words of a length (or up to a length) over an alphabet; 2 the number of words of length 3 an automaton accepts, the words with no two `a`s next to each other, the least number of states for counting `a`s and `b`s modulo two numbers, and for the words that contain a given word; 3 the number of words of length 4 or 5 an automaton accepts, the words with two `a`s next to each other somewhere, the least number of states for the words with a given letter in a given place from the end | 2 | Numeric |
| `power_series.rhm` | 1 the radius of convergence of a geometric series in `p (x - c) / q`, the interval of convergence of a geometric series; 2 the radius of a series in `(p x + q)^n / r^n` with a power of `n` in front, the radius of a series in even powers, the interval of convergence of the series of `(x - c)^n / (n r^n)`; 3 an interval of convergence with `(-1)^n`, with `n^2` or `sqrt(n)` below the line or `n` above it, the radius of a series with `(2n)!` and `(n!)^2`, the sum of `n p^n / q^n` | 2 | Numeric / Interval |
| `optimization.rhm` | 1 `D = f_xx f_yy - f_xy^2` of a quadratic, the least or greatest value of a quadratic with no term in `x y`; 2 the least or greatest value of a quadratic with a term in `x y`, the greatest value of `x y` under `p x + q y = c`, the least value of `x^2 + y^2` on a line; 3 the greatest or least value of `a x + b y` on a circle, the local extreme value of `x^3 + y^3 - 3k x y + c`, the greatest value of `x y z` under `p x + q y + r z = c` | 2 | Numeric |
| `linear_transformations.rhm` | 1 the image of a vector, the matrix from the images of `(1, 0)` and `(0, 1)`; 2 the matrix of one transformation after another, the area of the image of a region, the dimension of the kernel or of the image of a transformation of space, the vector sent to a given one; 3 the matrix from the images of two other vectors, the matrix in another basis, the matrix of a reflection in a line | 2 | Numeric / Vector / Matrix |
| `fourier_series.rhm` | 1 `b_n` of `k x` on `(-pi, pi)`, `a_0` of a step; 2 `b_n` of a square wave, `a_0` or `a_n` of `k x^2`, the value of the series at a jump; 3 `a_n` of `k |x|`, `a_0`, `a_n` or `b_n` of `k x` on `(0, pi)` and 0 on `(-pi, 0)`, `b_n` of `k x` on an interval from `-L` to `L` | 2 | Numeric (plain answers) |
| `integral_applications.rhm` | 1 the volume of a solid of revolution by discs, the work done in stretching a spring; 2 a volume by washers, a volume by shells, the length of a curve; 3 the area of a surface of revolution, the centroid of the region under `c x^n`, the work done in pumping a cylindrical tank empty | 2 | Numeric (multiples of pi are plain answers; a centroid carries the Point context) |
| `parametric_polar.rhm` | 1 the slope of a parametric curve at a point, a point in polar coordinates in Cartesian ones (two blanks); 2 the tangent line to a parametric curve, the area of a petal of a rose, the area inside a cardioid or a circle through the pole; 3 the second derivative of a parametric curve, the length of a parametric curve, the area inside `r = 2b cos(theta)` and outside `r = b` | 2 | Numeric (plain answers) |
| `hypothesis_testing.rhm` | 1 the `z` statistic for a mean, the degrees of freedom of a test; 2 the `t` statistic for a mean, a 95% confidence interval for a mean (two blanks), the `z` statistic for a proportion; 3 the chi-square statistic for a die, the chi-square statistic of a two-by-two table, the `z` statistic for the difference of two means | 2 | Numeric |
| `group_theory.rhm` | 1 the order of `k` in `Z_n`, the order of a product of disjoint cycles; 2 the order of `(a, b)` in `Z_m x Z_n`, the number of elements of order `d` in `Z_n`, the order of a unit modulo a prime; 3 the number of generators of `Z_n`, the index of the subgroup generated by `(a, b)` in `Z_m x Z_n`, the number of primitive roots of a prime | 2 | Numeric |
| `conic_sections.rhm` | 1 the eccentricity of an ellipse, the focus of a parabola; 2 a focus of an ellipse, the slope of an asymptote of a hyperbola, the eccentricity of a hyperbola; 3 the centre and the length of the major axis of an ellipse given expanded (two blanks), the parabola with a given focus and directrix, the length of a latus rectum | 2 | Numeric (a focus or a centre carries the Point context) |
| `normal_distribution.rhm` | 1 the `z` score of a value, the probability above a value; 2 the probability within `z` standard deviations of the mean, between two values on one side of the mean, the value with a given share of the distribution below it; 3 the probability between two values on opposite sides of the mean, that the mean of a sample is above a value, that one normal variable is below another | 2 | Numeric |
| `graph_coloring.rhm` | 1 the colourings of a tree and of a complete graph with `k` colours; 2 the colourings of a cycle and of a complete bipartite graph `K_{2,n}`, the chromatic number of a cycle, a wheel, a complete graph with some disjoint edges removed, or two cycles that share a vertex; 3 the colourings of a wheel, of two cycles that share a vertex, of two cycles that share an edge | 2 | Numeric |
| `vector_spaces.rhm` | 1 the coordinates of a vector of the plane relative to a basis, the dimension of a standard space, the dimension of a sum of subspaces; 2 the entry that makes three vectors dependent, the coordinates of a polynomial relative to `1`, `x - r`, `(x - r)^2`; 3 the coordinates of a vector of space relative to a basis, the matrix that changes coordinates from one basis to another, the dimension of the intersection of two subspaces of `R^4` | 2 | Numeric / Vector / Matrix |
| `integral_coordinates.rhm` | 1 a triple integral of a monomial over a box, the integral of a power of the distance from the origin over a disc; 2 the same over a ring, the integral of `x`, `y`, `x y` or `x^2` over a quarter of a disc, the volume under a paraboloid or a cone; 3 the integral of a power of the distance from the origin over a ball or between two spheres, of `z` over half a ball, and of `x^2 + y^2`, `z` or their product over a cylinder | 2 | Numeric (plain answers) |
| `integration_techniques.rhm` | 1 `k sin^2(mx)` or `k cos^2(mx)` over a multiple of a quarter period, `k / (x^2 + a^2)` from 0 to `a`, `k / sqrt(a^2 - x^2)` from 0 to `a / 2`; 2 by parts: `k x e^(ax)`, `k x^n ln x`, `k x sin(mx)` or `k x cos(mx)`, and `k sin^a(x) cos^b(x)` with an odd power; 3 `k sin^n(x)` or `k cos^n(x)` by the reduction formula, a trigonometric substitution, `k x^2 e^(ax)` by parts twice, `k / ((x + a)(x + b))` by partial fractions | 2 | Numeric (fractions and multiples of pi are plain answers) |
| `nonhomogeneous_ode.rhm` | 1 a particular solution of `y'' + p y' + q y = c e^(kx)`, of `y'' + q y = c sin(kx)` or `c cos(kx)`; 2 of `y'' + p y' + q y = m x + n`, of the same with `c e^(rx)` in resonance, and `y' + a y = c e^(kx)` with an initial value; 3 of `y'' + p y' + q y = alpha cos(kx) + beta sin(kx)`, and initial value problems of the second order with a constant or an exponential on the right | 2 | Numeric |
| `indeterminate_limits.rhm` | 1 `(x^m - 1) / (x^n - 1)` at 1, `ln(1 + a x) / (b x)` at 0; 2 `(a^x - b^x) / x` at 0, a quotient over `x^2` at 0 from `e^(ax)`, `cos(ax)` or `ln(1 + ax)`, `x f(a / x)` at infinity; 3 `(1 + a / x)^(b x)` at infinity and `(1 + a x)^(b / x)` at 0, a difference of square roots at infinity, a quotient over `x^3` at 0 from `sin(ax)` and `tan(ax)` | 2 | Numeric |
| `financial_maths.rhm` | 1 simple interest, the amount under compound interest; 2 the present value of a later amount, the effective rate of a nominal rate compounded twice a year, the value after depreciation; 3 the future value of yearly deposits, the present value of yearly payments, the yearly payment that repays a loan | 2 | Numeric |
| `diophantine.rhm` | 1 how many `c` up to `N` make `a x + b y = c` solvable, the value of a continued fraction; 2 the next solution after a given one, the `x` between 0 and `b` of a solution, the largest amount two stamps cannot make and the number of such amounts, a partial quotient of a fraction; 3 the number of ways to make an amount from two stamps, the smallest and the second smallest solution of a Pell equation | 2 | Numeric (a solution carries the Point context) |
| `related_rates.rhm` | 1 the rate of an area or a volume from the rate of a radius or a side, the tangent-line estimate of a square root or a cube root; 2 a ladder sliding down a wall, the radius of a balloon filled at a given rate, the distance between two travellers; 3 the depth of water poured into a cone, the shadow of a walker under a lamp: its length and its tip | 2 | Numeric (plain answers) |
| `matrix_powers.rhm` | 1 the eigenvalues of a power, an inverse or a shift of a matrix, the determinant or the trace of a matrix or of its square from its eigenvalues; 2 a power of a matrix that can be diagonalised, the trace of a power; 3 a power or the inverse as a combination of the matrix and the identity, a power of a matrix with one eigenvalue, a power applied to a combination of eigenvectors | 2 | Interval / Numeric / Matrix / Vector |
| `triangles.rhm` | 1 the area from two sides and the angle between them, the cosine of an angle from the three sides; 2 a third side by the law of cosines, a side by the law of sines, the area by Heron's formula; 3 the circumradius, the inradius or an altitude of a triangle with whole sides, the number of triangles with two given sides and an angle of 30 degrees | 2 | Numeric (plain answers) |
| `polynomial_roots.rhm` | 1 the remainder on division by `x - a`, the sum or the product of the roots of a quadratic; 2 the quotient of a cubic by `x - a`, the sum, the sum of the products in pairs or the product of the roots of a cubic, the third root of a cubic from the other two; 3 the sum of the squares or of the reciprocals of the roots of a cubic, the coefficient that makes `x - a` a factor, the cubic with three given roots and a given leading coefficient | 2 | Numeric |
| `solid_geometry.rhm` | 1 the volume, the surface or the diagonal of a box, the volume, the curved surface or the whole surface of a cylinder; 2 the volume, the curved surface or the whole surface of a cone, the volume or the surface of a sphere, the volume or the surface of a pyramid on a square base; 3 the volume or the surface of a similar solid, the volume of a frustum of a cone, a cylinder with half a sphere on it, the height of the cylinder a sphere is recast into | 2 | Numeric (multiples of pi are plain answers) |
| `sequence_limits.rhm` | 1 the limit of `a_{n+1} = r a_n + b`, of a quotient of sums of two powers; 2 of `a_{n+1} = sqrt(k + c a_n)`, of `a_{n+1} = (a_n + k / a_n) / 2`, of `a_{n+1} = p + q / a_n`; 3 of `a_{n+2} = w a_{n+1} + (1 - w) a_n`, of the ratio `a_{n+1} / a_n` for `a_{n+2} = p a_{n+1} + q a_n`, of a quotient of powers with shifted exponents | 2 | Numeric |
| `circles.rhm` | 1 the length of an arc or the area of a sector, the area of a circle from its circumference or the other way; 2 a chord from its distance from the centre or the other way, a tangent from a point outside, the angle at the circumference or at the centre, the opposite angle of a quadrilateral in a circle; 3 two chords that cross, a tangent and a secant from one point, the area of a segment, the area between two circles with one centre | 2 | Numeric (multiples of pi and the segment are plain answers) |
| `surds.rhm` | 1 a square taken out of a root, a sum of two roots; 2 a product of two expressions `a + b sqrt(c)`, the square of one, a root cleared from a denominator of one term; 3 a denominator `a + b sqrt(c)` cleared, the square root of `s + 2 sqrt(t)`, an equation `sqrt(a x + b) = x + c` | 2 | Numeric (point answers) |
| `quadratic_forms.rhm` | 1 the determinant of the matrix of a form, the value `x^T A x`; 2 the largest or smallest value on the unit circle, the number of positive eigenvalues, the largest whole cross coefficient for which a form is positive definite; 3 the coefficient left when the square is completed, the largest or smallest value on a circle `x^2 + y^2 = N`, the area of an ellipse | 2 | Numeric (the area is a plain answer) |
| `algorithm_analysis.rhm` | 1 two nested loops, the mean number of comparisons of linear search, a loop with a step; 2 a loop that halves, the worst case of binary search, the value of `T(n) = a T(n/2) + f(n)` at 8 or 16; 3 the exponent of the master theorem, three nested loops, an outer loop that doubles | 2 | Numeric |
| `coding_theory.rhm` | 1 the Hamming distance between two words, a parity bit, the errors a code detects or corrects; 2 the minimum distance of three codewords, the check digit of an ISBN-10, the number of words within distance 1 or 2 of a word; 3 the sphere-packing bound, the wrong bit of a word of the Hamming code of length 7, the minimum distance of a linear code with two generators | 2 | Numeric |
| `game_theory.rhm` | 1 what the row or the column player can be sure of with one row or column, the value of a game with a saddle point; 2 the row player's or the column player's mixed strategy or the value of a 2 by 2 game, the expected payoff of two mixed strategies; 3 the value of a 3 by 3 game after dominance, the value or the row player's strategy of a game with two rows and three columns | 2 | Numeric |
| `hyperbolic.rhm` | 1 the value of sinh, cosh or tanh at a logarithm, cosh from sinh or sinh from cosh; 2 an inverse function written as a logarithm, `cosh 2x` or `sinh 2x` from `sinh x`, an equation in `cosh x` and `sinh x`; 3 a derivative at a logarithm, an integral from 0 to a logarithm, the length of a catenary | 2 | Numeric (plain answers) |
| `information_theory.rhm` | 1 the information of two independent events, the length of a fixed-length code; 2 the entropy of a source, the bits of a Huffman code for four symbols, the codewords a prefix code still has room for; 3 the entropy of a choice in two steps, the mean length of a Shannon code, what a Huffman code saves over a fixed-length code | 2 | Numeric (plain answers) |
| `rings_fields.rhm` | 1 the units or the zero divisors of `Z_n`, the characteristic of `Z_m x Z_n`, the sum or the intersection of two ideals of `Z`; 2 the solutions of `x^2 = 1` in `Z_n`, the remainder of a cubic divided by `x - r` or `x + r` over `Z_p`, the nilpotent elements of `Z_n`; 3 a product or an inverse in a field of `p^2` elements, a coefficient of `(x + a)^n` over `Z_p` | 2 | Numeric (point answers) |
| `polygons.rhm` | 1 the sum of the interior angles, the interior or exterior angle of a regular polygon, the number of diagonals; 2 the number of sides from the interior angle or from the ratio of the interior to the exterior angle, the area of a similar polygon, the crossings of the diagonals; 3 the area of a quadrilateral from its corners, the area of a regular hexagon or octagon, Pick's theorem for the area or for the points inside | 2 | Numeric (the areas of regular polygons are plain answers) |
| `kinematics.rhm` | 1 the velocity after a time, the distance covered, the mean speed of a journey in two parts; 2 the distance to stop, the velocity or the acceleration from the position, the greatest height or the time of flight of a stone thrown straight up; 3 the distance travelled when the motion turns round, a stone thrown horizontally, a journey in three stages, one car catching another | 2 | Numeric |
| `cryptography.rhm` | 1 a letter put through a Caesar cipher either way, the key of a Caesar cipher, a one-time pad on eight bits; 2 a letter put through an affine cipher either way, the number of keys of an affine cipher, a letter of a Vigenère cipher; 3 the shared key of a Diffie-Hellman exchange, the key of an affine cipher from two letters, a pair of letters of a Hill cipher decrypted | 2 | Numeric (point answers; the bits are an `exactly` answer) |
| `functions.rhm` | 1 the value of one function after another, the inverse of a linear function at a number, the fixed point of a linear function; 2 the inverse of `(a x + b) / (x - c)` at a number, the least value of a quadratic on an interval, the turning point of a graph stretched and moved, a function given by two rules; 3 the inverse of a composite at a number, the inverse of a quadratic on half its domain, the end of the domain of a composite, the number that `f` takes to `k` in two steps | 2 | Numeric (point answers) |
| `forces.rhm` | 1 the acceleration that two opposite forces give, the tension in a cable that raises or lowers a load, the resultant of two forces at right angles; 2 the force that holds a block on a smooth slope or the reaction of the slope, the acceleration of a box on a rough floor, the acceleration or the tension of a block on a table joined to one that hangs, the place of a load that balances a plank; 3 the acceleration or the tension of two blocks hung over a pulley, the acceleration of a block down a rough slope, the acceleration of a box pulled by a force that points upward, the force on a support of a loaded beam | 2 | Numeric |
| `work_energy.rhm` | 1 the work of a force at an angle, a kinetic energy, the speed a force gives in a time, the power of a crane; 2 the distance to stop under friction, the speed of two trucks that couple, the impulse of a wall on a ball, the height of a bounce, the energy lost on a slide; 3 the energy lost when two trucks couple, the velocity of either ball after a collision without loss, the acceleration of a car from its power, the speed of a block thrown off by a spring | 2 | Numeric |
| `machine_numbers.rhm` | 1 the number eight bits stand for in two's complement, the largest or the smallest number a word keeps, a bitwise AND or OR; 2 the eight bits of a negative number, a sum that does not fit, an arithmetic shift to the right, a field cut out by a shift and a mask; 3 the number a small floating-point word stands for, the gap from a power of 2 to the next floating-point number, four hexadecimal digits in two's complement | 2 | Numeric (the bits are an `exactly` answer) |
| `partitions.rhm` | 1 a number as a sum of exactly or at most two or three numbers, the same with the order counted, the number of partitions; 2 students split into two, three or four groups, a Catalan number, partitions into different or into odd numbers; 3 players split into equal teams, the ballot problem, books put into boxes that look the same, partitions with largest part 2 or 3 | 2 | Numeric |
| `proportion.rhm` | 1 a price raised or lowered by a percentage, a share of a sum divided in a ratio, a rise or a fall as a percentage; 2 the price before a rise or a fall, two changes one after the other, the days more or fewer workers take, the strength of a mixture; 3 a share from two ratios, the time two pipes take together, the amount to add for a given strength, a selling price from a margin | 2 | Numeric |
| `inverse_trig.rhm` | 1 a principal value of the arcsine, the arccosine or the arctangent, a trigonometric function of an inverse one; 2 an angle brought back into the range of the inverse function, a double angle, the slope of the graph of `arctan(kx)`, of the arcsine or of the arccosine, the tangent of a sum or a difference of two arctangents; 3 the tangent of half an angle, the sine or the cosine of a sum of two angles, an integral that gives an arctangent, an integral that gives an arcsine | 2 | Numeric (multiples of pi are plain answers) |
| `discrete_distributions.rhm` | 1 the mean of a Poisson count in a period, its standard deviation, the mean number of marked items in a sample taken without putting back, the mean wait for the k-th success; 2 the probability of exactly k marked items, of exactly k events, of no event in a period, of the k-th success at the n-th trial; 3 the probability of at least two events, the Poisson approximation to a binomial count, at least one marked item, two Poisson counts with a known total, the variance of the number of marked items | 2 | Numeric (answers with `e` are formulas) |
| `transformations.rhm` | 1 the image of a point under a translation, a reflection in a line parallel to an axis, a quarter or a half turn about the origin, the area of an enlarged figure; 2 a reflection in a diagonal line, a turn about a point, an enlargement from a centre, two reflections in parallel lines or in lines at right angles; 3 the centre of an enlargement, the centre of a quarter turn, a reflection in a line of slope 2 or 3, the point that a turn and a shift leave in place | 2 | Numeric (point answers) |
| `binary_trees.rhm` | 1 the nodes or the leaves of a perfect tree, the position of a child or of the parent in a heap, the leaves or the nodes of a tree whose nodes have two children or none, the leaves of a heap; 2 the least height for a number of nodes, the keys on the lowest level of a heap, the key that a walk visits at a given step, the keys that a search in a binary search tree looks at, the place at which a key added to a heap comes to rest; 3 the parent of a key in a binary search tree, the height of the tree, the cost of searching for every key, the place at which the last key comes to rest when the largest is taken from a heap, the fewest nodes or the greatest height of a balanced tree | 2 | Numeric |
| `network_flows.rhm` | 1 the flow in a pipe at a junction, the most that a path carries, the capacity of a cut; 2 the capacity of a cut with an arc that leads back, the greatest flow in a small network, the length of a project, the earliest start of an activity; 3 the greatest flow in a larger network, the gain along a path that goes against an arc, the total float of an activity, its latest start | 2 | Numeric |
| `ode_systems.rhm` | 1 the velocity at a point, the slope of the path at a point, the point reached at time `ln 2` when the two equations do not touch; 2 the point at which a system is at rest, the constants of a solution from its start, a path through a point, the point at which prey and predators stay constant; 3 the point reached at time `ln 2` in a linear system, the limit of `y / x` in the long run, the period of a system that turns, the value of `y` at time `ln 2` when the first equation feeds the second | 2 | Numeric (point answers; the period is a plain answer) |
| `sorting.rhm` | 1 the numbers that insertion sort moves for one number, the place of the pivot after a split, the number at a position after one pass of bubble sort; 2 the exchanges that bubble sort makes, the list when insertion sort has done four numbers, the comparisons of a merge, the positions that binary search looks at; 3 the list after two steps of selection sort, the passes of bubble sort, the comparisons of quicksort, the list after two passes of bubble sort | 2 | Numeric |
| `quadratic_residues.rhm` | 1 the other solution of `x^2 = a` modulo a prime, the Legendre symbol of a product of powers, the number of squares modulo a prime; 2 the smaller square root, the squares in a list of five numbers, the primes of a list for which -1 or 2 is a square, a symbol by the law of reciprocity, the value of Euler's criterion; 3 the smaller solution of a quadratic congruence, the number of square roots of 1 modulo a composite number, a square root as a power | 2 | Numeric |
| `generating_functions.rhm` | 1 the coefficient of `x^n` in `1 / (1 - a x)`, in `1 / (1 - x)^k`, in `x^j / (1 - x)^2`, in `e^(a x)`; 2 in `1 / ((1 - a x)(1 - b x))`, in `(1 + x + ... + x^m)^2`, in `1 / ((1 - x)(1 - x^c))`, in `1 / (1 - a x)^2`; 3 in `1 / ((1 - x)(1 - x^2)(1 - x^5))`, in a fraction with a quadratic underneath, in `(1 + x + ... + x^m)^3` | 2 | Numeric |
| `circuits.rhm` | 1 a voltage, a current or a resistance by Ohm's law, two resistors in series or in parallel, the power of a resistor; 2 a voltage shared by two resistors, a current shared by two, a resistor in series with two in parallel, a battery with an internal resistance, two capacitors, the cost of energy; 3 two batteries that feed one resistor, the power in a load, a balanced bridge, the power in one branch | 2 | Numeric |
| `oscillations.rhm` | 1 an angular speed from turns in a time, the acceleration towards the centre from a speed or an angular speed, the time of one turn; 2 the period of a block on a spring, the time of some swings of a pendulum, the greatest speed or acceleration of a simple harmonic motion, the greatest speed on a flat bend, a period after a change, the energy of a stretched spring; 3 the tension in a string at the lowest or the highest point of a vertical circle, the speed at a displacement, the time from one place to another in a simple harmonic motion | 2 | Numeric (multiples of pi are plain answers) |
| `dynamic_programming.rhm` | 1 the shortest routes across a grid, the ways to climb a staircase, the routes through a crossing; 2 the routes that keep away from a crossing, the greatest sum of a run, the fewest coins, the best path down a triangle; 3 the longest increasing subsequence, the most valuable load of a bag, the cheapest path across a square of costs | 2 | Numeric |
| `stacks_queues.rhm` | 1 the number on top of a stack or at the front of a queue after some operations, the value of a postfix expression with three numbers; 2 the value of a postfix expression with four numbers, the slot of the front item or of the next item of a queue kept in a ring; 3 an unknown number in a postfix expression, the minutes a customer waits in a queue or the minute a customer leaves | 2 | Numeric |
| `hashing.rhm` | 1 the slot of a key, the load factor, the number of slots that five keys use; 2 the slot in which the last key ends up with linear probing, the slots looked at to place it, the longest chain with chaining; 3 the slots looked at to find each of the five keys once, the slots looked at in a search for a key that is not there | 2 | Numeric |
| `lenses.rhm` | 1 the distance of an image from a lens, a focal length from an object and its image, the power of a lens or its focal length from the power; 2 the height of an image, two thin lenses in contact, the image in a concave mirror; 3 the place of an object for an image of a given size, the nearer of the two places of a lens between an object and a screen, the image made by two lenses one behind the other | 2 | Numeric |
| `units.rhm` | 1 a speed in the other unit, an area in a smaller unit, a volume in a smaller unit; 2 a density in the other unit, a flow in cubic metres an hour, the use of fuel the other way round; 3 the true area of a field on a map, the flow of a tap in litres an hour, an acceleration from a speed in kilometres per hour | 2 | Numeric |
| `waves.rhm` | 1 the speed, the frequency or the wavelength of a wave, a speed from a period, the distance of an echo; 2 a note of a string, the lowest note of a pipe, a note from its beats with a tuning fork, a wavelength in glass, the loudness at another distance; 3 the note heard from a moving siren, the speed of sound from two lengths of a tube, the lowest note from two neighbouring notes | 2 | Numeric |
| `gas_laws.rhm` | 1 a volume or a pressure by Boyle's law, a volume or a pressure at another temperature; 2 the pressure of one gas in a mixture, the temperature at which a volume has grown, a volume when pressure and temperature both change; 3 the pressure in two vessels that are joined, the share of a gas that leaves a warmed flask, the volume of a bubble at the surface | 2 | Numeric |
| `heat.rhm` | 1 a temperature on the other scale, the heat that warms a mass or the temperature it reaches, the heat that melts or boils a mass, a latent heat from a measurement; 2 the temperature of mixed water, the time a heater takes, the heat that melts ice and warms the water, the growth of a warmed rail; 3 the temperature a hot block and water reach, the temperature of a drink after its ice has melted, the share of a kettle's energy that goes into the water | 2 | Numeric |
| `fluids.rhm` | 1 a density or the mass of a liquid, the pressure under a crate or the force of a pressure, the pressure that a depth of liquid gives; 2 the pressure under the surface or the depth for a pressure, the force or the rise of the large piston of a press, the pull in a string that holds a stone under water, the share of a floating block that is under the surface, the height of a liquid that balances a column of water; 3 the force of a press from the diameters of its pistons, the density of a stone from its weight in air and in water, the greatest load of a raft | 2 | Numeric |
| `logarithmic_scales.rhm` | 1 the decibels between two sounds or the factor between their powers, the pH of a solution, the octaves between two notes or the note so many octaves up; 2 the level of several machines, the level at another distance, the pH of a diluted solution, the hydrogen ions of two solutions, the distance between two marks of a logarithmic axis, the number halfway between two marks, the brightness of two stars; 3 the number of machines for a level, the hydrogen ions in a volume of a solution, the energy or the movement of two earthquakes, the power that a sound brings | 2 | Numeric |
| `radioactivity.rhm` | 1 the fraction of a sample that is left, the mass that is left, a half-life from two count rates, the protons or the neutrons of a nucleus after an alpha or a beta particle; 2 the time until a part has decayed, an activity at an earlier time, the reading of a counter with a background, the alpha particles of a chain of decays; 3 the beta particles of a chain of decays, the ratio of two substances in one sample, the mass that decays between two times, a count rate at a later time | 2 | Numeric |
| `refraction.rhm` | 1 the speed of light in a material, a refractive index from a speed, the sine of the angle of refraction from air, the depth that a pool seems to have or the depth that it has; 2 a refractive index from two sines, the sine of a critical angle, the sine of the angle of refraction between two materials; 3 the time that light loses in an optical fibre, the depth that the bottom of a tank seems to have when a block of glass lies on it, the sine of the angle of refraction from two speeds of light | 2 | Numeric |
| `electromagnetism.rhm` | 1 the force on a wire across a magnetic field, the voltage or the turns of a transformer, the voltage across a moving rod; 2 the current of a transformer, the voltage of a coil whose flux changes, the current that a moving rod drives, the force on a wire at an angle to a field; 3 the current of a transformer that is not wholly efficient, the power lost in a cable, the force that keeps a rod moving | 2 | Numeric |
| `solutions.rhm` | 1 the concentration of a solution or the amount of substance in it, the amount of substance in a mass or the mass of an amount; 2 the concentration of a diluted solution, the water to add for a concentration, the mass that makes a solution, the concentration of two solutions that are mixed; 3 the concentration found by a titration, a solution diluted again and again, the concentration from the mass dissolved | 2 | Numeric |
| `projectiles.rhm` | 1 a part of the velocity of a launch, the time to the top, the greatest height, the speed at the top; 2 the time of the whole flight, how far the ball goes, its height at a given time; 3 the time or the distance to the ground below a cliff, the height at which the ball hits a wall | 2 | Numeric |
| `electrostatics.rhm` | 1 the force between two charges, the field of a charge, a field from the force on a charge; 2 the force when two charges move apart or closer, the potential of a charge, the field between two plates or the force it puts on a charge; 3 the net force on a charge between two others, the point where the field of two charges is zero, the speed a charge gains across a voltage | 2 | Numeric |
| `stoichiometry.rhm` | 1 the molar mass of a compound, the moles of a substance from the moles of another, the volume of a gas from its moles or its moles from its volume; 2 the mass of a product from the mass of a reactant, the volume of a gas made from a mass, the percentage yield; 3 the mass of product from the reactant that runs out or the mass of the other reactant left over, the mass made at a given yield | 2 | Numeric |
| `clock_calendar.rhm` | 1 the minutes between two times of one day, the angle that a hand of a clock turns through; 2 the minutes from one day to the next, the days between two dates, how far a clock is out after some days, the leap years in a stretch of years; 3 the angle between the hands of a clock, the time of a flight between two cities, the day of the week of a later date | 2 | Numeric |
| `moments.rhm` | 1 the moment of a force, the distance or the mass of a load that balances another one; 2 a load that balances two others, the force of a support of a light beam, the moment of a force at an angle, the centre of mass of two loads; 3 the force of a support of a heavy beam, the load that keeps a heavy beam level on a pivot, the centre of mass of two rectangles | 2 | Numeric |
| `trig_identities.rhm` | 1 cos 2x from cos x or sin x, the largest value of a sin x + b cos x, a sum or difference formula read from right to left; 2 sin 2x from sin x + cos x or sin x - cos x, the square of the sine or cosine of half an angle, cos A cos B or sin A sin B from cos(A + B) and cos(A - B), tan 2x from tan x; 3 sin 3x or cos 3x, the sum of the fourth or of the sixth powers, sin x or cos x from tan(x/2) | 2 | Numeric |
| `memory_systems.rhm` | 1 the average time of an access, the bits of an address, the blocks of a cache; 2 the bits of the tag or of the index, the cache block of an address, a physical address from a virtual one; 3 the misses or the hits of a direct-mapped cache, the page faults with three frames, the average time with two caches | 2 | Numeric |
| `circular_motion.rhm` | 1 the speed of a point of a wheel, the acceleration on a bend, a force of gravitation at another distance; 2 the force that keeps a car on a bend, the greatest speed of a ball on a string, gravity on another planet or above the ground; 3 the pull of a string at the lowest or highest point of a circle, the push of the road at the top of a hill, the period of a second moon, the point where two forces of gravitation are equal | 2 | Numeric |
| `ip_networks.rhm` | 1 the computers a network has room for, a number of its mask, the networks of one size in a larger one; 2 a number of the first or last address of a network, the longest prefix for so many computers, the prefix after a cut; 3 the addresses left after three networks are cut out, the number of the network an address lies in, the route of a packet | 2 | Numeric |
| `bearings.rhm` | 1 the bearing back, the bearing after a turn, a distance from a map or a length on it; 2 the angle between two bearings, how far north or east a flight leads, the distance after two legs at right angles, an area from a map; 3 the angle at a turn of the way, the bearing home after two equal legs, the distance between two ships | 2 | Numeric |
| `genetics.rhm` | 1 the offspring of a cross of one gene, the share of a base in DNA, the bases that code for a protein; 2 the share of an allele, the offspring of a cross of two genes, the carriers in a population; 3 so many children of a family with a trait, the risk of a child with an ill aunt or uncle, the recombination of two genes | 2 | Numeric |
| `simple_machines.rhm` | 1 the speed of a gear, the force or the rope of a tackle, the force on the crank of a winch, an efficiency; 2 the speed after two pairs of gears, the force of a tackle with an efficiency, the efficiency of a ramp; 3 the force on the crank of a winch with gears, the friction on a ramp, the time to lift a load with a motor and a winch | 2 | Numeric |
| `scheduling.rhm` | 1 the mean wait of three jobs, the share of the time that is of use when a processor is shared, the load of two periodic tasks; 2 the mean wait with the shortest job first or with jobs that come one after the other, the time of a program on several processors; 3 the end of a job when a processor is shared in turns, the least time for a project, the end of the work on two machines | 2 | Numeric |
<!-- --8<-- [end:tables] -->

## The five general types added on this branch

**Factoring** (`factoring.rhm`). The factors come first: primitive linear
factors `ax + b` (gcd 1, `a` in 1..3), squares and cubes of them, and
irreducible quadratics `x^2 + c`. The Polynomial library multiplies them
out; the student sees the expansion and gives the factors. Every factor is
distinct (a bit mask per factor, disjoint across a product), so the
factored form is the complete one. The answer is a product of factors in
WeBWorK's `PolynomialFactors` context, which refuses the expanded form; the
`.pg` file loads `contextPolynomialFactors.pl` for it. The least budget is 1.

```
cost 2   x^2 + x - 12             (x-3)(x+4)
cost 5   x^5 - 3x^4 + 14x^3 - 42x^2 + 49x - 147   (x-3)(x^2+7)^2
```

**Expansion** (`polynomial_expand.rhm`). The same factors read the other
way, with quadratics `ax^2 + bx + c` as well; the answer is the expanded
polynomial. A linear factor appears once in a product; twice is a power.

**Calculus, extended** (`calculus.rhm`). Derivative questions may now use
`ln`, `sqrt`, `tan` and quotients, each on a leaf (1) or a compound (3 plus
the compound), the quotient at 4 plus both sides. `ln` and `sqrt` take a
leaf with a positive coefficient. Integral questions keep to sums,
products, powers, `sin`, `cos` and `exp`, whose reverse is within the
course's methods; the `advanced` attribute switches the rest off for them.
Powers do not nest, and `e^{...}` under a power is bracketed in LaTeX.

**Vector expressions** (`vector_expr.rhm`). Sums, differences and multiples
of `u`, `v`, `w`, asked for as they are (price 0 on top), under a norm (2),
a dot product (2) or a cross product (4). Within one sum each vector
appears once, so nothing cancels; a bracketed multiple starts a new sum,
a multiple is never taken of a multiple, and a sum used as an
operand of a dot or cross product is bracketed.

```
cost 4   ||w - u - v||
cost 7   5(u + 3(w - u)) . (w + v)
```

**Linear equations** (`linear_equation.rhm`). The root is chosen first. The
left side is a tree of sums, bracketed multiples and fractions in `x`,
which is linear, so its slope and intercept are computed alongside it; the
right side is `cx + k` with `c` different from the slope and `k` chosen so
both sides agree at the root. A chain of sums holds at most one number and
two `x` terms, a sum never folds to zero, and a fraction is never taken of
a fraction.

```
cost 2   4(x + 3x) = 17x - 2                              x = 2
cost 8   (5(8 + x) - 5*5(3 + 2x)) / 2 = -(39/2 + 43/2 x)  x = 2
```

## The second batch: logic, linear algebra, and two grammars made scalable

**A whole assignment** (`homework_set.rhm`) asks for no question of its own: it
imports four grammars and declares two `set`s, run with `rhema homework_set.rhm --run homework`;
see `RHEMA_LANGUAGE_EXTENSIONS.md` section 6.

**Logic** (`logic_forms.rhm`) imports both Boolean grammars as modules and asks
three further questions of their laws and expressions: classification
(coded 1, 2, 0 as the evaluation questions code true and false), model
counting, and rewriting without the conditional family, whose answer is a
proposition graded in WeBWorK's Boolean context (`contextBoolean.pl` is
loaded for it; WeBWorK accepts any equivalent proposition, so the form
itself is not enforced).

**Linear algebra** rests on a new value type, `Matrix` (`rhema_matrix.ml`:
exact rational entries, sum, multiple, transpose, product, cofactor
determinant, adjugate inverse, application to a vector, LaTeX and PG
rendering, and `matrix_row_latex` for writing a row as an equation).
`matrix_core.rhm` draws A, B and C once, in a 2 by 2 and a 3 by 3 version,
and the inherited attribute `dim` says which a question uses. The inverse
and the system are built from products of unit triangular matrices, so the
inverse has whole entries and the chosen solution is the only one; the
system places three answer blanks in its prompt.

**Complex numbers** gained scalable modulus and power forms, and
**arithmetic** a fraction leaf in lowest terms.

## The third batch: counting, number theory, series, limits, eigenvalues, inequalities

All six are fixed-form grammars with a default budget of 2, and all six are
built **answer first**: the answer is drawn, and the question is made from
it, so nothing is ever solved and every question has the answer it claims.

- **Counting and probability** (`counting.rhm`) computes its answers with
  the new whole-number builtins `factorial`, `permutations` and `choose`; a
  probability is an exact fraction. The named questions `counting` and
  `probability` ask one family only.
- **Number theory** (`number_theory.rhm`) builds a gcd question from `g m`
  and `g n` with `m`, `n` coprime, a congruence from its solution, and
  computes powers and inverses with `pow_mod` and `mod_inverse`.
- **Series** (`series.rhm`) draws the ratio of a geometric series as a
  fraction `p/q` with `|p| < q`, so the series converges; a telescoping sum
  is a sum of `1/((k+c)(k+c+g))`, whose surviving terms are the answer.
- **Limits** (`limits.rhm`) makes a removable discontinuity by multiplying
  above and below by the same `x - a` and showing both expanded, and scales
  the standard limits of `sin x / x`, `(e^x - 1)/x` and `(1 - cos x)/x^2`.
- **Eigenvalues** (`eigen.rhm`) builds `A = P D P^{-1}` with `P` of
  determinant 1, so `A` has whole entries, its eigenvalues are `D`'s and
  the columns of `P` are eigenvectors. The eigenvalues are graded as a set
  (order does not matter), an eigenvector as any vector parallel to the
  right one.
- **Inequalities** (`inequality.rhm`) chooses the roots, then reads the
  inside or the outside of them, and which ends are closed, from the
  comparison and the sign of the leading coefficient. Its answers use two
  new set values, the rays `set_above(a, closed)` and `set_below(a, closed)`.
  From budget 4 it builds a sign chart from the largest root down: each
  factor reverses the sign or, when squared, keeps it, and an interval is
  written down when its lower end is reached, so the answer comes out in
  its shortest form. A squared factor gives a point left out of an interval
  under `<` and `>`, and a solution on its own, `{r}`, under `<=` and `>=`.

```
cost 2   eigenvalues of [[-20, 21], [-14, 15]]   {-6, 1}
cost 3   |3x - 5| > 1                              (-infinity, 4/3) U (2, infinity)
cost 3   x / (x - 6) <= 0                          [0, 6)
```

The engine gained the builtins above, `gcd`, `lcm` and `number_latex` (a
number in LaTeX, fractions as `\frac`); a polynomial with a negative
leading term is now printed as `-5x^2 + 4x + 9` rather than as a
difference. Each grammar has a test that checks its answers independently:
by brute-force enumeration, by search, by numeric summation or evaluation,
by `det(A - tI) = 0` and `Av = tv`, or by testing points on either side of
every end of the interval.

## The fourth batch: integrals, derivatives at work, exponentials, geometry, differential equations, statistics

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine;
they were later rewritten with local names, `true`/`false` and the point
value (`RHEMA_LANGUAGE_EXTENSIONS.md` section 7), asking the same questions.

- **Definite integrals** (`definite_integral.rhm`) are of polynomials, so
  the antiderivative is known from the numbers that built the integrand and
  the answer is an exact fraction. An area is built from the crossing
  points: `k (x - r1)(x - r2)` encloses `|k| (r2 - r1)^3 / 6` with the axis,
  and a parabola and a line that differ by it enclose the same. Both are
  shown expanded. From budget 4 the integrand is a sum of pieces, each
  integrated between the bounds as it is added; `k |x - m|` is new there,
  integrated on the two sides of `m`. Answers are kept below 1000.
- **Applications of the derivative** (`derivative_applications.rhm`) builds
  a cubic from its critical points `r1 < r2`: the derivative is
  `6k (x - r1)(x - r2)` and the function is
  `2k x^3 - 3k (r1 + r2) x^2 + 6k r1 r2 x + d`, with whole coefficients. The
  critical points are graded as a set, the interval of decrease (or
  increase) as an open interval, and a tangent line as the right-hand side
  of `y = mx + b`. An extreme value on a closed interval is sometimes at an
  end and sometimes at a critical point, depending on how far the ends are.
- **Exponentials and logarithms** (`exponential_log.rhm`) keeps every
  equation to powers of one base. The two hardest forms have a second
  candidate to reject: `log_b(x) + log_b(x - d) = log_b(N)` leads to a
  quadratic whose other root is negative, and `(b^x - b^m)(b^x + c) = 0`,
  shown expanded, has a factor that is never zero. The value of a logarithm
  is a `plain` answer, graded with the logarithm functions switched off, so
  `log(625)/log(5)` is not accepted for log₅(625).
- **Lines and circles** (`analytic_geometry.rhm`) takes a distance from a
  Pythagorean triple, expands a circle from its centre and radius, and
  draws two lines through a chosen point. A point is answered as `(3, -2)`:
  the answer is a point value (`point2`), which WeBWorK grades as a point
  whatever context the question is in. Every form places its blanks in its
  own text with `blank(...)`, so the circle can ask for its centre and its
  radius in two blanks while the other forms have one.
- **Differential equations** (`differential_equation.rhm`) asks initial
  value problems only, so the solution is one function and no constant of
  integration has to be graded. The rate, the equilibrium, or the roots of
  the characteristic equation and the two constants are chosen first; the
  equation and the initial values are read off them. The answer is a
  formula in `x`.
- **Statistics** (`statistics.rhm`) draws a data set in increasing order and
  lists it in a mixed order, so the median and the range are known without
  sorting; a data set for a variance is its mean plus deviations that add
  up to zero; probabilities are whole weights over their total. Variances
  divide by the number of values, and the question says so.

```
cost 3   area between y = x^2 + 10x + 2 and y = 4x - 3      32/3
cost 3   log_2(x) + log_2(x - 7) = log_2(18)                 9
cost 3   y'' - 5y' + 6y = 0, y(0) = -2, y'(0) = -2           2e^{3x} - 4e^{2x}
cost 3   centre of x^2 + y^2 - 16x - 4y - 13 = 0             (8, 2)
```

Each grammar has a test that checks its answers independently: by
numerical integration (Simpson's rule, between crossing points found from
the printed coefficients), by differentiating the printed polynomial
numerically and scanning the interval, by putting the answer back into the
equation and counting the sign changes of "left minus right" over a wide
range (exactly one, so a rejected root is really outside the domain), by
the definitions of midpoint, perpendicular and circle, by differentiating
the answer numerically and putting it into the differential equation, and
by recomputing every summary from the printed data, with a binomial
probability summed over all sequences of outcomes.

## The fifth batch: partial fractions, recurrences, Taylor polynomials, row reduction, bases, trigonometry, partial derivatives

Seven fixed-form grammars with a default budget of 2. They are the first
written for the additions of `RHEMA_LANGUAGE_EXTENSIONS.md` sections 7 and
8, and most could not have been written before them.

- **Partial fractions** (`partial_fractions.rhm`) chooses the constants and
  the factors, adds the fractions up and shows the result; the constants
  are asked for, one blank each, two or three by the form. The
  decomposition is unique, so they are the only answer. From budget 4 the
  decomposition is built term by term, with up to four different factors
  and five constants: adding `A / f` to `N / D` gives `(N f + A D) / (D f)`.
- **Recurrences** (`recurrence.rhm`) asks for a term, or for a solution in
  closed form built from its answer: the roots of the characteristic
  equation and the constants come first, the coefficients and the first
  terms follow. The hardest form has four blanks, `r`, `s`, `A` and `B` of
  `A r^n + B s^n`.
- **Taylor polynomials** (`taylor.rhm`) writes the coefficients from the
  known series as exact fractions. The answer is a polynomial; the function
  itself is a different function and is not accepted in its place. From
  budget 4 the function is a sum or a product of such functions: every part
  carries its series to degree 6, the series are added or multiplied, and
  `polynomial_truncate` cuts the result at the degree asked for.
- **Row reduction** (`row_reduction.rhm`) builds `A = M R` from a reduced
  form `R` and a matrix `M` of determinant 1, so `R` is the reduced form of
  `A`, the pivots of `R` count its rank and its free column gives the null
  space. It uses the matrices of any shape (`matrix_row`, `matrix_stack`).
  From budget 4 the reduced form is built column by column, a pivot column
  or a free one, up to six columns. A null space of dimension two or three
  is one matrix, `matrix_null_space(A)`: its columns are the basis read off
  the reduced form, the solution for each free variable in which it is 1 and
  the others are 0, which is the only such basis.
- **Number bases** (`base_conversion.rhm`) writes a number in another base
  with `base_digits`; an answer in binary or octal is the number with those
  decimal digits (`base_number`), typed as `1011`, and graded with
  `exactly(...)`: WeBWorK's usual tolerance of one part in a thousand would
  accept 10110 for 10100. Hexadecimal is given, never asked for: its digits
  are not a number WeBWorK reads. From budget 4 the question is a sum or
  difference of numbers in several bases, built number by number; questions
  wholly in binary or in octal have a chain of their own, so that they are
  as common as their weight says.
- **Trigonometry** (`trigonometry.rhm`) counts angles in twelfths of π and
  takes its values from `exact_sin`, `exact_cos` and `exact_tan`. An
  equation is built from its two solutions on the interval, asked for as
  the smaller and the larger. Values and angles are `plain` answers:
  `sin(pi/3)` and `asin(1/2)` are not accepted.
- **Partial derivatives** (`partial_derivatives.rhm`) differentiates a
  polynomial in `x` and `y` with respect to either. The file says
  `let pg_variables = "x y"`, so every formula answer is entered in a blank
  that knows both, also a derivative that comes to `6y`. A critical point
  is built from its answer and is a point value. From budget 4 the function
  holds sin, cos and e as well, at most three such terms and no two of a
  kind, and a second derivative may be asked twice in `x` or in `y`.

```
cost 3   (6x^2 + 66x + 182) / ((x + 5)^2 (x + 6)) = A/(x + 5) + B/(x + 5)^2 + C/(x + 6)   4; 2; 2
cost 3   a_0 = 2, a_1 = 10, a_n = 7a_(n-1) - 12a_(n-2);  a_n = A r^n + B s^n              3; 4; -2; 4
cost 3   Taylor polynomial of degree 3 of (2 + 4x) e^(2x)                                 2 + 8x + 12x^2 + 32/3 x^3
cost 3   cos 2x = sqrt(3)/2 on [0, pi)                                                    pi/12; 11pi/12
```

Each grammar has a test that checks its answers independently: the two
sides of a decomposition compared as numbers away from the poles; the
sequence computed term by term against the closed form; `f - T` shown to
vanish faster than `x^n` on both sides of 0; elimination on exact fractions
written apart from the engine's; digits converted one by one; angles and
values recomputed in floating point and an equation's interval scanned for
exactly the two solutions; and difference quotients of the function read
back by a small parser for the LaTeX the engine writes.

## The sixth batch: probability, modular arithmetic, graphs, the binomial theorem, numerical methods, lines and planes

Six fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and two of them declare mistakes.

- **Probability** (`probability.rhm`) counts everything out before it shows
  a probability: two events are the four regions of a Venn diagram, a class
  is the four cells of its table, and a bag is the balls in it. The
  probabilities of one question therefore agree with one another, and every
  answer is an exact fraction. The hardest forms choose one of two bags
  with a die and ask for the colour of the ball drawn, or, the ball being
  red, for the bag (Bayes' rule); the two bags hold red in different
  shares, so the colour says something about the bag. A question in which
  a conditional probability taken the wrong way round comes to the same
  number is not asked. `counting.rhm` and
  `statistics.rhm` ask for probabilities found by counting outcomes and for
  random variables; this grammar asks for the rules that combine events.
- **Modular arithmetic** (`modular_arithmetic.rhm`) goes on from
  `number_theory.rhm`. Euler's function and the number and the sum of the
  divisors are read off a prime factorisation that is chosen first. A
  system of two or three congruences is built from its solution, with
  moduli that are coprime in pairs, so it has exactly one solution below
  their product. An RSA key has two blanks: the private exponent, and a
  message that was chosen and enciphered with the public one, so that
  deciphering gives it back.
- **Graphs** (`graph_theory.rhm`) asks for counts. A list of degrees is
  read off a graph on five vertices that was built edge by edge, so there
  is a graph with those degrees. Walks are counted between two vertices of
  a connected graph on four vertices, given by its adjacency matrix: an
  entry of the matrix squared or cubed. The planar graphs are regular ones
  that exist (the prisms and the antiprisms, the octahedron among them),
  and the number of their faces follows from Euler's formula.
- **The binomial theorem** (`binomial_theorem.rhm`) asks for one
  coefficient: of `(ax + b)^n`, of `(ax + by)^n`, the term independent of
  `x` in `(a x^p + b/x^q)^n`, where `n` is a multiple of `p + q` so that
  there is one, and a coefficient of `(c + dx)(1 + ax)^n`, which has two
  terms to add; the two never cancel, so the coefficient asked for is not
  zero.
- **Numerical methods** (`numerical_methods.rhm`) works a few steps
  exactly: the steps are 1 or one half, nothing is rounded on the way, and
  the answer is an exact fraction or whole number. Newton's method and
  bisection look for a square root. The trapezoidal rule is asked of a quadratic or a cubic and
  Simpson's rule of `c / (x + d)`; in both the estimate is not the
  integral, so integrating gives another number. Euler's method takes two
  steps of one half.
- **Lines and planes** (`lines_planes.rhm`) is geometry in space with whole
  coordinates. A line is drawn through the point where it is to meet the
  plane; the point a perpendicular is dropped from is the foot plus a
  multiple of the normal, and its reflection is the foot minus the same. A
  distance and the cosine of an angle are taken with normals of whole
  length, such as `(1, 2, 2)` and `(2, 3, 6)`, so they are fractions with
  no square root. A point is answered as `(3, -2, 1)`, a point value
  (`point3`).

```
cost 3   bag 1: 5 red, 6 blue; bag 2: 2 red, 5 blue; a die showing 2 or less picks bag 1; the ball is red: P(bag 1)   35/79
cost 3   x = 1 (mod 4), x = 2 (mod 5), x = 1 (mod 7), 0 <= x < 140                                                    57
cost 3   the term independent of x in (x + 2/x^2)^9                                                                   672
cost 3   Simpson's rule with 4 strips for the integral of 6/(x + 2) from -1 to 3                                      146/15
cost 3   the reflection of (0, -5, 2) in the plane x - 3y + 3z = -17                                                  (-4, 7, -10)
```

Each grammar has a test that checks its answers independently, from the
numbers printed in the question: probabilities by counting equally likely
outcomes; Euler's function, divisors and congruences by going through
every number of the range, where a system must have exactly one solution
and a deciphered message must encipher to the cipher shown; a list of
degrees by deciding whether a graph has it, and walks by listing every
sequence of vertices; a coefficient by multiplying the bracket out; a
numerical method by running it as a loop on exact fractions; and a point
or a distance by the definition of what was asked, on the plane and along
the normal.

## The seventh batch: double integrals, implicit differentiation, Markov chains, regression, polar form, relations

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and four of them declare mistakes.

- **Double integrals** (`double_integral.rhm`) integrates a monomial
  `c x^m y^n` or a sum `p x + q y`, so every answer is an exact fraction.
  The cheapest forms are over a rectangle; then the inner limit is `x` or a
  multiple of it; the hardest give the region in words, the triangle cut
  off by the axes and a line or the region between `y = x^2` and `y = k x`,
  and the limits have to be set up first. An integral of `p x + q y` that
  comes to 0 is not asked.
- **Implicit differentiation** (`implicit_differentiation.rhm`) builds a
  curve from one of its points: the point is chosen first, and the constant
  of the equation is what the left side comes to there. It asks for the
  slope of a circle, of `p x^2 + q y^2 = c` and of two curves with a
  product term, for `dy/dt` from `dx/dt` on a circle, for the height at
  which a tangent meets the `y`-axis, and for the second derivative. A
  point where the tangent of a curve with a product term is level or
  upright is not asked, and neither is an equation that only looks like a
  curve: `x^2 + 2xy + y^2 = c` is a pair of lines, and
  `x^3 + y^3 = 3xy - 1` is the line `x + y + 1 = 0` with one point beside
  it. A slope with the wrong sign is carried into the tangent and into the
  second derivative, so those forms list the mistake too.
- **Markov chains** (`markov_chain.rhm`) tells a chain with two states as a
  story: a day is sunny or rainy, and tomorrow depends on today alone. The
  two probabilities are different, so today's weather says something about
  tomorrow's. It asks for a sequence of days, the weather two and three
  days ahead, the long-run share of sunny days and the expected length of a
  run. A chain with three states is given by its matrix, each row three
  numbers of quarters that add up to one, with the reading of rows and
  columns said in the question; a two-step probability that is the entry of
  the matrix itself is not asked, since reading one step off the matrix
  would be marked right. A counter that moves up or down a short line and
  stops at either end is asked for the chance of stopping at the top.
- **Linear regression** (`regression.rhm`) fits the least-squares line of
  `y` on `x`. The data are five points at `x`-values one apart, with
  `y`-values that are a trend and a small whole disturbance on each, so the
  slope is a number of tenths. It asks for the slope from `S_xx`, `S_yy` and
  `S_xy` (the three are possible together: `S_xy^2` is at most
  `S_xx S_yy`), for the intercept, for a residual that was chosen before
  its point, for the slope from the data and from their sums, for a
  prediction beyond the data and for `r^2`, of data that are neither on one
  line nor without a trend, and only where its denominator in lowest terms
  has at most two digits. The two mistakes of a slope question never lead
  to the same number, so a wrong answer says which was made.
- **Complex numbers in polar form** (`complex_polar.rhm`) goes on from
  `complex.rhm`. Angles are counted in twelfths of pi, and only the
  multiples of pi/6 and pi/4 are used. A number given as `a + bi` points in
  one of those directions: its parts are `k` and `k`, or `k sqrt(3)` and
  `k` in either order, with any signs. A power for De Moivre's theorem is
  chosen so that it lands on an axis and the answer is a whole number or a
  whole multiple of `i`; the roots of `z^n = w` are asked by their modulus
  and their two smallest arguments. An argument is asked with its range
  written out, `-pi < theta <= pi`, so that a number on the negative real
  axis has the argument pi and not `-pi`. Every answer is a `plain` answer,
  so `2 cos(pi/3)` is not accepted for 1, nor `atan(1)` for pi/4, and a part
  with a square root is kept in its simplest form, `2 sqrt(2)`.
- **Relations and functions** (`relations.rhm`) counts the relations, the
  functions, the one-to-one and the onto functions between two finite sets,
  and the reflexive and the symmetric relations on one. A relation on
  `{1, 2, 3}` is drawn pair by pair and kept when it has three to six
  pairs; its pairs are listed in order, and its matrix of 0s and 1s does
  the work: the pairs missing from a symmetric relation, the composite of
  two relations (a product) and the transitive closure (a sum of powers). A
  relation that is transitive already is not asked for its closure.

```
cost 3   the integral of -4x - y over the region between y = x^2 and y = 2x                -112/15
cost 3   the tangent to 3x^2 + 2y^2 = 66 at (-4, -3) meets the y-axis at (0, h)            -11
cost 3   a counter on 0..4, up with probability 1/5, starts at 3: P(it stops at 4)          21/85
cost 3   r^2 for the data (2, 3), (3, 3), (4, 7), (5, 9), (6, 9)                           81/92
cost 3   (sqrt(3) - i)^3 as a + bi                                                         0; -8
cost 3   the pairs of the transitive closure of {(1, 2), (2, 3), (3, 3)} on {1, 2, 3}      4
```

Each grammar has a test, written apart from it, that reads the numbers
back from the printed question and finds the answer again in its own way:
a double integral by integrating the polynomial symbolically between
limits it derives itself from the corners or the curves printed; a slope
from the partial derivatives of the equation read term by term, with the
point checked to lie on the curve and a difference quotient along the
curve beside it; a chain by listing every sequence of days or of steps,
the long-run share by solving the balance equation, and the walk by
solving its linear system; a regression line by solving the normal
equations and checking that the residuals add up to 0 and are orthogonal
to `x`, with `r^2` as 1 - SSE/SST; a complex number by multiplying it out
in floating point, with every argument required to be a multiple of
pi/24 inside the range printed and the roots listed in full; and a count
of relations or functions by brute force, every relation, function or
partition written out and tested by the definition. The mistaken answers
are found again from what each mistake says, and must be the ones the
engine reports.

What these tests found was put right in the grammars: a third of the
product curves and a few cubics were straight lines; one matrix question
in ten had the one-step entry as its answer; two mistakes of a regression
question could give the same number, and half of the `r^2` answers had a
denominator of three or four digits; an argument of pi was asked "between
-pi and pi", and the parts of a De Moivre answer were not `plain`.

## The eighth batch: vector calculus, improper integrals, linear programming, graph algorithms, projections, counting principles

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and five of them declare mistakes.

- **Vector calculus** (`vector_calculus.rhm`) makes a field of monomials
  `c x^i y^j z^k`, differentiates it with the engine's `differentiate` and
  puts the point in afterwards, so a gradient or a curl is a vector of
  whole numbers. A direction has whole length, such as `(1, 2, 2)`, so a
  directional derivative has no square root. The work along a straight
  segment is asked of a field that is linear in `x` and `y`, and a
  circulation by Green's theorem round a rectangle with a corner at the
  origin. A question is asked only where the point matters and every part
  of the field takes part: a gradient of a function that is not linear, a
  Laplacian of two terms that each have a square in them, a circulation in
  which both `P` and `Q` contribute; and an answer of 0 is not asked.
- **Improper integrals** (`improper_integral.rhm`) asks only integrals that
  converge: a power of `x` beyond a positive number, an exponential along
  the side on which it decays, a power of `x` times an exponential (by
  parts, or by `u = x^2`), and `k / sqrt(x)` down to 0, where the integrand
  is unbounded and its antiderivative is not. All of these come to a whole
  number or a fraction; `k / (x^2 + a^2)` comes to a multiple of pi and is
  answered so, as a `plain` answer in which `atan` is not accepted.
- **Linear programming** (`linear_programming.rhm`) asks for the greatest
  or least value of `p x + q y` over a region of the first quadrant. A
  region is built from its corner: the point where two slanted lines are
  to cross is chosen first, and each right-hand side is what its left side
  comes to there; one line is flatter than the other, so that point is a
  corner and the lines meet the axes on either side of it. The corner at
  which the value is taken is asked only where one corner alone takes it
  and its coordinates are whole. The mistake of trying the points where a
  line meets an axis outside the region gives a greatest value that is too
  large, a least value that is too small, or a point outside the region.
- **Graph algorithms** (`graph_algorithms.rhm`) goes on from
  `graph_theory.rhm` with weighted graphs. The graphs are small enough to
  be gone through in full: a shortest path is the least of every path
  between its ends, and a minimum spanning tree the least of the sixteen
  spanning trees of four vertices joined in pairs. The number of spanning
  trees of a graph is a determinant (the matrix-tree theorem), and the
  edges an Euler circuit still needs are half the vertices of odd degree,
  read off a list of degrees that a connected graph has.
- **Orthogonality and projections** (`orthogonality.rhm`) goes on from
  `vector.rhm`: the component of a vector along another, the projection
  onto a line and onto a plane through the origin, the part of a vector
  orthogonal to another, one step of the Gram-Schmidt process and the
  matrix of a projection. A vector that is projected onto has whole
  length where its length is divided by, so the mistake of dividing by
  the length once is a vector that can be told from the right one. A
  vector or a matrix answer may have fractions among its entries.
- **Counting principles** (`counting_principles.rhm`) goes on from
  `counting.rhm`: inclusion and exclusion for two and three sets, the
  pigeonhole principle, stars and bars with and without an upper limit,
  and letters put into envelopes with none, exactly one or at least one in
  its own (derangements). The sets of a question are counted out region by
  region before their sizes are shown, so an intersection is never larger
  than a set it lies in; the numbers up to `N` that a number divides are
  the whole part of a quotient.

```
cost 3   the circulation of (x^2, 4x^2) round the rectangle 0 <= x <= 3, 0 <= y <= 1          36
cost 3   the integral of 4/(x^2 + 4) from 0 to infinity                                      pi
cost 3   maximise 5x + 3y under x + 2y <= 8, 3x + y <= 19, x >= 0, y >= 0: where?            (6, 1)
cost 3   the spanning trees of the graph with the edges {1,2}, {1,3}, {2,4}, {3,4}           4
cost 3   Gram-Schmidt on (4, -4, -1) and (1, 2, -1): the second vector                       (15/11, 18/11, -12/11)
cost 3   the solutions of x_1 + x_2 + x_3 = 9 with 0 <= x_i <= 4                             10
```

Each grammar has a test, written apart from it, that reads the numbers
back from the printed question and finds the answer again in its own way:
a field by differentiating its own polynomial term by term, with the work
along a segment as an integral in the parameter and a circulation as four
line integrals along the sides, no theorem used; an improper integral
twice, numerically after a change of variable that brings infinity in, and
exactly by an antiderivative or a reduction formula that refuses an
integral that diverges; a linear programme by intersecting every two
boundary lines, keeping the feasible points and trying each, with a grid
of points inside the region that none may beat; a shortest path by
Dijkstra's algorithm and by listing every path, a spanning tree by
Kruskal's algorithm and by trying every set of edges, and a list of
degrees by finding a connected graph that has it; a projection by the
properties that define it (the answer is along the vector and what is left
is orthogonal to it), not by the formula; and a count by brute force,
every sock, number, solution or permutation written out. The mistaken
answers are found again from what each mistake says.

What these tests found was put right in the grammars: a Laplacian
question whose answer is 0 at every point (`4x^2 y - 4y z^2`), a
divergence that is the same at every point because two parts cancel, and
many vector questions in which the point or one part of the field played
no part; a projection onto a parallel vector, which is the vector itself; a
bounded count with the single solution `(m, m, m)`, and only three
different derangement questions; an example point, `(3, 2)`, that was
sometimes the answer, and a quarter of the points to enter with awkward
fractions; and a multiple of pi in which `atan` was accepted.

## The ninth batch: random variables, Laplace transforms, finite automata, power series, optimisation, linear transformations

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and all six declare mistakes.

- **Random variables** (`random_variables.rhm`) goes on from
  `statistics.rhm`, which reads a mean and a variance off a table of
  probabilities. It asks for the rules: the mean and the variance of
  `aX + b`, a variance from `E(X)` and `E(X^2)`, the variance of
  `aX + bY` and of `aX - bY` for independent variables; for the mean and
  the variance of a binomial variable, the expected number of attempts up
  to a first success and the chance that it comes at a given attempt, and
  a probability of a uniform variable. A density is `c x^n` on the
  interval from 0 to `b`, with the constant that makes its integral 1, so
  its probabilities, its mean and its variance are fractions. A covariance
  is asked of two variables that take the values 0 and 1, from the four
  probabilities of their outcomes.
- **Laplace transforms** (`laplace_transform.rhm`) asks for the transform
  of a power of `t`, of an exponential, of a sine and a cosine, of a sum
  of such functions and of a function multiplied by an exponential (the
  shift), and for the way back. An inverse is built from its answer: the
  constants and the rates of `A e^(at) + B e^(bt)` are chosen first, and
  the fraction shown is what `A / (s - a) + B / (s - b)` adds up to, with
  its denominator multiplied out. A transform is a formula in `s` and an
  inverse a formula in `t`; the file says `let pg_variables = "s t"`, so
  every blank knows both.
- **Finite automata** (`automata.rhm`) shows a deterministic automaton
  with three states over the letters `a` and `b` as a transition table.
  The table is kept when the two letters do different things, neither
  sends every state to the same one, and every state can be reached from
  the first. The moves of a letter are a matrix of 0s and 1s, so the state
  after a word is read off a product of matrices, and the words of a
  length that the automaton accepts are counted by a power of the sum of
  the two; some word is accepted and some is not. The words with no two
  `a`s next to each other are counted the same way, by an automaton with
  two states that is not shown. The least number of states is asked for
  three families of languages in which it is known: the numbers of `a`s
  and `b`s divisible by two numbers, the words that contain a given word,
  and the words with a given letter in place `k` from the end, which need
  `2^k` states.
- **Power series** (`power_series.rhm`) goes on from `series.rhm` and
  `taylor.rhm` with the radius and the interval of convergence. A series
  is made from its radius, so the ratio test ends in a fraction: a
  geometric series in `p (x - c) / q`, a series in `(p x + q)^n / r^n`
  with a power of `n` beside it, a series in even powers whose radius is a
  square root, and a series with `(2n)!` and `(n!)^2`, whose ratio tends
  to 4. Where an interval is asked for, its ends are known from the kind
  of series: with `1/n` or `1/sqrt(n)` one end belongs to it and the other
  does not, and `(-1)^n` changes which; with `1/n^2` both belong, and with
  `n` neither. An interval is an answer in the Interval context, entered
  with round and square brackets.
- **Optimisation** (`optimization.rhm`) goes on from
  `partial_derivatives.rhm`, which asks for a critical point; here the
  value there is asked for. A quadratic is built from its critical point
  and has a second-degree part that is positive or negative definite, so
  that value is the least or the greatest of all. The cubic
  `x^3 + y^3 - 3k x y + c` has a saddle at the origin and one local
  extreme at `(k, k)`. The constrained questions are those a Lagrange
  multiplier solves in closed form: `x y` under `p x + q y = c`,
  `x^2 + y^2` on a line, `a x + b y` on a circle, where `a` and `b` are the
  legs of a right triangle with whole sides, and `x y z` under
  `p x + q y + r z = c`.
- **Linear transformations** (`linear_transformations.rhm`) goes on from
  `matrix_expr.rhm` and `row_reduction.rhm` with what a matrix does: the
  image of a vector, the matrix from the images of the standard basis and
  from the images of two other vectors, the matrix of one transformation
  after another, the area of an image, the dimensions of the kernel and
  the image of a transformation of space, the vector that is sent to a
  given one, the matrix in another basis and the matrix of a reflection.
  What is to be found is chosen first, and the two vectors of a question,
  or of a new basis, are the columns of a matrix of determinant 1, so that
  nothing found has a fraction in it; only a reflection has fractions.

```
cost 3   the density 3/8 x^2 on [0, 2]: Var(X)                                               3/20
cost 3   the function whose Laplace transform is (7s + 3) / (s^2 - 1)                        2e^{-t} + 5e^{t}
cost 3   the least number of states for the words with a in place 5 from the end             32
cost 3   the interval of convergence of the sum of (x - 1)^n / (sqrt(n) 3^n)                 [-2, 4)
cost 3   the local minimum value of x^3 + y^3 - 6xy + 7                                      -1
cost 3   the matrix of the reflection in the line along (3, -4)                              [[-7/25, -24/25], [-24/25, 7/25]]
```

Each grammar has a test, written apart from it, that reads the numbers
back from the printed question and finds the answer again in its own way:
a rule for means and variances on tables of outcomes built to have the
printed mean or variance and transformed outcome by outcome, a binomial
variable trial by trial with no binomial coefficient, a first success by
writing out every sequence of draws, and a density by integrating its own
polynomial; a transform by the integral that defines it, taken numerically
at several values of `s`, and an inverse by putting the answer through the
same integral, which must give the printed fraction back; an automaton by
running the printed table letter by letter on every word, a count of words
by writing them all out, and a least number of states by building a
wasteful automaton, minimising it, and counting the classes of words that
no continuation tells apart; a radius from the growth of the terms read
off the printed series, with each end of an interval decided by how the
terms behave there (not tending to 0, alternating and decreasing, or like
a power of `n`); an extreme value by solving for the critical points and
classifying them, with a grid of points round it that must do worse, and
a constrained one by a search along the line, the circle or the plane,
with the Lagrange condition checked exactly where the search ends; and a
matrix by the property that defines it: it sends the printed vectors to
their printed images, `A b_j` is the combination of the new basis that
its column says, a reflection keeps its line and turns the normal over.
The mistaken answers are found again from what each mistake says.

These tests found no wrong answer and no mistake that gives the right
answer. They found one weak form, put right in the grammar: the rows of a
kernel or image question were drawn apart from one another, so the rank
was 1 in fewer than one question in a hundred and the dimension could be
given without looking; one time in three the second row is now a multiple
of the first.

## The tenth batch: Fourier series, applications of integration, parametric and polar curves, hypothesis tests, groups, conic sections

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and all six declare mistakes.

- **Fourier series** (`fourier_series.rhm`) asks for a coefficient of a
  function on the interval from `-pi` to `pi`, extended with period
  `2 pi`: a straight line, a step, a square wave, a parabola, an absolute
  value and a line on half the interval, and of a line on an interval from
  `-L` to `L`. The convention, `a_0 / 2` for the constant term and `1 / pi`
  in front of each integral, is written in every question. Where a
  coefficient is 0 for every even `n` only an odd `n` is asked for. One
  form asks for the value the series converges to at a jump, at 0 or at
  `pi`, where it is the average of the two sides. The answers are `plain`.
- **Applications of integration** (`integral_applications.rhm`) goes on
  from `definite_integral.rhm` with volumes of solids of revolution by
  discs, washers and shells, the length of a curve, the area of a surface
  of revolution, the work done in stretching a spring and in pumping a
  cylindrical tank empty, and the centroid of a region, a point. A curve
  whose length is asked for is one whose square root comes out, such as
  `y = x^3 / 6 + 1 / (2x)`, and a surface is the parabola `y = sqrt(x)` up
  between two points where `4x + 1` is a square or a cone whose slope is the ratio
  of two sides of a right triangle with whole sides.
- **Parametric and polar curves** (`parametric_polar.rhm`) asks for the
  slope, the tangent line and the second derivative of a curve whose
  coordinates are polynomials in `t`, and for the length of
  `x = k (t^3 - 3t)`, `y = 3k t^2` (moved), whose speed is `3k (t^2 + 1)`.
  In polar coordinates it asks for a point in Cartesian coordinates, in
  two blanks, and for areas: a petal of a rose, a cardioid, a circle
  through the pole, and the region inside `r = 2b cos(theta)` and outside
  `r = b`, which comes to a multiple of `pi` and one of `sqrt(3)`.
- **Hypothesis tests** (`hypothesis_testing.rhm`) asks for the statistic of
  a test, not its decision, which would be read off a table: `z` and `t`
  for a mean, `z` for a proportion and for the difference of two means,
  chi-square for a die and for a two-by-two table, and the degrees of
  freedom of a test; and for a 95% confidence interval for a mean, in two
  blanks. A sample size is a square, so its square root is whole, and the
  standard errors of two means are the legs of a right triangle with whole
  sides, so every statistic is a fraction.
- **Groups** (`group_theory.rhm`) goes on from `number_theory.rhm` and
  `modular_arithmetic.rhm` with orders: of an element of `Z_n`, of a pair
  in `Z_m x Z_n`, of a unit modulo a prime and of a product of disjoint
  cycles; with the number of elements of a given order and of generators
  of `Z_n`, the index of a cyclic subgroup of `Z_m x Z_n`, and the number
  of primitive roots of a prime. The two orders of a pair share a factor,
  so the order of the pair is not their product.
- **Conic sections** (`conic_sections.rhm`) goes on from
  `analytic_geometry.rhm` with ellipses, hyperbolas and parabolas: an
  eccentricity, a focus, the slope of an asymptote, the centre and the
  major axis of an ellipse given expanded, the parabola with a given focus
  and directrix, and the length of a latus rectum. An ellipse whose foci
  are asked for, and a hyperbola whose eccentricity is, are built on a
  right triangle with whole sides, so a focus has whole coordinates. A
  conic may open along either axis, and the question does not say which.

```
cost 3   a_5 of 3x on (0, pi) and 0 on (-pi, 0)                                         -6/(25 pi)
cost 3   the surface swept by y = sqrt(x) from 0 to 12 turned about the x-axis           57 pi
cost 3   the area inside r = 4 cos(theta) and outside r = 2                              4 pi / 3 + 2 sqrt(3)
cost 3   chi-square for a die thrown 96 times: 10, 10, 18, 22, 15, 21                    69/8
cost 3   the index of the subgroup generated by (9, 7) in Z_15 x Z_10                    15
cost 3   the parabola with focus (5, 4) and directrix y = 6                              -x^2/4 + 5x/2 - 5/4
```

Each grammar has a test, written apart from it, that reads the numbers
back from the printed question and finds the answer again in its own way:
a Fourier coefficient by integrating the printed definition numerically,
piece by piece, and the value at a jump both by the two one-sided limits
and by partial sums of the series; a volume, a length, a surface, a
centroid or a work by integrating what the question describes, slice by
slice or layer by layer, with the meeting points of the curves found by a
scan, and a polyline or a pile of frustums beside the integral; a slope
and a second derivative by difference quotients along the curve, a length
by a polyline, and a polar area by integrating `r^2 / 2` between zeros
found by a scan, with the period of the curve found by tracing it; a test
statistic from its definition with exact square roots, and a chi-square
statistic from expected counts worked out from the totals; an order by
adding or multiplying an element to itself until the identity comes back,
a permutation by composing it with itself, and a count by going through
every element; and a focus by the property that defines it, the sum or the
difference of the distances to the points of the curve, or the distance to
the directrix, with an asymptote as `y / x` far out on the curve. The
mistaken answers are found again from what each mistake says.

What these tests found was put right in the grammars: about one curve in
fifty of a slope or a tangent question was part of a straight line, which
needs no calculus; dividing by the observed counts came, in one die
question in a hundred thousand, to the right answer, and in one table in
twenty to within WeBWorK's tolerance of one part in a thousand, so that
mistake is now kept more than 1% away from the answer; the value of the
mistake of taking every element but the identity for a primitive root
counted the identity as well; and
grading in the renderer showed that a multiple of pi worth more than about
1000 accepted an answer off by one, so every such answer is now kept below
1000 (the work of pumping a tank is given in kilojoules). Several forms
of the applications of integration asked fewer than five different
questions, and were widened.

## The eleventh batch: the normal distribution, graph colouring, vector spaces, integrals in other coordinates, techniques of integration, non-homogeneous equations

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and all six declare mistakes.

- **The normal distribution** (`normal_distribution.rhm`) comes between
  `random_variables.rhm` and `hypothesis_testing.rhm`. No table is needed:
  a question gives the values of the standard normal distribution function
  that it uses, to four decimal places, and leaves the standardising, the
  symmetry and the complement to be done. The values of `z` are 0.5, 1,
  1.5, 2 and 2.5 and the standard deviation is even, so every value of the
  variable is whole and every answer is an exact decimal. The question on
  the mean of a sample prints the value of the function for `z / k` as
  well, the one whoever does not divide by `sqrt(n)` would reach for.
- **Graph colouring** (`graph_coloring.rhm`) goes on from `graph_theory.rhm`
  and `graph_algorithms.rhm`. It counts the ways to colour the vertices of
  a graph with `k` colours so that the two ends of every edge differ, for
  families whose count is known in closed form: a tree, a complete graph,
  a cycle, a complete bipartite graph with two vertices on one side, a
  wheel, and two cycles that share a vertex or an edge. An odd cycle with
  two colours has no colouring, and is asked. One form asks for the least
  number of colours that will do: for a cycle, a wheel, a complete graph
  with some edges removed that share no vertex, and two cycles joined at a
  vertex.
- **Vector spaces** (`vector_spaces.rhm`) goes on from `row_reduction.rhm`
  and `linear_transformations.rhm`: coordinates relative to a basis, in the
  plane, in space and for polynomials relative to `1`, `x - r`,
  `(x - r)^2`; the dimension of some standard spaces of polynomials and
  matrices, of a sum and of an intersection of subspaces; the entry that
  makes three vectors dependent; and the matrix that changes coordinates
  from one basis to another. Coordinates are chosen first, and a basis is
  the columns of a matrix of determinant 1. Two subspaces of `R^4` are
  each spanned by two vectors, the second built from the first in one of
  three ways, so that the intersection has dimension 0, 1 or 2.
- **Integrals in other coordinates** (`integral_coordinates.rhm`) goes on
  from `double_integral.rhm`, which integrates in `x` and `y`: a triple
  integral over a box, and integrals that ask for polar, cylindrical or
  spherical coordinates, over a disc, a ring, a quarter of a disc, under a
  paraboloid or a cone, over a ball, a shell between two spheres, half a
  ball and a cylinder. An integrand is a power of the distance from the
  origin or from the axis, or a coordinate, so every integral separates.
- **Techniques of integration** (`integration_techniques.rhm`) goes on from
  `definite_integral.rhm`, whose integrands are polynomials: a half-angle
  formula, an inverse tangent or sine, integration by parts once and
  twice, powers of sine and cosine, a reduction formula, a trigonometric
  substitution, and partial fractions with a logarithm at the end. Every
  integral is definite, so no constant of integration has to be graded.
  An answer with `e` or a logarithm may be entered as it stands, such as
  `2e^3/3 + 1/3` or `5 ln(5/3) / 4`.
- **Non-homogeneous equations** (`nonhomogeneous_ode.rhm`) goes on from
  `differential_equation.rhm`: a particular solution by undetermined
  coefficients, for a right-hand side that is an exponential, a sine or a
  cosine, or a linear function, with and without resonance, and initial
  value problems. A question is built from its answer and names the form
  of the solution asked for, such as `y = A e^(2x)`, so that there is one
  answer. An answer is a formula in `x`.

```
cost 3   X is N(40, 6^2): P(25 < X < 49), with Phi(2.5) = 0.9938 and Phi(1.5) = 0.9332           0.927
cost 3   the colourings with 4 colours of a 4-cycle and a 5-cycle that share an edge              1680
cost 3   the matrix from the basis (1, 3), (-3, -8) to the basis (1, -1), (-2, 3)                 [[9, -25], [4, -11]]
cost 3   the integral of 3 sqrt(x^2 + y^2 + z^2) between the spheres of radius 1 and 3            240 pi
cost 3   the integral of 5 / ((x + 1)(x + 5)) from 0 to 1                                         5 ln(5/3) / 4
cost 3   y'' - 5y' + 6y = -24, y(0) = -2, y'(0) = 3                                               3e^{2x} - e^{3x} - 4
```

Each grammar has a test, written apart from it, that reads the numbers
back from the printed question and finds the answer again in its own way:
a normal probability by integrating the density of the stated
distribution, with every value of the distribution function that a
question prints checked against that integral and the answer required to
be the combination of the printed values that the right working gives; a
number of colourings by building the graph as a list of edges and going
through every assignment of colours, a tree in every shape it can have,
and a chromatic number as the least number of colours with a colouring;
coordinates by solving for them and putting them back, a dimension by
writing a basis out and by the rank of the conditions, and an
intersection of subspaces three ways that must agree; a multiple integral
in Cartesian coordinates, where no factor of a change of variables enters,
with a grid of midpoints beside it; a definite integral by Gaussian
quadrature of the printed integrand, with the two halves of an
integration by parts chosen and checked by the test; and a solution of a
differential equation by putting it back into the equation, exactly with
the test's own derivative and numerically, and by solving the problem
again by elimination. The mistaken answers are found again from what each
mistake says, and every one must be more than 1% away from the right
answer.

What these tests found was put right in the grammars: about one question
in 285 on coordinates in space was one where using the vector's entries as
coefficients gives the coordinates back, and in some the answer was the
vector printed; one paraboloid's volume, 384 pi, was beyond the size at
which WeBWorK tells an answer from its neighbour; the chromatic number of
a complete graph was the number printed in the question and that of a
complete bipartite graph always 2, and both gave way to a complete graph
with some edges removed and two cycles joined at a vertex; a few normal
questions printed a value of 0 or below, and the means now start at 50;
and the reduction formula was asked for the power 2, which the half-angle
formula does at price 1. Four forms of the integration techniques were
widened.

## The twelfth batch: indeterminate limits, financial mathematics, Diophantine equations, related rates, powers of matrices, triangles

Six more fixed-form grammars with a default budget of 2, built answer first
wherever there is something to find. None needed a change to the engine,
and all six declare mistakes.

- **Limits of indeterminate forms** (`indeterminate_limits.rhm`) goes on
  from `limits.rhm` with the limits that l'Hopital's rule, a Taylor
  expansion or a conjugate settles: 0/0 once, twice and three times over,
  0 times infinity, 1 to the power infinity, and infinity minus infinity.
  Every limit is known from the constants in it: the expansions of `e^x`,
  `ln(1 + x)`, `sin x`, `cos x` and `tan x` give the quotients,
  `(1 + a / x)^(b x)` tends to `e^(ab)`, and a difference of square roots
  is multiplied by its conjugate. An answer with `e` or a logarithm may be
  entered as it stands.
- **Financial mathematics** (`financial_maths.rhm`) asks for simple and
  compound interest, a present value, an effective rate, depreciation,
  the future and the present value of a series of equal payments, and the
  yearly payment that repays a loan. A sum of money is always a whole
  number of dollars: where interest is compounded yearly the rates are 5,
  10, 20 and 25 per cent and the terms 2 and 3 years, and every sum starts
  from a multiple of the power of the denominator that the compounding
  divides by, so nothing is rounded.
- **Diophantine equations** (`diophantine.rhm`) goes on from
  `number_theory.rhm`: the equation `a x + b y = c` in whole numbers (for
  which `c` it can be solved, the next solution after a given one, the
  solution with `x` in a range, the number of solutions with neither
  unknown negative, and the amounts two stamps cannot make), the value and
  the partial quotients of a continued fraction, and the smallest
  solutions of Pell's equation. An equation is built from a solution, and
  a fraction from its partial quotients, the last at least 2, so that its
  expansion is the only one. A solution is entered as a point.
- **Related rates** (`related_rates.rhm`) goes on from
  `derivative_applications.rhm` and `implicit_differentiation.rhm`: an
  area or a volume that grows with a radius or a side, a balloon, a ladder
  sliding down a wall, two cyclists moving apart, water poured into a
  cone, and the shadow of a walker under a lamp; and the tangent line used
  to estimate a square root or a cube root. The lengths of a right
  triangle are the sides of a triangle with whole sides, so a rate is a
  fraction, or a fraction times or over pi.
- **Powers of matrices** (`matrix_powers.rhm`) goes on from `eigen.rhm`
  with what eigenvalues say about powers: the eigenvalues, the determinant
  and the trace of a power, an inverse or a shift; a power of a matrix
  `P D P^(-1)` with `P` of determinant 1, and its trace; a power or the
  inverse written as `alpha A + beta I` by the Cayley-Hamilton theorem; a
  power of a matrix with one eigenvalue; and a power applied to a vector
  given as a combination of eigenvectors. The entries of a matrix or a
  vector asked for stay within 900.
- **Triangles** (`triangles.rhm`) goes on from `trigonometry.rhm` with the
  laws of sines and cosines, the area from two sides and an angle and by
  Heron's formula, the circles round and inside a triangle, an altitude,
  and the number of triangles that two sides and an angle of 30 degrees
  allow. The angles are those with exact sines and cosines; a third side
  is whole, from a list of triangles with an angle of 60 or 120 degrees
  such as 3, 8 and 7; and the triangles for Heron's formula have whole
  sides and a whole area, such as 13, 14, 15 with area 84.

```
cost 3   the limit of (sin(3x) - 3x cos(3x)) / (2x^3) at 0                                 9/2
cost 3   a loan of 45500 dollars at 20 per cent, repaid by 3 equal yearly payments         21600
cost 3   the solution of x^2 - 11y^2 = 1 with the second least x                           (199, 60)
cost 3   a cone 9 m high, radius 3 m, filled at 9 m^3 a minute: dh/dt at depth 2 m         81/(4 pi)
cost 3   A^5 v for v = -2u_1 + 3u_2, eigenvalues -2 and -1, u_1 = (1, 2), u_2 = (2, 5)     (58, 113)
cost 3   the circumradius of the triangle with sides 12, 17, 25                            85/6
```

Each grammar has a test, written apart from it, that reads the numbers
back from the printed question and finds the answer again in its own way:
a limit twice, by expanding the printed expression in a series with exact
fractions and by evaluating it at points that close in on the limit, with
l'Hopital's rule done literally and counted; a sum of money by running
the account a year at a time, with a loan carried down to exactly nothing
by an amortisation schedule; a Diophantine equation by trying every pair
in a box, the amounts two stamps make by marking them, a continued
fraction by the test's own whole-part-and-reciprocal loop, and a Pell
equation by searching upwards; a rate by writing the quantity as a
function of time from the geometry and differencing it; a power of a
matrix by multiplying it out, eigenvalues on a matrix built to have them
that is not diagonal, and a combination of the matrix and the identity
entry by entry; and a triangle by drawing it in coordinates and measuring
the side, the area, the circles and the altitude. The mistaken answers
are found again from what each mistake says, and each must be far enough
from the right answer for WeBWorK to tell them apart.

What these tests and the grading in the renderer found was put right in
the grammars: a vector with an entry beyond 1000 was accepted with that
entry one off, so the entries of a vector or a matrix asked for now stay
within 900; in a sixth of the questions on the trace of a power the trace
of the matrix was 1, and so was the mistake of raising it to the power;
the estimate of a root with the 1/2 or the 1/3 lost came within 1% of the
right estimate in about one question in 25, and one question asked for
an estimate of the square root of 1; and a nominal rate of 2 or 4 per
cent was within 1% of its effective rate, so the rates now run from 6 to
30 per cent.

## The thirteenth batch: polynomial roots, solids, limits of sequences

Three more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all three declare mistakes.

- **Polynomial division and roots** (`polynomial_roots.rhm`) goes on from
  `polynomial_expand.rhm` and `factoring.rhm`: the remainder of a
  polynomial on division by `x - a`, the quotient of such a division, the
  sums and products of the roots that the coefficients give (Vieta's
  formulas), a root from the others, the coefficient that makes `x - a` a
  factor, and the polynomial with given roots. A quotient is chosen first
  and the polynomial is the divisor times it plus a remainder. The sums
  and products of roots are asked of polynomials whose roots are not
  found: they are read off the coefficients.
- **Solids** (`solid_geometry.rhm`) asks for volumes and surface areas of
  a box, a cylinder, a cone, a sphere, a pyramid on a square base and a
  frustum of a cone, the diagonal of a box, the volume or the surface of
  a solid from those of a similar one, a cylinder with half a sphere on
  top, and a sphere recast into a cylinder. The radius, the height and
  the slant height of a cone, and half the side, the height and the slant
  height of a pyramid, are the sides of a right triangle with whole
  sides, so a slant height is whole. A multiple of pi is a `plain` answer
  kept below 300 pi; the other answers are numbers as they are.
- **Limits of sequences** (`sequence_limits.rhm`) goes on from
  `sequence.rhm` and `recurrence.rhm`: the limit of a sequence given by a
  recurrence (a first-order linear one, a square root or a reciprocal of
  the term before, the rule for square roots, a weighted mean of the two
  terms before), the limit of the ratio of consecutive terms of a
  second-order recurrence, and the limit of a quotient of powers. Every
  sequence converges, and its limit is the fixed point of the recurrence,
  chosen first; a sequence does not start at its limit, where it would
  stay.

```
cost 3   the sum of the squares of the roots of 3x^3 - 3x^2 - 6x - 9 = 0                  5
cost 3   a frustum with end radii 4 and 2 and height 8: its volume                        224 pi / 3
cost 3   a_1 = 1, a_2 = 3, a_{n+2} = a_{n+1} + 6 a_n: the limit of a_{n+1} / a_n          3
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a division is done term by term, and sums and products of roots are formed from roots found numerically, with no use of Vieta's formulas; a volume is the area of the cross-section integrated over the height, and a surface is put together from circles, bands and triangles measured in coordinates, with the test's own value of pi; a limit is found by running the printed sequence until it no longer moves, and a quotient of powers by working it out for larger and larger `n`. The mistaken answers are found again from what each mistake says, and each has to be far enough from the right answer for WeBWorK to tell them apart.

The tests and the grading in the renderer found these, all put right in the grammars: a `plain` whole-number answer of 1020 was accepted as 1021, so the answers of the solids without pi are now numbers as they are (the engine has since been put right for plain numbers too); the mistake listed for the coefficient that makes `x - a` a factor came out as the right answer; a sequence could start at its limit; a similar solid could have a volume of 1 before a unit in the plural; and for 8 pairs of first terms the plain mean was within 1% of the limit of a weighted mean.

## The fourteenth batch: circles, surds, quadratic forms, steps of an algorithm, codes, matrix games

Six more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all six declare mistakes.

- **Circles** (`circles.rhm`) goes on from `triangles.rhm` and
  `solid_geometry.rhm`: arcs and sectors, chords and their distance from
  the centre, tangents, the angle an arc subtends at the centre and at
  the circumference, a quadrilateral in a circle, two chords that cross,
  a tangent and a secant from one point, the area of a segment, and the
  area between two circles with one centre. A chord, a tangent and the
  lengths that go with them are the sides of right triangles with whole
  sides; an angle at the centre is a multiple of 15 degrees. A length of
  an arc or an area is a fraction times pi, a `plain` answer.
- **Surds** (`surds.rhm`) asks for work with square roots that do not
  come out: a square taken out of a root, roots added, products and
  squares of expressions `a + b sqrt(c)`, a root cleared from a
  denominator, the square root of `s + 2 sqrt(t)`, and an equation with a
  root, one of whose roots after squaring does not fit. An expression
  `p + q sqrt(c)` is entered as the point `(p, q)`, so what is asked for
  is the simplified form itself: an expression of the same value is not
  enough.
- **Quadratic forms** (`quadratic_forms.rhm`) goes on from `eigen.rhm`:
  the symmetric matrix of a form, its values, the largest and smallest
  value on a circle, the number of positive eigenvalues, the cross
  coefficients for which a form is positive definite, completing the
  square, and the area of the ellipse `q(x, y) = N`. A form whose extreme
  values are asked is made from its eigenvalues, `lambda I + k v v^T` for
  a direction `v` with whole entries, so the eigenvalues are whole and
  the diagonal never gives them away.
- **Counting the steps of an algorithm** (`algorithm_analysis.rhm`) goes
  on from `counting.rhm` and `recurrence.rhm`: how often a statement
  inside two or three loops is carried out, the comparisons of linear
  and binary search, a loop that halves and one that doubles, a
  recurrence `T(n) = a T(n/2) + f(n)` worked out at a power of 2, and
  the exponent the master theorem gives. A loop is described in words,
  with its bounds as numbers.
- **Error-correcting codes** (`coding_theory.rhm`) asks for the Hamming
  distance between two words, a parity bit, the errors a code of a given
  minimum distance detects and corrects, the minimum distance of a small
  code and of a linear code, the check digit of an ISBN-10, the number of
  words near a word, the sphere-packing bound, and the position of the
  wrong bit in a word of the Hamming code of length 7. The words are
  drawn bit by bit; a Hamming codeword is made from four data bits and
  then one bit is changed.
- **Matrix games** (`game_theory.rhm`) asks about two-person zero-sum
  games: what each player can be sure of with one row or column, the
  value of a game with a saddle point, the mixed strategies and the value
  of a 2 by 2 game without one, the expected payoff of two given
  strategies, a 3 by 3 game that dominance brings down to 2 by 2, and a
  game with two rows and three columns. A game with a saddle point is
  built round it; in a game with a dominated row and column the rows and
  columns are then put in another order.

```
cost 3   a chord subtends 120 degrees in a circle of radius 6: the smaller segment        12 pi - 9 sqrt(3)
cost 3   118 / (2 + 3 sqrt(7)) as p + q sqrt(7)                                           (-4, 6)
cost 3   the area enclosed by 8x^2 - 4xy + 5y^2 = 5                                       5 pi / 6
cost 3   T(n) = 16 T(n/4) + n^3 is Theta(n^p)                                             3
cost 3   one bit of the Hamming word 1111011 is wrong: its position                       5
cost 3   the value of the game with rows (8, 7, 5), (10, 0, 9), (5, 4, 4)                 63/11
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: lengths and areas of a circle by measuring in coordinates (an arc as a line of chords, an area by integration, a tangent by finding its point of contact); a surd by searching the whole numbers for the pair that fits the printed expression, and by exact arithmetic with `a + b sqrt(c)`; a quadratic form by sampling it round a circle; a count of steps by running the loops, the searches and the recurrence as the question describes them; a code by brute force on the words as strings of characters; and a game by an exact solver that goes through the corners of the row player's problem. The mistaken answers are found again from what each mistake says, and each has to be far enough from the right answer for WeBWorK to tell them apart.

The tests found these in the first version of the grammars, all put right: a loop with a step printed all four of its values in one question in 18, so the answer could be counted off the page; a surd was asked "for a fraction" that was a whole number in about one question in nine, and the fraction printed was not in lowest terms in a third of them; a nested root gave `sqrt(8)` and had only 28 different questions, now 90; the sphere-packing bound and the ISBN turned sound questions away only because a mistake came to the right answer or to no digit; and several forms had few different questions (a ring 9, chords and tangents 16 each, three loops 11 each), which were widened. The grading in the renderer found nothing this time.

## The fifteenth batch: hyperbolic functions, information, rings and fields, polygons, motion in a line, ciphers

Six more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all six declare mistakes.

- **Hyperbolic functions** (`hyperbolic.rhm`) goes on from
  `exponential_log.rhm` and `trigonometry.rhm`: the values of sinh, cosh
  and tanh at a logarithm, one of them from another, their inverses
  written as logarithms, the formulas for a double argument, an equation
  in `cosh x` and `sinh x`, a derivative and an integral at a logarithm,
  and the length of a catenary. Everything is built from a number `k`
  with `x = ln k`, so every answer is a fraction. An answer is `plain`:
  `sinh(ln(3))` typed as it stands is not taken for its value.
- **Information and entropy** (`information_theory.rhm`) goes on from
  `probability.rhm` and `coding_theory.rhm`: the information of
  independent events, the length of a fixed-length code, the entropy of
  a source, the bits a Huffman code takes, the room left in a prefix
  code, the entropy of a choice made in two steps, the mean length of a
  Shannon code, and what a Huffman code saves. A probability whose
  entropy is asked is a power of 1/2, so every logarithm is a whole
  number and an entropy is a fraction.
- **Rings and fields** (`rings_fields.rhm`) goes on from
  `modular_arithmetic.rhm` and `group_theory.rhm`: units and zero
  divisors of `Z_n`, the characteristic of a product, sums and
  intersections of ideals of `Z`, the square roots of 1 in `Z_n`, the
  remainder of a polynomial over `Z_p`, nilpotent elements, products and
  inverses in a field of `p^2` elements, and a binomial coefficient
  reduced modulo `p`. A field of `p^2` elements is `Z_p` with a new
  element `t` whose square has no square root in `Z_p`; its element
  `a + b t` is entered as the point `(a, b)`.
- **Polygons** (`polygons.rhm`) goes on from `triangles.rhm` and
  `circles.rhm`: the sum of the angles, the angles of a regular polygon,
  diagonals and their crossings, the number of sides from an angle or
  from a ratio of angles, the areas of similar polygons, the area of a
  quadrilateral from the coordinates of its corners, the area of a
  regular hexagon or octagon, and Pick's theorem. A quadrilateral given
  by coordinates has one corner on each side of a rectangle, so it is
  convex.
- **Motion in a line** (`kinematics.rhm`) goes on from `calculus.rhm`
  and `related_rates.rhm`: constant acceleration, mean speed, the
  distance to stop, velocity and acceleration from the position, a
  stone thrown straight up or horizontally, the distance travelled when
  the motion turns round, a journey in three stages, and one car
  catching another. Lengths are in metres and times in seconds, and the
  acceleration of gravity is taken to be 10.
- **Ciphers** (`cryptography.rhm`) goes on from `modular_arithmetic.rhm`,
  which has the RSA exponent: a Caesar cipher and its key, a one-time
  pad on bits, an affine cipher both ways and the number of its keys, a
  Vigenère cipher, the key of a Diffie-Hellman exchange, the key of an
  affine cipher from two letters, and a Hill cipher undone. The letters
  are numbered from 0 to 25 and a letter is given by its number.

```
cost 3   the length of y = 2 cosh(x/2) from x = 0 to x = 2 ln 7                           48/7
cost 3   the mean length of a Shannon code for 0.40, 0.30, 0.20 and 0.10                  12/5
cost 3   the inverse of 3 + 6t in the field of 121 elements with t^2 = 2                  (1, 9)
cost 3   the area of the quadrilateral (-3, 2), (4, 5), (0, 9), (-5, 7)                   69/2
cost 3   a car at 24 m/s is chased from rest at 5 m/s^2: the time to catch it             48/5
cost 3   the Hill cipher (6x1 + x2, 9x1 + 2x2) sends which pair to (19, 23)               (5, 15)
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a hyperbolic function from the exponential in floating point, an inverse by bisection, a derivative by differences and an integral or the length of a curve by Simpson's rule; an entropy as the sum of `p log2(1/p)` over the printed list, a Huffman code by really running the algorithm and by brute force over every tree, and the room in a prefix code by listing the words of length 4; units, zero divisors, nilpotent elements and square roots of 1 by trying every element, a remainder by long division, and an inverse in a field by searching all its elements; the angles of a polygon by drawing it in coordinates and measuring, the crossings of its diagonals by testing every pair, and Pick's theorem on a lattice polygon built for the purpose and counted point by point; a motion by integrating it and finding the moment of stopping, landing or catching by halving; and a cipher by trying every letter, every key or every pair, of which exactly one may fit. The mistaken answers are found again from what each mistake says, and each has to be far enough from the right answer for WeBWorK to tell them apart.

The tests found no wrong answer. They found these in the first version of the grammars, all put right: a one-time pad whose message or key was all zeros, so that the answer stood in the question (one question in 128), and a Hill cipher asked for the pair (0, 0), which every key leaves where it is; the letter numbered 0 put through a Caesar, an affine or a Vigenère cipher, which shows the key (one question in 26); the diagonals of a pentagon and their crossings, 5 of each, the number printed; `x^{1}` printed for `x`, a unit in the plural after 1, and "1 different messages"; a binomial coefficient that was 0 in 44% of its questions, now 22%; forms that came up far less often than their neighbours because most of their draws are turned away (a Shannon code 4% of its price, the two ideals 9%), now about a third each; and forms with few different questions, which were widened (`cosh 2x` and `sinh 2x` 8 each, now 19; a stone thrown up 39, now 59; the alphabets of an affine cipher 16, now 30; regular hexagons and octagons 11 each, now 18, 15 and 13). The grading in the renderer found nothing.

## The sixteenth batch: functions, forces, work and energy, numbers in a computer, partitions, ratio and percentage

Six more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all six declare mistakes.

- **Functions** (`functions.rhm`) goes on from `linear_equation.rhm` and
  `library_quadratic.rhm`: one function put after another, the inverse
  of a linear function and of a function `(a x + b) / (x - c)`, a fixed
  point, the least value of a quadratic on an interval, the turning
  point of a graph that is stretched and moved, a function given by two
  rules, the inverse of a composite, the inverse of a quadratic on half
  its domain, the domain of a composite, and a function applied twice.
  Where an inverse is asked the question is built from its answer, so
  the answer is a whole number. A turning point is entered as a point.
- **Forces** (`forces.rhm`) goes on from `kinematics.rhm`: the
  acceleration that two opposite forces give, the tension in a cable,
  the resultant of two forces at right angles, a block on a smooth and
  on a rough slope, a box on a rough floor, two blocks joined by a
  string over a pulley, a plank balanced on a pivot, a box pulled by a
  force that points upward, and a beam on two supports. A slope is given
  by how far it rises for a length along it, the two being sides of a
  right-angled triangle with whole sides, so no sine has to be looked
  up. The acceleration of gravity is taken to be 10.
- **Work, energy and momentum** (`work_energy.rhm`) goes on from
  `kinematics.rhm` and `forces.rhm`: the work of a force at an angle,
  kinetic energy, the speed a force gives in a time, the power of a
  crane, the distance friction takes to stop a crate, two trucks that
  couple and the energy lost when they do, a ball that comes back off a
  wall, the height of a bounce, the energy lost on a slide, a collision
  without loss, the acceleration of a car from the power of its engine,
  and a block thrown off by a spring. The numbers are chosen so that
  speeds come out whole or as simple fractions.
- **Numbers in a computer** (`machine_numbers.rhm`) goes on from
  `base_conversion.rhm`: two's complement both ways, the range of a
  word, a bitwise AND or OR, a sum that does not fit its word, an
  arithmetic shift, a field cut out by a shift and a mask, a small
  floating-point format of eight bits, the gap between floating-point
  numbers, and sixteen bits given in hexadecimal. Where bits are asked,
  the answer is the word read as a number in decimal digits, so that a
  student types the bits.
- **Partitions** (`partitions.rhm`) goes on from `counting.rhm` and
  `counting_principles.rhm`: a number as a sum of two or three numbers
  with the order counted or not, the partitions of a number, students
  split into groups without names, the Catalan numbers in four of their
  stories, partitions into different or into odd numbers, players split
  into equal teams, the ballot problem, books put into boxes that look
  the same, and partitions with a given largest part. The numbers of
  partitions come from a table, for 5 to 20; the splits of a set into
  two, three or four groups are Stirling numbers, by their formulas.
- **Ratio and percentage** (`proportion.rhm`) goes on from
  `arithmetic.rhm` and `financial_maths.rhm`: a price raised or lowered
  by a percentage, a sum shared in a ratio, a change as a percentage,
  the price before a change, two changes one after the other, more
  workers on one job, two solutions mixed, a share from two ratios, two
  pipes that fill a tank together, the amount to add for a given
  strength, and a selling price from a margin. Prices are in twenties
  and percentages in fives, so every price is a whole number of dollars.

```
cost 3   h(x) = f(g(x)) with f(x) = 3x - 5 and g(x) = -3x + 7: the value of h^(-1)(-11)   3
cost 3   blocks of 11 kg and 7 kg hung over a pulley: the tension in the string           770/9
cost 3   7 tonnes at 30 m/s couple with 3 tonnes at rest: the energy lost, in kJ          945
cost 3   the sixteen bits FFA1 in two's complement                                        -95
cost 3   15 players split into 5 teams of 3, the teams without names                      1401400
cost 3   A : B = 3 : 4 and B : C = 5 : 2 of 129 dollars: the share of A                   45
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: an inverse by trying every whole number in the function as it is printed, a fixed point and the end of a domain by bisection, a least value by scanning the interval, and a turning point by moving a concrete graph and finding where it turns; an acceleration, a tension or a reaction by writing Newton's second law for each body and solving the linear equations, with moments taken about another point than the grammar takes them about; a stopping distance, a collision and a spring by stepping the motion under its forces and reading the result, with momentum and energy checked on the way; two's complement by the weights of the bits or a search of all the words, a sum by adding bit by bit with carries, a shift by moving the bits, and the gap between floating-point numbers by listing them; a count of partitions, of splits into groups, of matched brackets, of cuts of a polygon or of orders of votes by really writing them out, or by a recurrence of its own; and a price, a share or an amount of acid by putting a candidate back into what the question states. The mistaken answers are found again from what each mistake says, and each has to be far enough from the right answer for WeBWorK to tell them apart.

The tests found no wrong answer, and the table of the numbers of partitions was confirmed entry by entry. They found these in the first version of the grammars, all put right: mistaken answers that no student would enter, now listed only where they make sense (a negative loss of energy on a slide, a zero or negative acceleration for a box that is said to speed up, a price lowered below nothing, a share larger than the whole profit, a last price of 0 per cent); a load in the middle of a beam, where each support simply carries half of everything, and a beam of 4 metres, which has only the middle; a mixture in which the litres to add were the litres printed in the question (one question in six); the gap after 1 in a floating-point format, which can be read off the format (one question in fifteen); two changes of a price in three of their four orders only, now all four; and a comment that promised two leading digits F in a hexadecimal word where only the first is F. The grading in the renderer found nothing.

## The seventeenth batch: inverse trigonometric functions, discrete distributions, transformations of the plane, binary trees and heaps, network flows, systems of differential equations

Six more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all six declare mistakes.

- **Inverse trigonometric functions** (`inverse_trig.rhm`) goes on from
  `trigonometry.rhm` and `integration_techniques.rhm`: a principal value
  of the arcsine, the arccosine and the arctangent, a trigonometric
  function of an inverse one, an angle brought back into the range of
  the inverse function, a double and a half angle, the tangent of a sum
  of two arctangents, the sine or the cosine of a sum of two angles, the
  slope of the graph of an inverse function, and the two integrals that
  lead to an arctangent and to an arcsine. An angle that is asked for is
  a multiple of pi by a fraction with denominator 12 at most; where a
  ratio of sides is needed it comes from a right-angled triangle with
  whole sides, so every other answer is a fraction.
- **Discrete distributions** (`discrete_distributions.rhm`) goes on from
  `probability.rhm` and `random_variables.rhm`, which have the binomial
  and the geometric distributions: the mean and the standard deviation
  of a Poisson count over a period, the probability of no event, of
  exactly k events and of at least two, the Poisson approximation to a
  binomial count, the mean, the variance and the probabilities of the
  number of marked items in a sample taken without putting back, the
  wait for the k-th success, and two Poisson counts with a known total.
  A probability with the number e in it is entered as it stands, such as
  `3 e^(-2)`.
- **Transformations of the plane** (`transformations.rhm`) goes on from
  `analytic_geometry.rhm`: a translation, a reflection in a line
  parallel to an axis, in a diagonal line and in a line of slope 2 or 3,
  a quarter or a half turn about the origin or about another point, an
  enlargement from a centre, two reflections one after the other, the
  area of an enlarged figure, the centre of an enlargement or of a
  rotation from a point and its image, and the point that a turn
  followed by a shift leaves in place. The points have whole
  coordinates and are entered as points; `linear_transformations.rhm`
  has the matrices.
- **Binary trees and heaps** (`binary_trees.rhm`) goes on from
  `graph_theory.rhm`, which has trees as graphs, and from
  `algorithm_analysis.rhm`: the nodes and the leaves of a perfect tree,
  the positions of the children and of the parent in the array of a
  heap, the leaves and the lowest level of a heap, the least height of
  a tree with a given number of nodes, the order in which a walk visits
  the keys, a binary search tree built key by key (how many keys a
  search looks at, the parent of a key, the height, the cost of all the
  searches), a key added to a heap or taken from it, and the fewest
  nodes and the greatest height of a tree balanced as AVL trees are.
  The height of a tree is the number of edges on the longest path down
  from its root.
- **Network flows and project networks** (`network_flows.rhm`) goes on
  from `graph_algorithms.rhm`: what flows in at a junction flows out,
  the most that a path carries, the capacity of a cut with or without
  an arc that leads back, the greatest flow in a network of four nodes
  and in one of six, a flow made larger along a path that goes against
  an arc, and, for a project of six activities, its length, the earliest
  and the latest start of an activity and its total float. A network
  and a project are shown as a table.
- **Systems of differential equations** (`ode_systems.rhm`) goes on from
  `differential_equation.rhm` and `eigen.rhm`: the velocity at a point,
  the slope of the path in the plane, two equations that do not touch
  each other, the point at which a system is at rest, the constants of
  a solution from where it starts, a path through a point, the point at
  which prey and predators stay constant, the solution of a linear
  system at a later time, the direction that a solution takes in the
  long run, the period of a system that turns, and a system in which
  one equation feeds the other. A later time is `ln 2`, where
  `e^(k t)` is `2^k`, so the values asked for are whole numbers or
  fractions; a matrix that is given is built from two whole eigenvalues
  and eigenvectors.

```
cost 3   tan((1/2) arccos(7/25))                                                 3/4
cost 3   cars at a mean rate of 5 an hour: at least two in 30 minutes            1 - 7/2 e^(-5/2)
cost 3   the image of (3, 10) under a reflection in the line y = -2x + 1         (-9, 4)
cost 3   45, 55, 22, 96, 37, 72 put into a search tree: the parent of 72         96
cost 3   days 1, 2, 7, 3, 5, 5 for the activities A to F: the total float of D   9
cost 3   x' = 6x - 2y, y' = 10x - 3y from (7, 17): the limit of y / x            2
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a value of an inverse function, a double or a half angle and a sum of angles by the floating-point functions on the numbers as they are printed, a slope by differences and an integral by Simpson's rule; a mean, a variance or a probability of a sample by listing every sample and counting, a wait by stepping the trials one at a time, and a Poisson probability by summing the terms of its definition; a reflection by dropping the perpendicular on the line, a turn from equal distances, a right angle and the sense of a cross product, and an unknown centre by solving for the one point that sends the point to its image; a count in a tree by building the tree node by node, a search tree by really putting the keys in, a walk by a recursive traversal, and a key added to a heap or taken from it by running the exchanges on an array; a greatest flow by an algorithm with residual capacities, checked against every cut, and the times of a project by a forward and a backward pass over the table as it is printed; and a solution of a system by stepping it numerically to the time asked, a limit by stepping far forward, and a period by waiting for the solution to come back. The mistaken answers are found again from what each mistake says, and each has to be far enough from the right answer for WeBWorK to tell them apart.

The tests found no wrong answer. They found these in the first version of the grammars, all put right: a mistaken answer with the wrong sign, where a minus sign in front of a square was read as part of the number squared (every question on the slope of the arccosine); mistaken answers within one per cent of the right one, which WeBWorK could not tell apart, in two committee questions, in a slope of a path (144 of 960,800 questions) and in a system where one equation feeds the other (4 of 4,800), all now turned away; 511 against 512 in a perfect tree of nine or ten levels, now not asked; a mistake that gave back the very point of the question, for an enlargement with the factor -1, now not listed there; a mistake that fitted one activity as well as the two it was listed for, now listed for all three; a mistake listed with a reading that made no sense for a count of 0, and one left out where it gives 0 for the arccosine of -1; two cuts of the larger network that can never be the least, and a comment that counted them; and two conditions that could never fail. The grading in the renderer found nothing.

## The eighteenth batch: sorting and searching, quadratic residues, generating functions, electric circuits, circular motion and oscillations, dynamic programming

Six more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all six declare mistakes.

- **Sorting and searching** (`sorting.rhm`) goes on from
  `algorithm_analysis.rhm`, which counts the steps of loops: what the
  simple sorting methods do to a list of six different numbers, step by
  step. The numbers that insertion sort moves, the place of the pivot
  after a split, the list after one or two passes of bubble sort, the
  exchanges and the passes that bubble sort makes, the list while
  insertion sort or selection sort is at work, the comparisons of a
  merge and of quicksort, and the positions that binary search looks
  at. The counts are found in the grammar without running the methods:
  the exchanges of bubble sort are the pairs that stand in the wrong
  order, and two numbers are compared by quicksort exactly when no
  earlier number lies between them.
- **Quadratic residues** (`quadratic_residues.rhm`) goes on from
  `number_theory.rhm` and `modular_arithmetic.rhm`: the other solution
  of `x^2 = a` modulo a prime, a Legendre symbol of a product, the
  number of squares, the smaller square root, the squares in a list of
  numbers, the primes for which -1 or 2 is a square, the law of
  quadratic reciprocity, Euler's criterion, a quadratic congruence, the
  square roots of 1 modulo a composite number, and a square root found
  as a power. The primes are 7 to 67.
- **Generating functions** (`generating_functions.rhm`) goes on from
  `power_series.rhm`, `binomial_theorem.rhm` and
  `counting_principles.rhm`: the coefficient of a power of x in the
  series of `1 / (1 - a x)`, of a power of `1 / (1 - x)`, of `e^(a x)`,
  of a product of two geometric series, of the square and the cube of
  `1 + x + ... + x^m`, of the series that count the ways to pay a sum
  with two or three kinds of coin, and of a fraction with a quadratic
  underneath, whose coefficients follow a recurrence.
- **Electric circuits** (`circuits.rhm`) goes on from `proportion.rhm`
  and `linear_system.rhm`: Ohm's law, two resistors in series or in
  parallel, the power of a resistor, a voltage shared between two
  resistors and a current shared between two, a resistor in series with
  two in parallel, a battery with an internal resistance, two
  capacitors, the cost of the energy an appliance uses, two batteries
  that feed one resistor, the power in a load, a balanced bridge, and
  the power in one branch. Answers are whole numbers or fractions.
- **Circular motion and oscillations** (`oscillations.rhm`) goes on
  from `kinematics.rhm`, `forces.rhm` and `work_energy.rhm`: an angular
  speed, the acceleration towards the centre, the time of one turn, the
  period of a block on a spring and of a pendulum, the greatest speed
  and acceleration of a simple harmonic motion, the greatest speed on a
  flat bend, a period after a change of length, mass or stiffness, the
  energy of a spring, the tension in a string that whirls a stone in a
  vertical circle, the speed at a given displacement, and the time from
  one place to another. The acceleration of gravity is taken to be 10;
  a time or an angular speed with pi in it is entered with pi.
- **Dynamic programming** (`dynamic_programming.rhm`) goes on from
  `recurrence.rhm`, `counting.rhm` and `algorithm_analysis.rhm`:
  problems that are solved by building the answer up from smaller
  cases, where the nearest choice at each step is often not the best.
  The routes across a grid of streets, the ways to climb a staircase,
  the routes through or round a crossing, the greatest sum of a run of
  neighbouring numbers, the fewest coins that make a sum, the best path
  down a triangle of numbers, the longest increasing subsequence, the
  most valuable load of a bag, and the cheapest path across a square of
  costs. The short-sighted way (the largest coin first, the better
  neighbour each time, the most valuable item first) is among the
  mistakes, and the numbers are chosen so that it often goes wrong.

```
cost 3   quicksort on 32, 15, 99, 26, 17, 87: the comparisons                        9
cost 3   x^2 + 17x + 8 = 0 modulo 29: the smaller solution                           18
cost 3   the coefficient of x^24 in 1 / ((1 - x)(1 - x^2)(1 - x^5))                  39
cost 3   batteries of 37 V and 31 V through 3 ohms each on 7 ohms: its voltage       28
cost 3   a stone of 2 kg at 8 m/s at the top of a circle of 4 m: the tension         12
cost 3   weights 8, 5, 6, 1 and values 13, 12, 11, 8 in a bag for 8: the best load   20
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: what a sorting method does by really running it on the list, with the moves, exchanges, passes and comparisons counted as they happen, and a binary search by really searching; a square, a Legendre symbol, a solution of a congruence or a count of square roots by trying every residue, and a power by repeated multiplication; a coefficient by arithmetic on series, with division, multiplication and powers done term by term on the function as it is printed, and, where the coefficient counts something, by counting it as well; a current, a voltage or a power by writing Kirchhoff's laws for the circuit that the sentence describes and solving the equations exactly; a period, a speed or a tension by stepping the motion numerically and measuring it; and a count of routes, a best run, a fewest number of coins, a best path, a longest subsequence or a best load by trying every possibility. The mistaken answers are found again from what each mistake says, the short-sighted ones by really taking the nearest choice at every step, and each has to be far enough from the right answer for WeBWorK to tell them apart.

The tests found no wrong answer. They found these in the first version of the grammars, all put right: a mistake of the circuits whose value did not do what its description says, changed for one that does; a square root of 1 asked modulo a prime, where a composite number is promised (4 of the 80 numbers); a polynomial printed with a term twice, `1 + x + x^2 + ... + x^2` (a fifth of the cubes); answers that could be read off the question: the power in a load equal to its printed resistance (one question in three), a sum of coins that is the largest coin itself, and a bag that holds no two items together, so that the first value of the table is the answer (9 per cent of the bags); and a unit in the plural after 1 in two places. A sweep of every question before the tests had already found one mistaken answer within one per cent of the right one, the time of one turn against an angular speed of 4 pi / 5, which is not asked. The grading in the renderer found nothing.

## The nineteenth batch: stacks and queues, hash tables, lenses and mirrors

Three more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all three declare mistakes.

- **Stacks, queues and postfix expressions** (`stacks_queues.rhm`) goes
  on from `binary_trees.rhm` and `algorithm_analysis.rhm`: the number on
  top of a stack or at the front of a queue after some operations, the
  value of an expression in postfix notation with three or four
  numbers, the slots of a queue that is kept in a ring, an unknown
  number in a postfix expression, and the time that a customer waits in
  a queue with one clerk or leaves it. A stack gives back the number put
  on last and a queue the one put in first, and the same operations are
  asked of both, so that taking one for the other is a mistake the
  grammar can name.
- **Hash tables** (`hashing.rhm`) goes on from `modular_arithmetic.rhm`
  and `binary_trees.rhm`: a table of m slots in which a key k belongs to
  slot k mod m. The slot of a key, the load factor, the slots that five
  keys use, the slot in which a key ends up when a full slot sends it on
  to the next free one (linear probing) and the slots looked at on the
  way, the longest chain when the keys of a slot are chained together,
  the cost of finding every key again, and the cost of looking for a key
  that is not there. Some keys are chosen so that they belong to a slot
  that is taken.
- **Lenses and mirrors** (`lenses.rhm`) goes on from `proportion.rhm`
  and `circuits.rhm`, whose resistors in parallel follow the same rule:
  real images made by a thin converging lens or a concave mirror. Where
  the image is formed, the focal length from an object and its image,
  the power of a lens, the height of an image, two thin lenses in
  contact, a concave mirror given by its radius, where an object must
  stand for an image of a given size, the two places of a lens between
  an object and a screen, and two lenses one behind the other. The
  object is always beyond the focus, so every distance is positive;
  answers are whole numbers or fractions.

```
cost 3   arrivals 0, 2, 5, 10 and services 5, 7, 2, 5 at one clerk: the wait of customer 3   7
cost 3   43, 42, 57, 19, 84 in 11 slots, then a search for 30: the slots looked at           4
cost 3   an object 36 cm from f = 12, a second lens f = 11 at 40 cm: the final image         22
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: the top of a stack and the front of a queue by running the printed operations on a real stack and a real queue, a postfix expression by evaluating it token by token with a stack, an unknown by trying every whole number, a ring by moving the items slot by slot, and a queue at a clerk by running it minute by minute; a hash table by really filling an array key by key, looking at one slot after another, and really searching it, with the slots looked at counted as they are looked at; and an image by tracing rays through the lens or to the mirror as straight lines in exact fractions and seeing where they meet, never by the lens formula. The mistaken answers are found again from what each mistake says, by running the wrong procedure, and each has to be far enough from the right answer for WeBWorK to tell them apart, which is checked on every combination of numbers where a form has few enough.

The tests found no wrong answer, and none of the three suites had to change its grammar. After them, three things were put right in lenses.rhm: an object at twice the focal length, whose image distance is the object distance printed in the question (16 of 460 questions of the image and of the mirror), is not asked; the power form keeps to focal lengths and powers that a lens can have, and its answer is never the printed number; and the description of one mistake no longer names the wrong unit. A sweep of every question before the tests had already found mistaken answers within one per cent of the right one, where the object is about 1.618 focal lengths beyond the focus (4 of 464 questions of the image and of the mirror), and a search for a missing key that was one of the keys of the table; neither is asked. The grading in the renderer found nothing.

## The twentieth batch: units, waves and sound, gas laws

Three more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all three declare mistakes.

- **Units and conversions** (`units.rhm`) goes on from `proportion.rhm`
  and `kinematics.rhm`: the same quantity in other units. A speed in
  kilometres per hour and in metres per second, an area and a volume in
  smaller units, a density in grams per cubic centimetre and in
  kilograms per cubic metre, a flow in litres a minute and in cubic
  metres an hour, the fuel a car uses for a distance and the distance it
  goes on a litre, an area on a map, the flow of a tap, and an
  acceleration from a speed in kilometres per hour. The mistakes are
  the usual ones: a factor used once where its square or its cube
  belongs, one unit of two changed, an hour of sixty seconds.
- **Waves and sound** (`waves.rhm`) goes on from `oscillations.rhm` and
  `proportion.rhm`: the speed, the frequency and the wavelength of a
  wave, a speed from a period, the distance of an echo, the notes of a
  string and of a pipe open or closed at one end, the beats of two
  notes, a wavelength in glass, the loudness at another distance, the
  note of a moving siren, the speed of sound from a tube that resonates
  at two lengths, and a lowest note from two neighbouring ones. The
  speed of sound in air is taken to be 340 metres per second.
- **Gas laws** (`gas_laws.rhm`) goes on from `proportion.rhm` and
  `work_energy.rhm`: a fixed amount of gas whose pressure, volume and
  temperature change. Boyle's law, the volume or the pressure at another
  temperature, the share of a pressure that one gas of a mixture has,
  the temperature at which a volume has grown so many times, the three
  quantities changing together, two vessels that are joined, the gas
  that leaves an open flask when it is warmed, and a bubble that rises
  through water. Temperatures are given in degrees Celsius and have to
  be counted from absolute zero, which is where the commonest mistake
  lies.

```
cost 3   12 square centimetres on a map of scale 1 : 5000: the true area in square metres   30000
cost 3   a siren of 600 Hz coming nearer at 40 m/s: the note that is heard                  680
cost 3   a bubble of 5 cubic centimetres from 40 metres down: its volume at the surface     25
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a quantity in other units by changing one unit at a time from a table of the plain facts alone (a thousand metres in a kilometre, sixty minutes in an hour), an area by changing each of its two lengths and a volume each of its three, and the area on a map by scaling the two sides of a drawn rectangle; a wave by following its crests as they move and counting them as they pass, a note of a string or a pipe by listing the standing waves that fit its ends, beats by adding the two notes and counting the swells, and the note of a moving siren by sending pulses from the moving source and timing their arrival; and a gas by the amount of it, p V / T counted from absolute zero, which is kept, added or shared as the question says. The mistaken answers are found again from what each mistake says, by really doing the faulty step, and each has to be far enough from the right answer for WeBWorK to tell them apart, which is checked on every combination of numbers of every form.

The tests found no wrong answer. They found these in the first version of the grammars, all put right: a unit in the plural after 1 in several places ("1 grams", "1 metres", "1 seconds", "1 microwatts"); a gas brought to another pressure and temperature that left it in the volume printed in the question (682 of 25,872 questions), which is not asked; and a comment that promised a wavelength of 1 metre, which never comes up. A sweep of every question before the tests had already found the mean of two pressures within one per cent of the right pressure of two joined vessels of nearly the same size (350 of 7744 questions), and a use of fuel of 10, where the answer is the printed number and two mistakes agree; neither is asked. The grading in the renderer found nothing.

## The twenty-first batch: heat and temperature

One more fixed-form grammar with a default budget of 2, built answer
first wherever there is something to find. It needed no change to the
engine, and it declares mistakes.

- **Heat and temperature** (`heat.rhm`) goes on from `proportion.rhm`,
  `work_energy.rhm` and `gas_laws.rhm`: temperatures on two scales and
  the heat that warms, melts or boils a substance. A temperature in
  degrees Fahrenheit or Celsius, the heat that warms a mass and the
  temperature it reaches, the heat that melts or boils a mass, a latent
  heat from a measurement, water at two temperatures that is mixed, the
  time a heater takes, ice that is melted and then warmed, a rail that
  grows as it is warmed, a hot block put into water, ice put into a
  drink, and the share of a kettle's energy that reaches the water.
  Every question prints the constants it needs. The mistakes are a rise
  in temperature taken for the temperature reached, a unit that is not
  changed, and a heat that is left out of the account.

```
cost 1   a thermometer that reads 104 degrees Fahrenheit: the reading in degrees Celsius            40
cost 2   7 kg of water at 30 degrees mixed with 8 kg at 90 degrees: the temperature of the mixture  62
cost 3   50 g of ice put into 400 g of water at 25 degrees: the temperature at the end              40/3
```

The grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a reading on the other scale by placing it the same share of the way between the freezing and the boiling point that the question prints; a heat by counting the joules out one kilogram and one degree at a time and changing one unit at a time; a temperature that is reached, by a body that is warmed, by mixed water, by a block in water or by a drink with ice, as the one at which the heat given up is the heat taken in; and the kettle by the energy that goes into the water over the energy it uses. Every constant is read from the question. The mistaken answers are found again from what each mistake says, by really doing the faulty step, and each has to be far enough from the right answer for WeBWorK to tell them apart, which is checked on every combination of numbers of every form (14,968 of them); no two mistakes listed on one question give the same value.

The test found no wrong answer and no mistake too near the right answer. It found these in the first version of the grammar, all put right: the freezing and the boiling point were asked on the two scales, where the answer is printed in the question or known by heart (2 of the 25 readings each way); for a kettle, using the temperature reached gave a share of 1 or more in 915 of 1296 questions, and is now listed only where it is below 1; two listed mistakes gave one value where a block and the water had the same mass (250 of 1751 questions) and where melted ice was warmed to 80 degrees (9 of 135), neither of which is asked now; and one condition of the mixed water never turned a question away, and is gone. A sweep of 20,000 questions at each price before the test, and the grading in the renderer, found nothing.

## The twenty-second batch: density and pressure, logarithmic scales, radioactive decay

Three more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all three declare mistakes.

- **Density, pressure and floating** (`fluids.rhm`) goes on from
  `units.rhm`, `forces.rhm` and `gas_laws.rhm`: liquids at rest and the
  bodies in them. A density from a mass and a volume, the mass of a
  liquid in a tank, the pressure under a crate and the force of a
  pressure on a wall, the pressure that a depth of liquid gives, the
  pressure under the surface of an open tank and the depth for a
  pressure, the two pistons of a hydraulic press, a stone that hangs
  under water, the share of a floating block that is under the surface,
  two liquids that balance in a U-tube, a press whose pistons are given
  by their diameters, the density of a stone from its weight in air and
  in water, and the load that a raft can carry. Every question prints
  the constants it needs: a kilogram weighs 10 newtons, the density of
  water is 1000 kilograms per cubic metre, and the pressure of the air
  is 100 kilopascals.
- **Logarithmic scales** (`logarithmic_scales.rhm`) goes on from
  `exponential_log.rhm`, `proportion.rhm` and `waves.rhm`: scales on
  which equal steps stand for equal factors. The decibels between two
  sounds, the pH of a solution, the octaves between two notes, the
  marks of a logarithmic axis, the magnitudes of stars and of
  earthquakes, several machines that run together, a sound heard from
  another distance, and a solution that is diluted. Every question
  prints the rule of its scale, so no logarithm has to be taken: the
  steps are counted. The mistakes are those of reading such a scale as
  an even one: factors that are added where they multiply, levels that
  are added, a scale read the wrong way round.
- **Radioactive decay** (`radioactivity.rhm`) goes on from
  `sequence.rhm`, `proportion.rhm` and `differential_equation.rhm`:
  half-lives and the particles that a nucleus gives off. The fraction
  or the mass of a sample that is left, a half-life from two count
  rates, a nucleus after an alpha or a beta particle, the time until a
  part has decayed, an activity at an earlier time, a counter that has
  a background, the alpha and the beta particles of a chain of decays,
  two substances of different half-lives in one sample, the mass that
  decays between two times, and a count rate at a later time. Every
  time is a whole number of half-lives, so the halvings are counted.

```
cost 3   a stone that weighs 30 newtons in air and 10 newtons under water: its density     1500
cost 3   earthquakes of magnitude 5 and 9: how many times the energy of the first      1000000
cost 3   a count rate that falls from 2560 to 320 in 12 minutes: after another 16      20
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a pressure by the weight of a column of liquid counted out a metre at a time over a square metre, a hydraulic press by one pressure under both pistons and by the liquid that leaves one cylinder and enters the other, with round pistons measured as polygons drawn in them, a floating block, a raft, a hanging stone and a U-tube by looking for the balance, and the density of a stone by its volume from the weight it loses; a logarithmic scale by counting its steps, dividing by 10 until 1 is reached, doubling a note until the higher one is reached, walking along the magnitudes 5 or 2 at a time, with every number of the rule read from the question; and a decay by a clock that is moved one half-life at a time while the amount is halved, a half-life by trying every one until the two count rates fit, and a chain of decays by really giving off the particles one by one until the second nucleus is reached. No closed formula of the grammars is used. The mistaken answers are found again from what each mistake says, by really doing the faulty step, and each has to be far enough from the right answer for WeBWorK to tell them apart, which is checked on every combination of numbers of every form.

The tests found no wrong answer and no mistake too near the right answer. They found these in the first version of the grammars, all put right: in `fluids.rhm` a stone of 22 kilograms and 2 litres for which two listed mistakes gave one value (1 of the 189 stones), which is not asked now; and in `logarithmic_scales.rhm` three forms that asked for the very number that the printed rule states, two stars 5 magnitudes apart (18 of 31 questions), two solutions 1 apart on the pH scale (16 of 52) and the machines for 10 decibels more (7 of 21), none of which is asked now. The test of `radioactivity.rhm` found nothing to put right. A sweep of 20,000 questions at each price before the tests, and the grading in the renderer, found nothing.

## The twenty-third batch: refraction, electromagnetism, solutions

Three more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all three declare mistakes.

- **Refraction of light** (`refraction.rhm`) goes on from `waves.rhm`,
  `lenses.rhm` and `inverse_trig.rhm`: light that passes from one
  transparent material into another. The speed of light in a material
  and a refractive index from a speed, the sine of the angle of
  refraction, the depth that a pool seems to have and the depth that it
  has, a refractive index from two sines, the sine of a critical angle,
  light that passes between two materials, the time that light loses in
  an optical fibre, a tank with a block of glass on its bottom, and two
  materials given by their speeds of light. Snell's law is used with the
  sines printed in the question, so no angle has to be found, and every
  refractive index is a fraction for which the speed of light in the
  material is a whole number of kilometres per second.
- **Magnetic forces, induction and transformers**
  (`electromagnetism.rhm`) goes on from `circuits.rhm`, `forces.rhm` and
  `units.rhm`: the force on a wire that carries a current across a
  field, the voltage, the turns and the current of an ideal transformer,
  the voltage across a rod that moves through a field and the current it
  drives, the voltage of a coil whose flux changes, a wire at an angle to
  a field, a transformer that is not wholly efficient, the power lost in
  a cable, and the force that keeps a rod moving. Fields in millitesla
  and lengths in centimetres are part of the questions, and so is using
  them as if they were tesla and metres.
- **Solutions and dilution** (`solutions.rhm`) goes on from
  `proportion.rhm`, `units.rhm` and `logarithmic_scales.rhm`: the
  concentration of a solution and the amount of substance in it, the
  amount in a mass, a solution that is diluted, the water to add for a
  concentration, the mass that makes a solution, two solutions that are
  mixed, a titration with hydrochloric or sulfuric acid, a solution
  diluted again and again, and the concentration from the mass
  dissolved. Every question that needs a molar mass prints it.

```
cost 3   an optical fibre 30 metres long of refractive index 3/2: the nanoseconds light loses   50
cost 3   434 kilowatts sent at 14 kilovolts along a cable of 19 ohms: the watts lost         18259
cost 3   6 moles per litre diluted 4 times, 1 part made up to 2: millimoles per litre       375
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a refraction by Fermat's principle, the light crossing each boundary where its time is least, found by bisection, with a critical angle as the quickest path along the boundary and a depth that seems shallower by a ray traced through each surface and taken back below the eye; a force on a wire by the cross product of the wire and the field, a moving rod by the change of the flux through the growing circuit, a transformer by the voltage of one turn added once per turn and by the power that is the same on both sides, and every unit turned into SI units and back; and a solution by a beaker into which a solution is poured one cubic centimetre at a time, each bringing its share of the concentration, while water brings nothing, with every molar mass found again from the formula of the substance. No closed formula of the grammars is used. The mistaken answers are found again from what each mistake says, by really doing the faulty step, and each has to be far enough from the right answer for WeBWorK to tell them apart, which is checked on every combination of numbers of every form.

The tests found no wrong answer and no mistake too near the right answer. They found these in the first version of the grammars, all put right: answers that could be read off the question, which are not asked now, in `refraction.rhm` a tank whose bottom seems to lie at one of the two depths printed (65 of 779 combinations), in `electromagnetism.rhm` a transformer of one volt for every turn, whose turns and volts are the same numbers (1 in 12 of its questions), and one whose efficiency cancels the ratio of its voltages, so that the two currents are equal (590 of 110,400 combinations), and in `solutions.rhm` a solution whose concentration is halved, for which the water to add is the volume printed (100 of 900), and a whole litre, whose amount and concentration are one number (20 of 400 in each of two forms); and two rules that turned sound questions away, glycerine over crown glass, which have the same refractive index, and a titration with sulfuric acid of equal volumes, both of which are asked now. A sweep of 20,000 questions at each price before the tests, and the grading in the renderer, found nothing.

## The twenty-fourth batch: projectiles, electrostatics, stoichiometry

Three more fixed-form grammars with a default budget of 2, built answer
first wherever there is something to find. None needed a change to the
engine, and all three declare mistakes.

- **Projectiles** (`projectiles.rhm`) goes on from `kinematics.rhm`,
  which throws straight up and sideways, and from `forces.rhm` and
  `trigonometry.rhm`: a ball launched at an angle. The two parts of its
  velocity, the time to the top and the greatest height, the speed at
  the top, the time of its whole flight and how far it goes, its height
  at a given time, a ball launched from a cliff and one that hits a
  wall. Gravity is 10 metres per second each second, and every launch is
  given by its speed and the sine and cosine of its angle, taken from
  the triangles 3, 4, 5 and 5, 12, 13, so every part of the velocity is
  a whole number.
- **Electric charges and fields** (`electrostatics.rhm`) goes on from
  `electromagnetism.rhm`, `forces.rhm` and `circuits.rhm`: the force
  between two charges by Coulomb's law, the field and the potential of a
  charge, a field from the force on a charge, two charges moved apart or
  closer, the field between two charged plates and the force it puts on
  a charge, the net force on a charge between two others, the point
  between two charges where the field is zero, and the speed a charge
  gains across a voltage. Every question that needs it prints the
  constant of Coulomb's law, and charges are in microcoulombs.
- **Reacting quantities** (`stoichiometry.rhm`) goes on from
  `solutions.rhm`, `proportion.rhm` and `units.rhm`: the molar mass of a
  compound from its formula, the moles of one substance from those of
  another, the volume of a gas, the mass of a product from the mass of a
  reactant, the volume of a gas made, the percentage yield, the reactant
  that runs out and the one left over, and the mass made at a given
  yield. Every question prints its equation and the masses it needs.

```
cost 3   39 m/s at sine 5/13 from a cliff 540 metres high: metres from its foot        432
cost 3   9 and 1 microcoulombs 32 centimetres apart: centimetres to the zero field      24
cost 3   240 g of magnesium with 64 g of oxygen: grams of magnesium oxide made        160
```

Each grammar has a test written apart from it, which reads the numbers back from the printed question and finds the answer again in its own way: a launch by finding the whole-number parts of the velocity whose squares add up to the square of the speed and that point the way the sine and cosine say, then acting out the flight by numerical integration and finding each moment by stepping until a sign changes and halving; a charge by Coulomb's law with signs, the charges laid out on a line, a potential by integrating the field out from the charge, a point of zero field and a speed gained by bisection, checked exactly, and every unit turned into SI units and back; and a reaction by reading the equation back from its formulas, checking that it balances atom by atom, finding every molar mass again from the atoms, and running the reaction one turn of the equation at a time in a flask until a reactant is used up. No closed formula of the grammars is used. The mistaken answers are found again from what each mistake says, by really doing the faulty step, and each has to be far enough from the right answer for WeBWorK to tell them apart, which is checked on every combination of numbers of every form.

The tests found no wrong answer. They found these in the first version of the grammars, all put right: in `electrostatics.rhm` the mistake of leaving the distance unsquared, which was a hundred times too large in every question of two forms, since the distance is in centimetres; answers that could be read off the question, which are not asked now, in `projectiles.rhm` a ball launched from a cliff whose distance from the foot is the height of the cliff (2 of 234 combinations), in `electrostatics.rhm` a force, a distance, a speed or a charge that is one of the numbers printed (in five forms, up to 478 of 9,500 combinations), and in `stoichiometry.rhm` a mass made at a yield that is the mass weighed (5 of 350), a gas whose volume is the printed volume of a mole (3 of 120), and a reaction whose two substances have the same number in front of them, for which the moles made are the moles given and both mistakes are the answer (120 of 280); and a cliff 1 metre high in `projectiles.rhm`, which is not asked now. A sweep of 20,000 questions at each price before the tests, and the grading in the renderer, found nothing more.

## The twenty-fifth batch: clocks and calendars

One fixed-form grammar with a default budget of 2. It needed no change
to the engine, and it declares mistakes.

**Clocks and calendars** (`clock_calendar.rhm`) goes on from `units.rhm`
and `modular_arithmetic.rhm`: reckoning with time, where the units do not
go in tens. The minutes between two times, on one day or across midnight;
the angle that a hand of a clock turns through and the angle between the
two hands; a clock that gains or loses; the days between two dates and
the day of the week of a later one; the leap years in a stretch of years
that has a year ending in 00; and a flight between two cities whose
clocks differ. Times are on the 24-hour clock, dates are in a year that
is not a leap year, and a day of the week is asked for as a number from 1
for Monday to 7 for Sunday.

```
cost 1   the 14:35 train that arrives at 17:10: the minutes it takes        155
cost 2   the leap years from 1867 to 1908, both counted                     10
cost 3   the smaller angle between the hands at 4:16, in degrees            32
```

The test reads the numbers back from the printed question and lets time
pass: it walks a clock a minute at a time and a calendar a day at a time,
moves the hands on from 12:00, and looks at the years one by one. Each
mistake is found again by doing what its description says, and each has to
be far enough from the right answer for WeBWorK to tell them apart, which
is checked on every combination of numbers. A sweep of 20,000 questions at
each price found voyages across midnight for which two mistakes give one
number; they are not asked now.

## The twenty-sixth batch: moments, trigonometric identities, computer memory

Three fixed-form grammars, each with a default budget of 2. They needed no
change to the engine, and all three declare mistakes.

**Moments and centres of mass** (`moments.rhm`) goes on from `forces.rhm`
and `units.rhm`: the moment of a force on a spanner, at right angles or at
an angle whose sine is printed; a plank on a pivot with one or two loads
on one side; the force of a support of a light or a heavy beam; the load
that keeps a heavy beam level on a pivot that is not at its middle; and
the centre of mass of two loads and of a sheet made of two rectangles. No
question needs the strength of gravity.

**Trigonometric identities** (`trig_identities.rhm`) goes on from
`trigonometry.rhm` and `inverse_trig.rhm`: one value is given, as a
fraction, and another is found from it by an identity, without finding the
angle. An answer never depends on the quadrant, so no question has to name
one. A mistaken sine or cosine beyond 1 is not listed.

**Computer memory and caches** (`memory_systems.rhm`) goes on from
`machine_numbers.rhm` and `hashing.rhm`: the average time of an access
through one cache or two, the bits of an address and of its tag and
index, the cache block an address goes to, a virtual address turned into a
physical one, the misses and hits of a direct-mapped cache, and the page
faults when the least recently used page or the oldest page is replaced.
The two rules of replacement give different numbers in every question.

```
cost 1   48 kg at 60 cm left of the pivot: the load at 120 cm right, in kg   24
cost 2   cos(A+B) = 4/5 and cos(A-B) = -3/10: cos A cos B                   1/4
cost 3   pages 4, 5, 3, 1, 5, 2, 5, 2 in three frames, the oldest replaced    6
```

The tests read the numbers back from the printed question and find the
answer in another way: beams are cut into pieces of half a metre, sheets
into small squares, and the load or the point for which nothing turns is
searched for by halving; the angle that a question does not ask for is
found, and the sine or cosine asked about is taken of it, with no identity
used; and caches and frames are really filled, read by read. Each mistake
is found again by doing what its description says, and each listed one has
to be far enough from the right answer for WeBWorK to tell them apart.

## The twenty-seventh batch: circular motion, IP networks, bearings

Three fixed-form grammars, each with a default budget of 2. They needed no
change to the engine, and all three declare mistakes.

**Circular motion and gravitation** (`circular_motion.rhm`) goes on from
`forces.rhm` and `kinematics.rhm`: the speed, the acceleration and the
force of something on a circle, a ball on a string, the top of a circle
and the crest of a hill; and how gravitation falls with the distance,
gravity on and above a planet, the periods of two moons, and the point
between two bodies where their forces are equal. No question needs the
number pi or the constant of gravitation.

**IP networks** (`ip_networks.rhm`) goes on from `base_conversion.rhm` and
`memory_systems.rhm`: the room in a network, its mask, its first and last
address, the prefix it needs, a network cut into smaller ones, and the
route with the longest prefix. Every address starts with 10, which is kept
for private use, and every network printed starts where a network of its
size can. Where the two addresses that no computer can have matter, the
question says so.

**Bearings and maps** (`bearings.rhm`) goes on from `triangles.rhm` and
`proportion.rhm`: the bearing back, a turn, the angle between two bearings
and at a corner of the way, how far north or east a flight leads, two legs
at right angles, the way home after two equal legs, and lengths and areas
on a map. A bearing is printed with three figures.

```
cost 1   the bearing of B from A is 063 degrees: that of A from B          243
cost 2   10.30.52.72/21: the third number of its network's first address    48
cost 3   moons at 270 and 2430 thousand km, the nearer taking 4 days       108
```

The tests read the numbers back from the printed question and find the
answer in another way: a thing on a circle is put where it is a moment
before and after, and its acceleration is read off those places;
gravitation is the slope of its potential, and a speed or a point is
searched for by halving; the addresses of a network are walked through one
by one, and prefixes are found by trying them; ways are laid end to end on
a plane, and bearings and angles are read off the places reached. Each
mistake is found again by doing what its description says, and each listed
one has to be far enough from the right answer for WeBWorK to tell them
apart.

## The twenty-eighth batch: genetics, simple machines, scheduling

Three fixed-form grammars, each with a default budget of 2. They needed no
change to the engine, and all three declare mistakes.

**Genetics** (`genetics.rhm`) goes on from `probability.rhm` and
`discrete_distributions.rhm`: crosses of one gene and of two, the bases of
DNA and of a messenger RNA, the share of an allele, carriers by the
Hardy-Weinberg rule, so many children with a trait, the risk of a child
with an ill aunt or uncle, and the recombination of two linked genes.
Numbers of offspring are those expected, and are whole.

**Simple machines** (`simple_machines.rhm`) goes on from `moments.rhm`,
`work_energy.rhm` and `proportion.rhm`: gears, tackles, winches and ramps,
with and without losses, and a motor that drives a winch. Loads are given
by their weights; the one question that gives a mass prints the strength
of gravity.

**Scheduling** (`scheduling.rhm`) goes on from `memory_systems.rhm` and
`stacks_queues.rhm`: how long jobs wait in the order in which they come or
with the shortest first, a processor shared in turns, periodic tasks, a
program on several processors, the time of a project, and jobs for two
machines.

```
cost 1   Aa crossed with aa, 188 offspring: those with the dominant trait   94
cost 2   jobs of 2, 11, 22 and 17 ms, the shortest first: the mean wait    45/4
cost 3   jobs of 9, 15, 5, 16 and 5 minutes on two machines: all done at    30
```

The tests read the numbers back from the printed question and find the
answer in another way: all pairs of what two parents hand on are listed,
and every family of so many children is gone through; strands of DNA and
RNA are built and their bases counted; a machine is moved a little way,
and the force is searched for that puts in the work that comes out;
processors and machines are watched one step of time after the other, and
the shortest job first is found as the best of all the orders. Each
mistake is found again by doing what its description says, and each listed
one has to be far enough from the right answer for WeBWorK to tell them
apart.

## Mistakes the library looks for

Ninety-eight grammars say what common mistakes lead to. `rhema run` lists them
under each answer, and none of these grammars asks a question in which a
mistake changes the working and still gives the right answer (section 9 of
`RHEMA_LANGUAGE_EXTENSIONS.md`).

| Grammar | Mistake | What the student does |
|---|---|---|
| `calculus.rhm` | `factor_by_factor` | differentiates a product factor by factor |
| | `no_chain` | leaves out the derivative of the inside |
| | `top_and_bottom` | differentiates the top and the bottom of a quotient separately |
| `complex.rhm` | `i_squared_one` | takes `i` squared to be 1 |
| | `minus_real_only` | subtracts the real parts but adds the imaginary parts |
| `boolean.rhm` | `false_antecedent` | takes a conditional with a false antecedent to be false |
| | `exclusive_or` | reads "or" as one or the other but not both |
| `polynomial_expand.rhm`, `polynomial_forms.rhm` | `power_term_by_term` | raises each term of a bracket to the power on its own |
| `probability.rhm` | `overlap_counted_twice` | adds two probabilities and does not take off what both share |
| | `wrong_way_round` | takes a conditional probability the wrong way round: of B given A where A given B was asked |
| `binomial_theorem.rhm` | `bare_coefficient` | gives the binomial coefficient alone, without the powers of the numbers in the bracket |
| | `powers_swapped` | puts each power on the other number of the bracket |
| `implicit_differentiation.rhm` | `sign_dropped` | takes `dy/dx` to be `F_x / F_y` and leaves out the minus sign |
| | `product_rule_missed` | differentiates `x y` as if `x` were a constant factor, so the term `x dy/dx` is lost |
| `markov_chain.rhm` | `transposed` | reads the transition matrix the wrong way round: a column for where the chain goes from a state |
| `regression.rhm` | `x_on_y` | divides by the spread of `y` in place of that of `x`: `S_xy / S_yy` |
| | `through_origin` | fits a line through the origin: the sum of `x y` over the sum of `x^2` |
| `relations.rhm` | `sets_swapped` | takes the two sets the wrong way round: `m^n` functions where there are `n^m` |
| | `diagonal_forgotten` | counts the pairs of two different elements only, and forgets that each pair `(a, a)` is free as well |
| `vector_calculus.rhm` | `not_normalised` | takes the direction of a directional derivative as it is given and does not divide by its length |
| `linear_programming.rhm` | `intercepts_outside` | tries every point where a line meets an axis, also those that lie outside the region |
| `graph_algorithms.rhm` | `direct_edge` | takes the edge that joins the two ends, though a path through another vertex is shorter |
| | `cheapest_three` | takes the three cheapest edges for a spanning tree, though they close a triangle |
| `orthogonality.rhm` | `not_divided` | gives the dot product for a component and does not divide by the length |
| | `length_not_squared` | divides a projection by the length where the square of the length belongs |
| `counting_principles.rhm` | `overlap_counted_twice` | adds the sizes of sets and does not take off what they share |
| | `triple_left_out` | corrects for what each two of three sets share and leaves out what all three share |
| `random_variables.rhm` | `not_squared` | multiplies a variance by the factor in front of the variable where the square of the factor belongs |
| | `variances_subtracted` | subtracts the variances of a difference of independent variables where they are added |
| | `mean_not_squared` | takes the mean off `E(X^2)` where the square of the mean belongs |
| `laplace_transform.rhm` | `factorial_forgotten` | writes `1 / s^(n+1)` for the transform of `t^n` and leaves out the factorial |
| | `shift_sign` | shifts the wrong way: `s + a` where `s - a` belongs, or `e^(-at)` where `e^(at)` belongs |
| | `sine_cosine_swapped` | gives the transform of the cosine for the sine, or the other way round |
| `automata.rhm` | `read_backwards` | reads the word from its last letter to its first |
| | `one_state_per_letter` | counts one state for each letter to remember, where every combination of those letters needs its own |
| `power_series.rhm` | `reciprocal_taken` | gives the limit found by the ratio test, which is the reciprocal of the radius |
| | `inner_factor_ignored` | ignores the number in front of `x` inside the bracket |
| | `root_not_taken` | leaves the radius squared: with only even powers the ratio test gives the square of the radius |
| | `ends_not_tested` | gives the open interval and does not test its two ends |
| `optimization.rhm` | `coefficients_for_derivatives` | takes the coefficients of `x^2` and `y^2` for the second derivatives, which are twice as large |
| | `saddle_taken` | takes the value at the saddle point for the local extreme value |
| `linear_transformations.rhm` | `images_as_rows` | writes the images of the basis vectors as the rows of the matrix, where they are its columns |
| | `order_swapped` | multiplies the two matrices in the order the transformations are applied, the first on the left |
| | `basis_wrong_way` | changes basis the wrong way round: `P A P^(-1)` where `P^(-1) A P` belongs |
| `fourier_series.rhm` | `half_factor` | puts `1 / (2 pi)` in front of the integral where `1 / pi` belongs |
| | `constant_term_given` | gives the constant term `a_0 / 2` of the series where `a_0` is asked for |
| | `one_sided` | takes the value of the function on one side of a jump, where the series takes the average of the two sides |
| | `pi_for_length` | uses the coefficients of the interval from `-pi` to `pi` for an interval from `-L` to `L` |
| `integral_applications.rhm` | `radius_not_squared` | takes the area of a disc to be `pi` times its radius, where the radius is squared |
| | `radii_subtracted_first` | squares the difference of the outer and inner radius, where the difference of their squares belongs |
| | `shell_radius_forgotten` | leaves out the radius `x` of a shell: `2 pi` times the integral of the height alone |
| | `constant_force` | takes the force given for one stretch to act all the way, where the force grows with the stretch |
| | `lift_full_height` | lifts all the water through the whole height of the tank, where a layer only rises from where it is |
| `parametric_polar.rhm` | `inverted_slope` | takes `dx/dt` over `dy/dt` for the slope |
| | `sine_cosine_swapped` | takes `r sin(theta)` for `x` and `r cos(theta)` for `y` |
| | `half_forgotten` | leaves out the `1/2` of the area in polar coordinates, the integral of `r^2 / 2` |
| | `second_over_second` | takes `y''(t) / x''(t)` for the second derivative |
| `hypothesis_testing.rhm` | `not_scaled` | divides by the standard deviation itself, where the standard error, divided by `sqrt(n)`, belongs |
| | `divided_by_observed` | divides each squared difference by the observed count, where the expected count belongs |
| | `standard_errors_added` | adds the two standard errors, where their squares are added and the square root taken |
| | `cells_minus_one` | takes one less than the number of cells of a table, where `(rows - 1)(columns - 1)` belongs |
| `group_theory.rhm` | `gcd_ignored` | takes `n` for the order of `k` in `Z_n`, where `n / gcd(n, k)` belongs |
| | `lengths_added` | adds the lengths of the cycles, where their least common multiple belongs |
| | `orders_multiplied` | multiplies the orders of the two parts of a pair, where their least common multiple belongs |
| | `all_nonzero` | counts every element other than the identity, where only the generators count |
| | `fermat_bound` | takes `p - 1` for the order of every unit modulo `p` |
| `conic_sections.rhm` | `minor_axis_used` | divides the semi-minor axis by the semi-major one for an eccentricity |
| | `four_p_confused` | confuses `p`, the distance from the vertex to the focus, with `4p`, the number in the equation |
| | `axes_swapped` | puts the foci of an ellipse on its minor axis |
| | `ratio_inverted` | turns the slope of an asymptote over |
| | `ellipse_rule` | takes `c^2 = a^2 - b^2` for a hyperbola, the rule of an ellipse |
| | `semi_axis_given` | gives the semi-major axis, where the whole major axis is asked for |
| | `not_doubled` | gives half the latus rectum, `b^2 / a`, where `2 b^2 / a` belongs |
| `normal_distribution.rhm` | `complement_forgotten` | gives the probability below a value, where the probability above it is asked for |
| | `one_side_only` | gives the area between the mean and one of the two values, where the area between both is asked for |
| | `sign_lost` | places a value that lies below the mean as far above it |
| | `not_scaled` | uses the standard deviation of one value for the mean of a sample, where it is divided by `sqrt(n)` |
| `graph_coloring.rhm` | `only_previous_vertex` | makes each vertex differ from the one before it only, so an edge that closes a cycle is forgotten |
| | `sides_always_differ` | takes the two vertices on the small side of a bipartite graph to have different colours always |
| | `shared_part_counted_twice` | multiplies the counts of two joined cycles and does not divide by the ways to colour what they share |
| `vector_spaces.rhm` | `basis_applied` | uses the entries of a vector as the coefficients of the basis vectors, where its coordinates are asked for |
| | `degree_for_dimension` | takes the degree `n` for the dimension of the polynomials of degree at most `n` |
| | `intersection_not_removed` | adds the dimensions of two subspaces and does not take off what they share |
| | `standard_coordinates` | gives the coefficients of a polynomial as they stand, where another basis is asked about |
| | `direction_reversed` | changes basis the wrong way: the matrix from the second basis to the first |
| `integral_coordinates.rhm` | `jacobian_forgotten` | leaves out the factor `r` of the area element `r dr d(theta)` |
| | `sine_forgotten` | leaves out the `sin(phi)` of the volume element in spherical coordinates |
| `integration_techniques.rhm` | `half_forgotten` | takes the integral of `sin^2` or `cos^2` to be the length of the interval, where it is half of it |
| | `scale_forgotten` | leaves out the `1 / a` in front of the inverse tangent of `x / a` |
| | `plus_for_minus` | adds the second integral of an integration by parts, where it is subtracted |
| | `logs_added` | adds the logarithms of two partial fractions, where one is subtracted from the other |
| `nonhomogeneous_ode.rhm` | `chain_factor_forgotten` | differentiates `e^(kx)` without the factor `k` |
| | `second_derivative_sign` | takes the second derivative of `sin(kx)` or `cos(kx)` with a plus sign |
| | `first_derivative_forgotten` | leaves the `y'` term out when the constant of the trial solution `A x + B` is found |
| | `constants_before_particular` | fits the constants of the homogeneous solution to the initial values before the particular solution is added |
| `indeterminate_limits.rhm` | `power_not_brought_down` | differentiates `x^n` below the line as `x^(n-1)`, without the factor `n` |
| | `zero_times_infinity` | takes a factor that tends to 0 times one that tends to infinity to be 0 |
| | `one_to_infinity` | takes a base that tends to 1 raised to a power that tends to infinity to be 1 |
| | `infinities_cancelled` | takes the difference of two terms that both tend to infinity to be 0 |
| `financial_maths.rhm` | `simple_for_compound` | uses simple interest, the rate times the number of years, where the interest is compounded |
| | `nominal_taken` | gives the nominal rate itself for the effective rate |
| | `interest_ignored` | leaves interest out and only adds up, or shares out, the payments |
| `diophantine.rhm` | `gcd_condition_missed` | takes `a x + b y = c` to have a solution for every `c` |
| | `step_not_reduced` | steps from one solution to the next by `b` in `x`, where `b / gcd(a, b)` belongs |
| | `added_straight` | adds the reciprocals of the partial quotients one after the other |
| | `product_taken` | takes the product `a b` for the largest amount two stamps cannot make |
| `related_rates.rhm` | `chain_rule_forgotten` | differentiates with respect to the radius or the side and does not multiply by its rate of change |
| | `derivative_factor_lost` | loses the `1/2` in the derivative of a square root, or the `1/3` in that of a cube root |
| | `sides_swapped` | exchanges the two sides of the right triangle a ladder makes |
| | `full_radius_used` | treats the water in a cone as a cylinder of the cone's full radius |
| | `tip_for_length` | gives the speed of the tip of a shadow for the rate at which it lengthens, or the other way round |
| `matrix_powers.rhm` | `multiplied_by_power` | multiplies each eigenvalue by the power, where it is raised to the power |
| | `negative_for_inverse` | changes the sign of each eigenvalue for the inverse, where its reciprocal belongs |
| | `power_outside` | raises the trace to the power, where the trace of the power is asked for |
| | `entries_raised` | raises each entry of the matrix to the power |
| | `power_dropped` | applies the matrix once, where a power of it is asked for |
| `triangles.rhm` | `half_forgotten` | gives the product of two sides and the sine, without the `1/2` of the area |
| | `cosine_term_sign` | gives the cosine term of the law of cosines the wrong sign |
| | `pythagoras_used` | uses Pythagoras' theorem in a triangle with no right angle |
| | `sines_inverted` | turns the ratio of the two sines over |
| | `perimeter_for_semiperimeter` | uses the whole perimeter where half the perimeter belongs |
| `polynomial_roots.rhm` | `sign_of_root` | puts `-a` into the polynomial for the division by `x - a`, or divides by `x + a` |
| | `coefficient_sign_kept` | gives the coefficient its own sign, where the sum of the roots has the opposite sign |
| | `square_of_sum` | takes the square of the sum of the roots for the sum of their squares |
| | `factor_sign` | writes the factor `x + r` for the root `r` |
| `solid_geometry.rhm` | `faces_once` | counts each of the three kinds of face of a box once |
| | `diameter_for_radius` | uses the diameter where the radius belongs |
| | `third_forgotten` | leaves out the `1/3` in the volume of a cone or a pyramid |
| | `height_for_slant` | uses the height where the slant height belongs |
| | `scale_not_raised` | multiplies by the ratio of the lengths itself, where its square or cube belongs |
| | `mean_radius` | takes a frustum for a cylinder whose radius is the mean of the two radii |
| | `whole_sphere` | adds the volume of a whole sphere, where half a sphere is there |
| `sequence_limits.rhm` | `one_plus_ratio` | solves `L = r L + b` as `b / (1 + r)` |
| | `smaller_base` | takes the powers of the smaller base to decide a quotient of powers |
| | `inner_term_dropped` | leaves the term before out of a square root |
| | `negative_root` | gives the other root of the equation for the limit |
| | `plain_average` | takes the mean of the first two terms for the limit of a weighted mean |
| | `coefficient_taken` | takes a coefficient of the recurrence for the limit of the ratio of its terms |
| `circles.rhm` | `diameter_for_radius` | uses the diameter where the radius belongs |
| | `half_chord` | gives half the chord where the whole chord is asked |
| | `pythagoras_added` | adds the squares of the distance and the radius for a tangent |
| | `angle_not_halved` | takes the angle at the circumference to be the angle at the centre |
| | `sums_equal` | takes the sums of the parts of two crossing chords to be equal, where their products are |
| | `root_forgotten` | gives the product of the two distances along a secant, without its square root |
| | `triangle_not_removed` | gives the area of the sector for that of the segment |
| | `whole_chord_squared` | squares the whole chord, where half of it belongs |
| `surds.rhm` | `square_left_inside` | takes only part of a square out of a root |
| | `coefficients_only` | adds the numbers in front of roots that have not been simplified |
| | `term_by_term` | multiplies whole part by whole part and root part by root part |
| | `power_term_by_term` | squares the two terms one by one |
| | `conjugate_sign_lost` | multiplies by the denominator itself, where its conjugate belongs |
| | `extraneous_root` | gives the root of the squared equation that does not fit the equation |
| `quadratic_forms.rhm` | `cross_not_halved` | puts the whole coefficient of `x y` into the matrix |
| | `off_diagonal_once` | counts the cross term once |
| | `diagonal_taken` | reads the largest or smallest value off the diagonal |
| | `diagonal_signs_counted` | counts the positive entries on the diagonal for the positive eigenvalues |
| | `bound_included` | admits the value at which the determinant is 0 |
| | `square_not_divided` | takes the square of the cross term away without dividing it |
| | `radius_ignored` | gives the value on the unit circle, without the square of the radius |
| | `determinant_not_rooted` | divides by the determinant itself, where its square root belongs |
| `algorithm_analysis.rhm` | `lengths_added` | adds the lengths of two nested loops |
| | `square_taken` | takes the inner loop to run `n` times on every pass |
| | `diagonal_counted` | counts the pairs with `i = j` among the pairs `i < j` |
| | `half_of_n` | takes `n / 2` for the mean number of comparisons |
| | `fencepost` | divides the distance by the step and forgets the first value |
| | `rounded_up` | rounds the logarithm up, where it is rounded down |
| | `one_fewer` | leaves out the last comparison of binary search |
| | `branching_dropped` | leaves out the number of smaller problems in a recurrence |
| | `other_exponent` | takes the smaller of the two exponents in the master theorem |
| | `cube_taken` | takes all three loops to run `n` times |
| | `every_pass_full` | takes every pass of the inner loop to be as long as the longest |
| `coding_theory.rhm` | `agreements_counted` | counts the places where two words agree |
| | `odd_parity` | makes the number of 1s odd |
| | `detect_correct_swapped` | exchanges the numbers of errors detected and corrected |
| | `first_pair_only` | gives the distance between the first two codewords only |
| | `weights_ignored` | makes the plain sum of the digits of an ISBN divisible by 11 |
| | `centre_left_out` | leaves the word itself out of the words near it |
| | `counted_from_right` | counts the position from the right-hand end |
| | `sum_left_out` | leaves the sum of the two generators out of a linear code |
| `game_theory.rhm` | `players_swapped` | gives what the other player can be sure of |
| | `rows_for_columns` | gives the other player's probability |
| | `average_taken` | takes the mean of the four entries for the value |
| | `column_ignored` | takes the column player to play both columns equally often |
| | `saddle_assumed` | gives the largest of the row minima, as if there were a saddle point |
| `hyperbolic.rhm` | `half_forgotten` | leaves out the half in the definition of sinh or cosh |
| | `root_sign` | takes the wrong sign for the square root in `cosh^2 x - sinh^2 x = 1` |
| | `log_not_halved` | leaves out the half in front of the logarithm in the inverse of tanh |
| | `osborn_sign` | uses the formula for `cos 2x` with its sign |
| | `doubled` | takes `sinh 2x` to be `2 sinh x` |
| | `small_term_dropped` | leaves `e^(-x)` out of both functions in an equation |
| | `circular_sign` | gives the minus sign that the derivative of cos and the integral of sin have |
| | `chain_factor_lost` | leaves out the factor of the inner function |
| | `lower_limit_dropped` | leaves out the lower limit of an integral, where cosh 0 is 1 |
| | `one_left_out` | leaves the 1 out under the root of a length |
| `information_theory.rhm` | `informations_multiplied` | multiplies the informations of independent events |
| | `rounded_down` | rounds a logarithm down, where a codeword needs it rounded up |
| | `informations_averaged` | averages the informations of the symbols without their probabilities |
| | `always_skewed` | builds a Huffman tree by splitting off the most frequent symbol each time |
| | `prefixes_forgotten` | forgets the longer words that a shorter codeword rules out |
| | `choice_left_out` | leaves the first choice out of the entropy of a choice in two steps |
| `rings_fields.rhm` | `zero_counted` | counts 0 among the zero divisors |
| | `orders_multiplied` | multiplies two moduli, where their least common multiple belongs |
| | `gcd_lcm_swapped` | exchanges the greatest common divisor and the least common multiple |
| | `degree_bound` | gives a quadratic two roots, where the ring is not a field |
| | `root_sign_lost` | takes the wrong sign for the number a polynomial is divided at |
| | `radical_given` | gives the product of the primes for the number of nilpotent elements |
| | `square_dropped` | leaves out the term in `t^2` |
| | `conjugate_only` | gives the conjugate for the inverse |
| | `not_reduced` | leaves a coefficient unreduced modulo `p` |
| `polygons.rhm` | `two_not_removed` | multiplies 180 degrees by the number of sides itself |
| | `angles_exchanged` | exchanges the interior and the exterior angle |
| | `not_halved` | leaves out the half in a count of diagonals or in an area from coordinates |
| | `angle_not_turned` | divides 360 degrees by the interior angle |
| | `linear_scale` | scales an area by the ratio of the sides |
| | `every_pair_crosses` | takes every two diagonals to cross |
| | `two_not_added` | leaves out the 2 in the number of sides from a ratio of angles |
| | `one_triangle` | gives one triangle of a hexagon for the whole |
| | `one_not_removed` | leaves out the 1 of Pick's theorem |
| `kinematics.rhm` | `deceleration_added` | adds `a t` where the particle slows down |
| | `half_forgotten` | leaves out the half of `a t^2 / 2` |
| | `speeds_averaged` | averages two speeds as they stand |
| | `two_forgotten` | leaves out the 2 of `v^2 = u^2 + 2 a s` |
| | `differentiated_once` | gives the velocity where the acceleration is asked |
| | `way_up_only` | gives the time to the top for the time of flight |
| | `displacement_given` | gives the displacement for the distance travelled |
| | `root_forgotten` | leaves out the square root in the time of a fall |
| | `full_speed_throughout` | counts the stages of speeding up and slowing down at full speed |
| | `speeds_equal` | takes one car to catch the other when their speeds are equal |
| `cryptography.rhm` | `not_wrapped` | leaves a number outside 0 to 25 |
| | `shift_direction` | shifts the same way to decrypt as to encrypt |
| | `difference_reversed` | takes the plain letter less the cipher letter for the key |
| | `carried` | adds two words of bits with carries |
| | `multiplier_not_inverted` | multiplies by the multiplier itself, where its inverse belongs |
| | `shift_after` | takes the shift away after multiplying by the inverse |
| | `all_multipliers` | counts every number as a multiplier of an affine cipher |
| | `first_key_always` | uses the first number of a Vigenère key for every letter |
| | `multiplied_for_power` | multiplies where a power belongs |
| | `difference_not_inverted` | multiplies by a difference of letters, where its inverse belongs |
| | `determinant_not_inverted` | leaves the inverse of the determinant out of an inverse matrix |
| `functions.rhm` | `order_swapped` | applies two functions in the other order |
| | `applied_not_undone` | applies the function where its inverse is asked |
| | `reciprocal_for_inverse` | takes the inverse function to be 1 over the function |
| | `zero_for_fixed` | solves `f(x) = 0` where `f(x) = x` is asked |
| | `ends_only` | compares the values at the two ends of an interval only |
| | `vertex_always` | gives the value at a turning point that lies outside the interval |
| | `shift_reversed` | moves a graph the wrong way along the x-axis |
| | `shift_before_stretch` | adds the shift before multiplying |
| | `rules_exchanged` | uses each of two rules on the wrong side of the break |
| | `inverses_same_order` | undoes two functions in the order in which they were applied |
| | `wrong_branch` | takes the square root that lies outside the domain |
| | `applied_once` | solves `f(x) = k` where `f(f(x)) = k` is asked |
| | `threshold_dropped` | asks only that the inner function is not negative |
| `forces.rhm` | `forces_added` | adds the sizes of forces as they stand |
| | `weight_forgotten` | leaves the weight out of a tension |
| | `acceleration_sign` | takes the acceleration with the wrong sign |
| | `sides_exchanged` | exchanges the rise and the base of a slope |
| | `whole_weight` | gives the whole weight, as if the slope were not there |
| | `friction_forgotten` | leaves the friction out |
| | `one_mass_moved` | divides a force by one of two masses that move |
| | `tension_is_weight` | takes a tension to be the weight of the block that falls |
| | `ratio_inverted` | turns the ratio of two masses over |
| | `reaction_is_weight` | takes the reaction of a surface to be the whole weight |
| | `beam_weight_forgotten` | leaves out the weight of a beam |
| | `ends_exchanged` | takes the distance from the other end of a beam |
| `work_energy.rhm` | `angle_ignored` | multiplies a force by a distance as if it pointed along the motion |
| | `half_forgotten` | leaves out the half of `m v^2 / 2` |
| | `speed_not_squared` | leaves the speed unsquared in a kinetic energy |
| | `mass_forgotten` | gives the momentum where the speed is asked |
| | `time_forgotten` | gives the work where the power is asked |
| | `gravity_forgotten` | takes a mass for a weight |
| | `mass_not_added` | divides a momentum by the mass that was at rest |
| | `speeds_subtracted` | takes the difference of two speeds though the ball has turned round |
| | `ratio_not_squared` | leaves the coefficient of restitution unsquared |
| | `final_energy_given` | gives the energy at the end where the loss is asked |
| | `stick_together` | lets two balls go on together where they bounce apart |
| | `resistance_forgotten` | leaves out the resistance |
| | `root_not_taken` | gives the square of a speed |
| `machine_numbers.rhm` | `unsigned_read` | reads a word as a number without sign |
| | `sign_magnitude` | takes the first bit for the sign and the rest for the size |
| | `sign_bit_forgotten` | leaves the sign bit out of a range |
| | `symmetric_range` | takes the range to be the same on both sides of 0 |
| | `count_for_largest` | gives the number of words for the largest number |
| | `and_or_exchanged` | exchanges AND and OR |
| | `ones_complement` | inverts the bits and does not add 1 |
| | `no_wrap` | gives a sum as it stands though it does not fit the word |
| | `saturated` | stops a sum at the end of the range |
| | `rounded_towards_zero` | rounds a shifted negative number towards 0 |
| | `mask_before_shift` | applies the mask before the shift |
| | `hidden_bit_forgotten` | leaves out the 1 in front of a floating-point fraction |
| | `bias_forgotten` | uses the exponent bits without taking the bias away |
| | `gap_everywhere_same` | takes the gap between floating-point numbers to be the same everywhere |
| `partitions.rhm` | `order_counted` | counts the orders of a sum as different |
| | `exactly_counted` | counts only the sums with exactly so many numbers, where fewer are allowed |
| | `order_ignored` | leaves the order out where it counts |
| | `groups_named` | counts groups as if they had names |
| | `central_binomial` | leaves the division by `n + 1` out of a Catalan number |
| | `all_partitions` | counts every partition where a condition is set |
| | `empty_forbidden` | counts only the ways in which no box stays empty |
| | `all_orders` | counts every order of the votes |
| | `smaller_allowed` | allows a largest part smaller than the one asked |
| `proportion.rhm` | `change_only` | gives the change where the new price is asked |
| | `percent_as_amount` | adds a percentage as if it were dollars |
| | `sum_not_used` | divides by the other number of a ratio, where the sum belongs |
| | `new_as_base` | takes a change as a percentage of the new price |
| | `percent_of_new` | takes the percentage off the new price to go back |
| | `percents_added` | adds two percentages that follow one another |
| | `direct_proportion` | takes more workers to need more days |
| | `strengths_averaged` | averages two strengths without their amounts |
| | `ratios_joined` | joins two ratios as they stand |
| | `times_averaged` | averages two times |
| | `differences_inverted` | turns a ratio of two differences of strength over |
| | `margin_as_markup` | takes a margin on the selling price as a markup on the cost |
| `inverse_trig.rhm` | `odd_assumed` | takes the arccosine to be odd, like the arcsine |
| | `co_function` | reads the angle off the other function, the sine for the cosine or one tangent for the other |
| | `functions_cancelled` | cancels the function against an inverse that is not its own, and gives what stands inside |
| | `ratio_inverted` | turns the ratio of the two sides over |
| | `half_turn_taken` | takes half a turn off the angle, which is right for the tangent alone |
| | `doubled_outside` | doubles the value instead of the angle |
| | `chain_factor_forgotten` | leaves out the factor that the chain rule gives |
| | `inside_not_squared` | squares x alone, not the whole of what stands inside |
| | `sign_lost` | leaves out the minus sign of the derivative of the arccosine |
| | `root_forgotten` | leaves out the square root |
| | `tangents_added` | adds or takes away the two tangents, with nothing underneath |
| | `denominator_sign` | takes the wrong sign underneath |
| | `halved_outside` | halves the tangent instead of the angle |
| | `values_added` | adds the two sines, or the two cosines |
| | `sum_formula_sign` | takes the sign that belongs to the formula for a difference |
| | `scale_forgotten` | leaves out the factor 1/a in front of the arctangent |
| | `scale_wrongly_used` | puts a factor 1/a in front of the arcsine, as for the arctangent |
| `discrete_distributions.rhm` | `unit_not_changed` | multiplies the hourly rate by the minutes as they stand |
| | `variance_given` | gives the variance, without taking the square root |
| | `rate_root_scaled` | takes the square root of the rate alone and multiplies it by the length |
| | `proportion_only` | gives the share of marked items, without the number taken |
| | `not_marked_counted` | counts the items that are not marked |
| | `single_success` | gives the mean wait for one success |
| | `failures_only` | counts the failures alone, and leaves the successes out |
| | `with_replacement` | works as if each item were put back before the next is taken |
| | `one_order_only` | multiplies the chances along one order, and does not count the orders |
| | `factorial_forgotten` | leaves out the factorial underneath |
| | `mean_not_raised` | does not raise the mean to the power |
| | `period_not_used` | uses the hourly rate as the mean, whatever the period |
| | `complement_taken` | gives the chance of at least one event, where that of none is asked |
| | `any_arrangement` | lets the last success fall anywhere among the trials |
| | `zero_only` | takes away the chance of no event alone |
| | `two_taken_too` | takes away the chance of exactly two as well |
| | `complement_forgotten` | gives the chance of none, and does not take it from 1 |
| | `chances_added` | adds the chance for each item taken |
| | `equal_chances` | takes the two sources to be equally likely |
| | `correction_forgotten` | leaves out the correction for a finite stock, and gives the variance of a binomial count |
| `transformations.rhm` | `vector_reversed` | moves the point against the translation |
| | `axis_assumed` | reflects in the axis instead of the line that is given |
| | `other_coordinate` | changes the other coordinate |
| | `direction_reversed` | turns the other way |
| | `coordinates_only_exchanged` | exchanges the two coordinates and changes no sign |
| | `factor_not_squared` | multiplies the area by the scale factor, not by its square |
| | `shift_forgotten` | reflects in the diagonal through the origin, as if the line were not moved |
| | `other_diagonal` | reflects in the diagonal of the other slope |
| | `centre_forgotten` | works from the origin instead of the centre |
| | `centre_not_restored` | turns the arrow from the centre to the point, and does not put it back at the centre |
| | `sign_dropped` | takes a negative scale factor to be positive |
| | `order_reversed` | takes the two steps in the other order |
| | `single_distance` | moves the point by the distance between the two mirrors, not by twice that distance |
| | `one_mirror_only` | reflects in the first mirror alone |
| | `midpoint_taken` | gives the midpoint of the point and its image |
| | `object_image_exchanged` | takes the image for the point and the point for the image |
| | `foot_given` | stops at the foot of the perpendicular on the line |
| | `straight_across` | moves the point straight across, at the same height, to the other side of the line |
| | `shift_halved` | gives half the shift |
| `binary_trees.rhm` | `one_not_taken` | leaves out the taking away of 1 |
| | `level_miscounted` | counts one level too many |
| | `internal_counted` | counts the nodes that have children, not the leaves |
| | `zero_based` | counts the positions from 0, where the array begins at 1 |
| | `rounded_up` | rounds the half up |
| | `lowest_level_only` | counts the keys on the lowest level alone |
| | `levels_counted` | counts the levels, where the edges are asked |
| | `level_full` | takes the lowest level to be full |
| | `power_for_full_levels` | takes the full levels to hold a power of 2, without taking 1 away |
| | `orders_exchanged` | walks in another order: postorder for preorder, and preorder for the other two |
| | `level_order` | reads the keys level by level |
| | `edges_counted` | counts the steps down, and not the key that is found |
| | `list_searched` | looks at the keys in the order they were put in, as in a list |
| | `not_sifted` | leaves the key where it was put, without moving it |
| | `one_swap_only` | moves the key one step and stops |
| | `sorted_assumed` | takes the array of the heap to be sorted |
| | `wrong_neighbour` | gives the nearest key on the other side |
| | `previous_key` | gives the key that was put in just before |
| | `balanced_assumed` | takes the tree to be as low as six keys allow |
| | `smaller_child` | exchanges the key with the smaller of the two children |
| | `root_forgotten` | adds the two smaller trees and forgets the root that joins them |
| | `balance_ignored` | gives the answer for a tree that need not be balanced |
| | `least_height_given` | gives the height of the lowest tree with that many nodes |
| `network_flows.rhm` | `all_added` | adds what flows out to what flows in |
| | `largest_taken` | takes the largest capacity on the path |
| | `capacities_added` | adds the capacities along the path |
| | `inside_counted` | also counts the arcs that stay on the side of the source |
| | `backward_counted` | also counts the arc that leads back from the side of the sink |
| | `backward_subtracted` | takes away the arc that leads back from the side of the sink |
| | `end_cuts_only` | looks only at the arcs that leave the source and at those that enter the sink |
| | `cross_arc_ignored` | sends flow along the two outer paths alone, and never along the arc from A to B |
| | `durations_added` | adds the days of all the activities |
| | `earlier_taken` | lets an activity start when the first of those before it is finished, not the last |
| | `finish_given` | gives the earliest finish, not the start |
| | `arcs_shared_twice` | sends along each path all that the path alone could carry, though the paths share arcs |
| | `backward_as_forward` | treats the arc that the path goes against as one more arc to fill |
| | `capacity_not_reduced` | uses the whole capacities, not what the flow leaves of them |
| | `free_float_given` | gives the free float: the delay that leaves the next activity at its earliest start |
| | `duration_not_taken` | does not take the days of the activity itself off |
| | `next_duration_forgotten` | measures to the latest finish of the activity that follows, not to its latest start |
| | `earliest_given` | gives the earliest start |
| | `latest_finish_given` | gives the latest finish |
| `ode_systems.rhm` | `rows_as_columns` | reads the coefficients down the columns instead of along the rows |
| | `ratio_inverted` | divides the rate of x by the rate of y |
| | `position_slope` | gives the slope of the line from the origin to the point |
| | `exponent_as_factor` | takes e to the power k ln 2 to be 2 k |
| | `sign_lost` | moves the constants to the other side without changing their signs |
| | `vectors_as_rows` | reads the two vectors across, as rows, where they stand as columns |
| | `linear_assumed` | takes y to grow in proportion to x along the path |
| | `rate_as_power` | uses the rate of y as the power, not the ratio of the two rates |
| | `coordinates_exchanged` | exchanges the two coordinates |
| | `ratios_inverted` | turns both ratios over |
| | `eigenvalues_exchanged` | gives each eigenvector the growth of the other eigenvalue |
| | `start_scaled` | multiplies the whole starting point by the growth of the larger eigenvalue |
| | `smaller_eigenvalue` | follows the eigenvector of the smaller eigenvalue |
| | `start_ratio` | gives the ratio at the start |
| | `root_not_taken` | divides by the determinant, without taking its square root |
| | `frequency_given` | gives the angular frequency, not the period |
| | `coupling_ignored` | solves the second equation as if x were not in it |
| `sorting.rhm` | `smaller_counted` | counts the numbers in front that are smaller, which stay where they are |
| | `all_moved` | moves every number in front |
| | `larger_counted` | counts the larger numbers, not the smaller ones |
| | `one_not_added` | counts the smaller numbers and does not add 1 for the place itself |
| | `not_carried` | compares each pair as it stood in the list, without carrying the larger number along |
| | `whole_sort` | sorts the whole list |
| | `neighbours_only` | counts only the neighbours that are out of order at the start |
| | `out_of_place_counted` | counts the numbers that are not in their final place |
| | `untouched` | leaves the list as it was |
| | `all_pairs` | compares every number of one list with every number of the other |
| | `lengths_added` | counts one comparison for every number |
| | `most_assumed` | gives the most comparisons that two such lists can need |
| | `worst_case_given` | gives the most positions that a list of this length can need |
| | `linear_search` | looks at the positions one after another from the left |
| | `one_step_only` | stops after the first step |
| | `last_pass_forgotten` | leaves out the last pass, which makes no exchange |
| | `all_passes` | makes one pass for every number but one, whatever the list |
| | `always_worst` | compares every pair of numbers, as for a sorted list |
| | `first_split_only` | counts the comparisons of the first split alone |
| | `one_pass_only` | makes one pass only |
| `quadratic_residues.rhm` | `inverse_given` | gives the inverse of the root, not its negative |
| | `exponents_ignored` | multiplies the two symbols once each, whatever the powers |
| | `symbols_added` | adds the symbols where they are to be multiplied |
| | `zero_counted` | counts 0 among the squares |
| | `larger_given` | gives the larger of the two solutions |
| | `perfect_squares_only` | counts only the perfect squares of whole numbers |
| | `nonsquares_counted` | counts the numbers that are not squares |
| | `rule_inverted` | turns the rule round, and counts the other primes |
| | `other_rule` | uses the rule that belongs to the other number |
| | `sign_forgotten` | takes the two symbols to be equal, though both primes leave 3 on division by 4 |
| | `always_flipped` | changes the sign, though one of the primes leaves 1 on division by 4 |
| | `fermat_assumed` | gives 1, as Fermat's theorem does for the power p - 1 |
| | `sign_of_b` | takes the sum of the solutions to be the middle coefficient, without the minus sign |
| | `two_always` | says two, as for a prime |
| | `repeats_counted` | counts a prime once for each time it divides the number |
| | `two_as_prime` | counts 2 as one more prime, like the odd ones |
| | `exponent_doubled` | uses the power (p + 1) / 2, which gives the number back |
| | `other_root_given` | gives the other square root |
| `generating_functions.rhm` | `sign_dropped` | drops the minus sign of the number that x is multiplied by |
| | `power_as_product` | multiplies the number by n, where its n-th power is meant |
| | `wrong_lower_index` | chooses k of the n + k - 1, where k - 1 are to be chosen |
| | `one_not_taken` | chooses from n + k, without taking 1 off |
| | `shift_ignored` | ignores the power of x on top |
| | `shift_added` | adds the power of x on top to n, where it is to be taken off |
| | `factorial_forgotten` | leaves out the factorial underneath |
| | `power_forgotten` | does not raise the number to the power |
| | `coefficients_multiplied` | multiplies the coefficients of the two series |
| | `coefficients_added` | adds the coefficients of the two series |
| | `unbounded` | takes each factor to go on for ever, as 1 / (1 - x) does |
| | `one_correction_only` | takes off the ways with one factor too large, and does not put back those with two |
| | `none_forgotten` | forgets the way that uses none of the larger coins |
| | `factor_forgotten` | leaves out the factor n + 1 |
| | `index_not_raised` | multiplies by n, where n + 1 is meant |
| | `largest_factor_forgotten` | leaves out the last factor underneath |
| | `ones_forgotten` | counts one way too few for every number of the largest coin |
| | `numerator_ignored` | ignores the term with x on top |
| | `signs_kept` | uses the numbers of the denominator with the signs they have there |
| `circuits.rhm` | `divided_for_multiplied` | divides one quantity by the other, where they are to be multiplied |
| | `multiplied_for_divided` | multiplies the two quantities, where one is to be divided by the other |
| | `ratio_inverted` | turns the ratio over |
| | `rules_exchanged` | uses the rule for resistors in series on resistors in parallel, or the other way round |
| | `reciprocal_left` | adds the reciprocals and does not turn the sum over |
| | `square_forgotten` | leaves out the square |
| | `other_resistor` | gives the share of the other resistor |
| | `sum_not_used` | divides by the other resistance alone, where the sum of the two belongs |
| | `own_resistance_used` | shares the current in proportion to each resistor's own resistance |
| | `equal_split` | shares the current equally |
| | `all_series` | adds all the resistances, as if every resistor were in series |
| | `internal_ignored` | leaves out the internal resistance of the battery |
| | `drop_given` | gives the voltage that is lost inside the battery |
| | `resistor_rule` | uses the rule that holds for resistors, which is the other way round for capacitors |
| | `watts_not_changed` | does not change watts into kilowatts |
| | `one_loop` | treats the circuit as one loop with both batteries and all three resistors in series |
| | `branches_separate` | lets each battery drive a current through its own resistor and the shared one, as if the other branch were not there |
| | `total_power` | gives the power of the whole circuit, the internal resistance included |
| | `opposite_product` | equates the products of neighbouring resistors |
| | `whole_current_used` | lets the whole current of the battery flow through the one branch |
| | `battery_voltage_used` | puts the whole voltage of the battery across the one branch |
| `oscillations.rhm` | `two_pi_forgotten` | leaves out the factor 2 pi |
| | `period_given` | gives the time of one turn |
| | `square_forgotten` | leaves out the square |
| | `multiplied_for_divided` | multiplies by the radius, where it is to be divided by |
| | `divided_for_multiplied` | divides by the radius, where it is to be multiplied by |
| | `ratio_inverted` | turns the ratio over |
| | `root_forgotten` | leaves out the square root |
| | `square_added` | squares the angular frequency, which gives the greatest acceleration |
| | `root_not_taken` | gives the square of the speed |
| | `half_forgotten` | leaves out the half |
| | `centimetres_kept` | leaves the stretch in centimetres |
| | `weight_sign` | takes the weight with the wrong sign |
| | `weight_forgotten` | leaves the weight out |
| | `displacement_ignored` | gives the greatest speed, whatever the displacement |
| | `difference_not_squared` | takes the displacement from the amplitude before squaring |
| | `uniform_motion` | takes the point to move at a steady speed between the two ends |
| `dynamic_programming.rhm` | `blocks_multiplied` | multiplies the two numbers of blocks |
| | `crossings_counted` | counts the crossings on each side, where the blocks are to be counted |
| | `order_ignored` | counts the steps that are used and ignores their order |
| | `largest_step_forgotten` | leaves out the largest step |
| | `first_leg_only` | counts the routes as far as the crossing only |
| | `legs_added` | adds the routes of the two legs, where they are to be multiplied |
| | `block_ignored` | counts every route, the crossing closed or not |
| | `through_given` | gives the routes that pass the crossing |
| | `positives_added` | adds every positive number, neighbours or not |
| | `whole_sum` | adds the whole list |
| | `largest_single` | gives the largest number alone |
| | `greedy_coins` | takes the largest coin as often as it goes, and then the next |
| | `largest_avoided` | never uses the largest coin |
| | `greedy_path` | steps to the better of the two neighbours each time, without looking further |
| | `row_maxima` | takes the largest number of every row, whether they hang together or not |
| | `run_only` | asks for the numbers to be neighbours in the list |
| | `greedy_from_first` | starts with the first number and takes every later number that is larger than the last one taken |
| | `greedy_by_value` | takes the most valuable item that still fits, again and again |
| | `bag_filled` | fills the bag as full as it can, whatever the values |
| | `start_not_counted` | leaves out the cost of the square where the path starts |
| `stacks_queues.rhm` | `other_container` | takes the items out in the order of the other container: the newest first from a queue, or the oldest first from a stack |
| | `last_put` | gives the number that was put in last |
| | `operands_reversed` | turns each subtraction round, taking the number on top of the stack as the one to take from |
| | `left_to_right` | applies the operators one after another to the numbers from the left, whatever their places |
| | `no_wrap` | counts on past the last slot, without going round to slot 0 |
| | `front_moved_back` | moves the front backwards |
| | `removals_subtracted` | takes the items that left off the place of the next item |
| | `infix_order` | reads the expression as if the operators stood between the numbers, the multiplication first |
| | `idle_time_ignored` | takes the clerk to be busy from the first arrival on without a break |
| | `own_service_added` | adds the customer's own time of service to the wait |
| | `no_waiting` | lets the customer be served on arrival |
| | `services_added` | adds up the times of service, as if the clerk were never idle |
| `hashing.rhm` | `quotient_given` | gives the quotient of the division, not the remainder |
| | `last_digit` | takes the last digit of the key |
| | `ratio_inverted` | divides the slots by the keys |
| | `empty_share` | gives the share of the slots that are empty |
| | `keys_counted` | counts the keys, as if each had a slot of its own |
| | `collisions_given` | counts the keys that come to a slot which already has one |
| | `no_probing` | leaves every key in the slot it belongs to, full or not |
| | `one_step_only` | looks one slot further and stops there, free or not |
| | `steps_only` | counts the steps past the first slot, and not the first slot itself |
| | `empty_not_counted` | does not count the empty slot that ends the search |
| | `home_only` | looks at the slot where the key belongs and nowhere else |
| | `whole_table` | looks through the whole table |
| `lenses.rhm` | `distances_subtracted` | takes the focal length from the distance of the object |
| | `reciprocals_added` | adds the reciprocals of the distance of the object and of the focal length, where one is to be taken from the other |
| | `not_inverted` | adds or subtracts the reciprocals and does not turn the result over |
| | `distances_added` | adds the two distances |
| | `mean_taken` | takes the mean of the two distances |
| | `centimetres_kept` | leaves out the factor 100 between centimetres and metres |
| | `ratio_inverted` | turns the ratio over |
| | `focal_ratio` | divides the focal length by the distance of the object, not by the distance of the object beyond the focus |
| | `focal_lengths_added` | adds the two focal lengths |
| | `sign_ignored` | treats the diverging lens as a converging one |
| | `radius_as_focal` | takes the radius of the mirror for its focal length |
| | `image_distance_given` | gives the distance of the image |
| | `same_side_assumed` | takes the image to be on the same side as the object, as for a magnifying glass |
| | `focal_given` | gives the focal length |
| | `half_distance` | puts the lens half way between the object and the screen |
| | `separation_ignored` | takes the first image at its distance from the first lens, and forgets the distance between the lenses |
| | `lenses_combined` | puts the two lenses together as if they touched |
| `units.rhm` | `factor_inverted` | multiplies by the factor where it is to be divided by, or the other way round |
| | `hour_as_sixty` | takes an hour to have 60 seconds |
| | `factor_not_squared` | uses the factor for lengths, without squaring it |
| | `factor_not_cubed` | uses the factor for lengths, without cubing it |
| | `mass_only` | changes the unit of mass and leaves the unit of volume |
| | `volume_only` | changes the unit of volume and leaves the other unit |
| | `time_only` | changes the unit of time and leaves the unit of volume |
| | `hundred_forgotten` | leaves out the hundred kilometres |
| | `not_inverted` | divides by 100 and does not turn the ratio over |
| | `scale_not_squared` | multiplies by the scale once, as for a length |
| | `length_factor_only` | takes a square metre to have 100 square centimetres |
| | `millilitres_kept` | leaves the millilitres as they are |
| | `speed_not_converted` | leaves the speed in kilometres per hour |
| `waves.rhm` | `divided_for_multiplied` | divides the frequency by the wavelength, where the two are to be multiplied |
| | `multiplied_for_divided` | multiplies the two quantities, where one is to be divided by the other |
| | `ratio_inverted` | turns the ratio over |
| | `return_trip_forgotten` | forgets that the sound goes there and back |
| | `two_forgotten` | takes the string to hold a whole wave, where it holds half a wave |
| | `fundamental_given` | gives the lowest note, whatever harmonic is asked |
| | `centimetres_kept` | leaves the length in centimetres |
| | `other_pipe_rule` | uses the rule of the other kind of pipe |
| | `length_as_wavelength` | takes the length of the pipe for the wavelength |
| | `wrong_side` | goes to the wrong side of the note of the fork |
| | `beats_doubled` | takes the number of beats for half the difference of the two notes |
| | `index_multiplied` | multiplies by the refractive index, where it is to be divided by |
| | `inverse_linear` | lets the loudness change with the distance, not with its square |
| | `grows_with_distance` | lets the sound grow louder further away |
| | `direction_reversed` | moves the siren the other way |
| | `observer_formula` | uses the rule for a listener who moves and a siren that stands still |
| | `difference_as_wavelength` | takes the distance between the two lengths for a whole wavelength |
| | `first_length_only` | takes the first length for a quarter of a wavelength exactly |
| | `neighbours_rule_confused` | uses the rule of the other resonator: half the difference for a string, or the whole difference for a pipe closed at one end |
| `gas_laws.rhm` | `direct_proportion` | takes the volume to grow with the pressure, or the pressure with the volume |
| | `celsius_used` | uses the temperatures in degrees Celsius as they stand |
| | `inverse_proportion` | takes the gas to shrink, or its pressure to fall, as it is warmed |
| | `ratio_of_two` | divides the amount of one gas by the amount of the other |
| | `equal_shares` | gives each gas an equal share of the pressure |
| | `kelvin_given` | gives the temperature in kelvin |
| | `temperature_ignored` | leaves the change of temperature out |
| | `pressures_averaged` | takes the mean of the two pressures, whatever the volumes |
| | `pressures_added` | adds the two pressures |
| | `remaining_given` | gives the share of the gas that stays |
| | `atmosphere_forgotten` | leaves out the pressure of the air on the water |
| `heat.rhm` | `offset_forgotten` | leaves the 32 of the Fahrenheit scale out |
| | `offset_misplaced` | adds the 32 before multiplying, or takes it away after dividing |
| | `scale_upside_down` | multiplies by 5/9 where 9/5 is wanted, or the other way round |
| | `final_temperature_used` | uses the temperature reached where the rise in temperature is wanted |
| | `unit_not_changed` | leaves the answer in the unit of the working: joules, seconds or metres |
| | `rise_given` | gives the rise in temperature, not the temperature reached |
| | `mass_forgotten` | leaves the mass out |
| | `grams_not_converted` | uses a mass in grams as if it were in kilograms |
| | `temperatures_averaged` | takes the mean of the two temperatures |
| | `masses_swapped` | weighs each temperature by the mass of the other body |
| | `melting_forgotten` | leaves out the heat that melts the ice |
| | `warming_forgotten` | leaves out the heat that warms the water |
| | `units_mixed` | adds a heat in joules to a heat in kilojoules |
| | `capacities_ignored` | weighs the temperatures by the masses alone, as if both bodies had the same heat capacity |
| | `meltwater_forgotten` | does not warm the melted ice |
| | `loss_given` | gives the share of the energy that is lost |
| `fluids.rhm` | `ratio_inverted` | turns the ratio over |
| | `divided_for_multiplied` | divides one quantity by the other, where they are to be multiplied |
| | `multiplied_for_divided` | multiplies the two quantities, where one is to be divided by the other |
| | `gravity_forgotten` | uses a mass in kilograms as if it were a force in newtons |
| | `pascals_kept` | leaves the pressure in pascals |
| | `atmosphere_forgotten` | leaves out the pressure of the air |
| | `units_mixed` | adds a pressure in pascals to one in kilopascals |
| | `upthrust_forgotten` | leaves out the upthrust of the water |
| | `upthrust_given` | gives the upthrust, not the pull in the string |
| | `above_given` | gives the share that is above the surface |
| | `direct_proportion` | lets the denser liquid stand higher |
| | `not_squared` | uses the ratio of the diameters, where the ratio of the areas is wanted |
| | `weights_divided` | divides the weight in air by the weight in water |
| | `loss_over_weight` | divides the loss of weight by the weight in air |
| | `own_weight_forgotten` | leaves out the weight of the raft itself |
| | `raft_mass_given` | gives the mass of the raft |
| `logarithmic_scales.rhm` | `ten_forgotten` | gives the number of factors of 10, where each of them is 10 decibels |
| | `twenty_used` | counts 20 decibels for every factor of 10 in the power |
| | `exponent_given` | gives the number of factors of 10, not the number that they make |
| | `factors_added` | adds the factor once for every step of the scale, where the factors are to be multiplied |
| | `zeros_counted` | counts the zeros after the decimal point |
| | `ratio_given` | gives the ratio of the two frequencies |
| | `ratio_halved` | halves the ratio of the two frequencies |
| | `octaves_doubled` | multiplies the frequency by twice the number of octaves |
| | `levels_added` | adds the levels of the machines |
| | `inverse_linear` | lets the power fall with the distance, not with its square |
| | `direction_reversed` | takes the sound to be louder further away |
| | `level_divided` | divides the level by the number of times the distance has grown |
| | `scale_reversed` | reads the scale the wrong way round |
| | `ph_divided` | divides the pH by the number of times the volume has grown |
| | `linear_axis` | reads the axis as one with even steps |
| | `volume_forgotten` | leaves the volume out |
| | `moles_given` | gives the amount in moles |
| | `rules_exchanged` | uses the rule for the movement of the ground where the energy is asked, or the other way round |
| | `picowatts_kept` | leaves the power in picowatts |
| `radioactivity.rhm` | `halvings_added` | multiplies or divides by twice the number of half-lives, where the amount is doubled or halved that many times |
| | `decayed_given` | gives the part that has decayed, not the part that is left |
| | `factor_as_count` | takes the factor of the fall for the number of half-lives |
| | `alpha_miscounted` | takes 4 from the protons or from the neutrons for an alpha particle, or 2 from the two together |
| | `beta_reversed` | takes a proton to turn into a neutron |
| | `nucleon_lost` | takes the nucleus to lose a nucleon with the beta particle |
| | `time_run_forward` | lets the source decay further, where an earlier time is asked |
| | `background_halved` | halves the background with the rest of the reading |
| | `background_left_out` | leaves the background out of the reading |
| | `nucleons_halved` | takes an alpha particle to carry 2 nucleons |
| | `protons_alone` | finds the alpha particles from the proton numbers alone |
| | `proton_change_given` | gives the fall of the proton number |
| | `alphas_given` | gives the number of alpha particles |
| | `half_lives_ratio` | gives the ratio of the two half-lives |
| | `ratio_inverted` | turns the ratio over |
| | `left_given` | gives what is left at the end of the interval |
| | `interval_from_start` | takes the whole sample to be there when the interval starts |
| | `proportional_time` | lets the factor of the fall grow in proportion to the time |
| | `first_factor_again` | divides by the first factor again, whatever the time |
| `refraction.rhm` | `ratio_inverted` | turns the ratio over |
| | `index_multiplied` | multiplies by the refractive index, where it is to be divided by |
| | `index_divided` | divides by the refractive index, where it is to be multiplied by |
| | `air_assumed` | takes the other material to be air |
| | `whole_time_given` | gives the whole time that the light takes in the fibre, not the time it loses |
| | `air_time_given` | gives the time that the light would take in air, not the time it loses |
| | `lower_layer_unchanged` | leaves the thickness of the block as it is |
| | `one_index` | uses the refractive index of the liquid for the block too |
| `electromagnetism.rhm` | `centimetres_kept` | uses a length in centimetres as if it were in metres |
| | `ratio_inverted` | turns the ratio over |
| | `voltage_rule` | uses the rule for the voltages, where the currents go the other way round |
| | `turns_forgotten` | leaves out the number of turns of the coil |
| | `final_flux_used` | uses the final flux, not the change of the flux |
| | `emf_given` | gives the voltage across the rod, not the current |
| | `sine_forgotten` | leaves out the sine of the angle |
| | `efficiency_forgotten` | leaves out the efficiency |
| | `efficiency_divided` | divides by the efficiency, where it is to be multiplied by |
| | `voltage_drop_given` | gives the drop in voltage along the cable, not the power lost |
| | `line_voltage_used` | uses the voltage of the line, where the drop in voltage along the cable is wanted |
| | `resistance_forgotten` | leaves the resistance of the circuit out |
| `solutions.rhm` | `cm3_kept` | uses a volume in cubic centimetres as if it were in litres |
| | `molar_mass_multiplied` | multiplies by the molar mass, where it is to be divided by |
| | `molar_mass_divided` | divides by the molar mass, where it is to be multiplied by |
| | `ratio_inverted` | turns the ratio over |
| | `water_as_total` | takes the water that is added to be the whole volume |
| | `total_given` | gives the whole volume of the diluted solution, not the water to add |
| | `moles_given` | gives the amount in moles, not the mass |
| | `concentrations_averaged` | takes the mean of the two concentrations |
| | `concentrations_added` | adds the two concentrations |
| | `reacting_ratio_forgotten` | takes one mole of the acid to react with one mole of the base |
| | `factors_added` | divides by the dilution factor times the number of dilutions |
| | `grams_per_litre_given` | gives the mass of the substance in a litre, not the amount in moles |
| `projectiles.rhm` | `sine_cosine_swapped` | exchanges the sine and the cosine of the angle |
| | `whole_flight_given` | gives the time of the whole flight, not the time to the top |
| | `time_to_top_given` | gives the time to the top, not the time of the whole flight |
| | `half_forgotten` | leaves out the half in the distance fallen, one half of g t squared |
| | `gravity_forgotten` | leaves out gravity |
| | `vertical_given` | gives the upward part of the velocity, not the speed at the top |
| | `speed_used` | uses the whole speed for the motion along the ground |
| | `cliff_ignored` | leaves the cliff out, as if the ball landed at the height it started from |
| `electrostatics.rhm` | `not_squared` | divides by the distance, where its square is wanted |
| | `centimetres_kept` | uses a distance in centimetres as if it were in metres |
| | `prefixes_ignored` | uses millinewtons and microcoulombs as if they were newtons and coulombs |
| | `direction_reversed` | lets the force grow as the charges move apart |
| | `squared_distance` | divides the potential by the square of the distance, as for a field |
| | `millimetres_kept` | uses a distance in millimetres as if it were in metres |
| | `voltage_used` | uses the voltage between the plates, where the field is wanted |
| | `forces_added` | adds the two forces, though they push opposite ways |
| | `other_charge` | gives the distance from the other charge |
| | `not_rooted` | does not take the square root of the ratio of the charges |
| | `square_given` | gives the square of the speed |
| | `energy_given` | gives the energy that the charge gains, not its speed |
| `stoichiometry.rhm` | `subscripts_ignored` | counts each element of the formula once, leaving out the small numbers |
| | `ratio_ignored` | leaves out the numbers in front of the formulas, as if the substances reacted one to one |
| | `ratio_inverted` | turns the ratio of the equation over |
| | `divided_for_multiplied` | divides by the volume of a mole, where it is to be multiplied by |
| | `multiplied_for_divided` | multiplies by the volume of a mole, where it is to be divided by |
| | `dm3_kept` | leaves the volume in cubic decimetres |
| | `masses_in_ratio` | puts the masses, not the amounts in moles, in the ratio of the equation |
| | `wrong_molar_mass` | divides the mass by the molar mass of the gas, not of the substance weighed |
| | `reactant_mass_used` | divides by the mass of the reactant, not by the mass of product expected |
| | `excess_used` | works from the reactant that is in excess, not from the one that runs out |
| | `whole_excess_given` | gives the whole mass of the reactant in excess, not the mass left over |
| | `yield_forgotten` | leaves out the yield |
| | `yield_divided` | divides by the yield, where it is to be multiplied by |
| `clock_calendar.rhm` | `hundred_minutes` | reckons with the times as if an hour had 100 minutes |
| | `other_hand` | gives the angle that the other hand turns through |
| | `midnight_forgotten` | takes the earlier time of day from the later one, leaving out midnight |
| | `thirty_day_months` | gives every month 30 days |
| | `both_ends_counted` | counts the first day as well as the last |
| | `twelve_hour_day` | counts a day as 12 hours |
| | `seconds_kept` | leaves the answer in seconds |
| | `every_fourth_year` | counts every fourth year as a leap year, the years that end in 00 too |
| | `four_hundred_forgotten` | leaves out the year 2000, though it divides by 400 |
| | `hour_hand_still` | leaves the hour hand at the hour, as if it did not move with the minutes |
| | `larger_angle_given` | gives the larger of the two angles between the hands |
| | `zone_forgotten` | leaves out the difference between the clocks of the two cities |
| | `zone_reversed` | uses the difference between the clocks the wrong way round |
| | `first_day_counted` | counts the first date as one of the days that pass |
| `moments.rhm` | `centimetres_kept` | uses the centimetres as they are, without changing them to metres |
| | `force_divided` | divides the force by the distance, where it is to be multiplied |
| | `ratio_inverted` | turns the ratio of the two loads or distances over |
| | `second_load_forgotten` | leaves out the second load |
| | `halfway_taken` | puts both loads halfway between the places where they stand |
| | `other_support` | gives the force of the other support |
| | `load_halved` | shares the load equally between the two supports |
| | `sine_forgotten` | leaves out the sine, as if the force were at right angles |
| | `cosine_used` | uses the cosine of the angle, where the sine is needed |
| | `middle_taken` | takes the point in the middle |
| | `total_not_divided` | does not divide by the whole mass |
| | `beam_weight_forgotten` | leaves out the weight of the beam |
| | `whole_beam_weight` | puts the whole weight of the beam on the one support |
| | `weight_at_end` | puts the weight of the beam at its far end |
| | `middle_from_end` | measures the middle of the beam from its end, not from the pivot |
| | `measured_from_join` | measures the middle of the second rectangle from the join, not from the left edge |
| `trig_identities.rhm` | `sign_reversed` | takes the two terms of the formula with the opposite signs |
| | `one_left_out` | leaves out the 1 of the formula |
| | `value_multiplied` | multiplies the value, where it is the angle that is multiplied |
| | `coefficients_added` | adds the two coefficients, as if sine and cosine were largest together |
| | `root_forgotten` | adds the squares of the coefficients and does not take the square root |
| | `larger_coefficient` | gives the larger of the two coefficients |
| | `sum_for_difference` | takes the sum of the angles for the difference, or the difference for the sum |
| | `other_function_angle` | gives the angle that fits the other function |
| | `product_given` | gives sin x cos x, not twice the product |
| | `other_square` | gives the square of the other function |
| | `half_forgotten` | leaves out the factor one half |
| | `other_product` | gives the product of the other two functions |
| | `values_multiplied` | multiplies the two values given |
| | `square_added` | adds the square in the denominator, where it is to be taken away |
| | `three_four_exchanged` | exchanges the 3 and the 4 of the formula |
| | `square_for_cube` | squares the value, where it is to be cubed |
| | `powers_sum_to_one` | takes the sum to be 1, as it is for the squares |
| | `whole_square_taken` | takes the whole of the square away from 1, not a part of it |
| | `other_function` | gives the other one of sine and cosine |
| | `denominator_left_out` | leaves out the denominator |
| `memory_systems.rhm` | `hits_and_misses` | takes the hits for the misses, or the misses for the hits |
| | `cache_time_forgotten` | leaves out the time of the cache itself |
| | `prefix_forgotten` | leaves out the prefix of the size, as if it were a number of bytes |
| | `bits_addressed` | gives every bit an address of its own, not every byte |
| | `thousand_bytes` | takes 1 KiB for 1000 bytes |
| | `offset_forgotten` | leaves out the offset |
| | `bytes_indexed` | gives every byte of the cache an index, not every block |
| | `tag_and_index` | gives the bits of the index for those of the tag, or the other way round |
| | `address_for_block` | uses the address itself, not the number of its memory block |
| | `memory_block_given` | gives the number of the memory block |
| | `offset_given` | gives the place within the block or the page |
| | `whole_address_added` | adds the whole virtual address, not the offset alone |
| | `blocks_stay` | takes a block that was read once to stay in the cache |
| | `other_replacement` | uses the other rule: oldest for least recently used, or the other way round |
| | `first_loads_not_counted` | does not count the first three page faults, which fill the empty frames |
| | `rates_not_multiplied` | takes the second rate as a share of all accesses |
| | `second_cache_forgotten` | goes to the memory after every miss of the first cache |
| `circular_motion.rhm` | `centimetres_kept` | uses the centimetres as they are, without changing them to metres |
| | `speed_not_squared` | leaves the speed as it is, where its square is needed |
| | `half_taken` | takes half of it, as if it were a kinetic energy |
| | `mass_forgotten` | leaves out the mass, and gives the acceleration |
| | `force_grows` | lets the force grow with the distance, where it falls |
| | `distance_not_squared` | lets gravitation fall with the distance, not with its square |
| | `radius_forgotten` | leaves out the radius of the planet |
| | `root_forgotten` | gives the square of the speed |
| | `radius_divided` | divides by the radius, where it is to be multiplied |
| | `height_for_distance` | measures from the ground, not from the centre of the planet |
| | `weight_forgotten` | leaves out the weight |
| | `weight_wrong_way` | counts the weight the wrong way |
| | `period_with_distance` | takes the period to grow in proportion to the distance |
| | `other_body` | gives the distance from the other body |
| `ip_networks.rhm` | `kept_counted` | counts the two addresses that no computer can have |
| | `prefix_for_rest` | uses the length of the prefix, not the number of the bits after it |
| | `mask_reversed` | gives the bits after the prefix, not those of the prefix |
| | `block_size_given` | gives the size of the block of addresses |
| | `difference_given` | gives the difference of the two prefixes |
| | `doubled` | multiplies the difference by 2, where 2 is to be raised to it |
| | `starts_at_zero` | takes every network to start at 0 |
| | `ends_at_255` | takes every network to end at 255 |
| | `next_network` | gives the start of the next network |
| | `place_given` | gives the place of the address within the network |
| | `other_end` | gives the first address for the last one, or the last for the first |
| | `rest_given` | gives the number of the bits after the prefix |
| | `one_bit_short` | takes one bit too few |
| | `bits_taken_off` | takes the bits off the prefix, where they are to be added |
| | `last_forgotten` | leaves out the last of the three networks |
| | `third_number_forgotten` | looks at the last number of the address only |
| | `counted_from_one` | counts the networks from 1, not from 0 |
| | `first_that_fits` | takes the first route in the table that fits |
| | `widest_taken` | takes the route with the shortest prefix that fits |
| `bearings.rhm` | `taken_from_360` | takes the bearing away from 360 degrees |
| | `taken_from_180` | takes the bearing away from 180 degrees, where it is to be added |
| | `other_side` | turns to the other side |
| | `full_turn_kept` | leaves the full turn in, or a bearing below 0 |
| | `centimetres_as_metres` | takes 1000 centimetres for a kilometre, as if they were metres |
| | `long_way_round` | gives the angle the long way round |
| | `north_and_east` | gives the way north for the way east, or the other way round |
| | `distances_added` | adds the two distances, as if they lay on one line |
| | `root_forgotten` | does not take the root |
| | `scale_not_squared` | uses the scale of a length for an area |
| | `turn_given` | gives the turn, not the angle between the two legs |
| | `way_out_given` | gives the bearing from the start, not the one back to it |
| | `last_leg_reversed` | goes back along the last leg |
| | `time_forgotten` | leaves out the time |
| `genetics.rhm` | `other_trait` | counts those that show the other trait |
| | `pure_counted_too` | counts all that show the dominant trait, the pure ones too |
| | `both_carriers` | works as if both parents were carriers |
| | `partner_given` | gives the share of the base that it is paired with |
| | `rest_not_halved` | gives the other two bases together |
| | `stop_forgotten` | leaves out the stop codon |
| | `one_base_each` | counts one base for an amino acid, not three |
| | `carriers_left_out` | leaves out the alleles that the carriers have |
| | `carriers_counted_whole` | counts a carrier as if it had the allele twice |
| | `first_gene_only` | looks at the first gene only |
| | `same_ratio_always` | takes the ratio 9 : 3 : 3 : 1, which needs two parents that carry both genes |
| | `two_forgotten` | leaves out the factor 2, though the allele can come from either parent |
| | `root_not_taken` | takes the share of the ill for the share of the allele |
| | `free_of_it` | gives those who do not have the allele at all |
| | `orders_forgotten` | works out one order of the children only |
| | `health_not_used` | takes one half, and does not use that the woman is healthy |
| | `quarter_forgotten` | leaves out that only one child in four of two carriers is ill |
| | `one_class_only` | counts one of the two classes of recombinants |
| | `compared_with_others` | divides by the other offspring, not by all |
| `simple_machines.rhm` | `ratio_inverted` | turns the ratio over |
| | `ropes_multiplied` | multiplies by the number of ropes, where it is to be divided |
| | `ropes_divided` | divides by the number of ropes, where it is to be multiplied |
| | `lost_share` | gives the share of the work that is lost |
| | `forces_compared` | compares the two forces, and leaves out how far they act |
| | `efficiency_forgotten` | leaves out the efficiency |
| | `efficiency_multiplied` | multiplies by the efficiency, where it is to be divided |
| | `second_pair_forgotten` | leaves out the second pair of gears |
| | `gears_forgotten` | leaves out the gears |
| | `gears_wrong_way` | lets the gears make the work harder, not easier |
| | `friction_added` | adds the pull of the weight, where it is to be taken away |
| | `base_for_height` | takes the base of the ramp for its height |
| | `efficiencies_averaged` | takes the mean of the two efficiencies, where they are to be multiplied |
| | `second_efficiency_forgotten` | leaves out the second efficiency |
| | `mass_for_weight` | takes the mass for the weight |
| `scheduling.rhm` | `run_time_counted` | counts the time that the jobs run, not only the time that they wait |
| | `total_not_divided` | gives the total, and does not divide it by the number of jobs |
| | `switch_share` | gives the share of the time that the switches take |
| | `switch_inside` | takes the switch out of the turn, where it comes on top of it |
| | `sums_divided` | adds the times and the periods first, and then divides |
| | `shares_averaged` | takes the mean of the two shares, where they are to be added |
| | `order_kept` | does the jobs in the order in which they are given |
| | `arrivals_forgotten` | works as if all the jobs came at time 0 |
| | `serial_part_shared` | shares out the whole program, the part too that one processor must do |
| | `serial_part_left_out` | leaves out the part that one processor must do |
| | `run_to_end` | lets every job run to its end once it is started |
| | `wait_given` | gives the time that the job waits, not the time at which it ends |
| | `tasks_added` | adds up all the tasks, as if none could be done beside another |
| | `shortest_way` | takes the shortest way through the tasks, not the longest |
| | `given_out_in_turn` | gives the jobs to the two machines in turn |
| | `work_halved` | shares the work equally, as if a job could be split |

An integral question of `calculus.rhm`, a modulus question of `complex.rhm`
and a factoring question list none: their answers are not computed from the
values these mistakes change. In the grammars from the sixth batch on a
mistake is listed with the forms it can be made in: a curve with
no product term has no product rule to miss, and only the question that
shows a transition matrix can have it read the wrong way round.

## What a user can write in one file

Several question forms sharing the question-level randoms, as every grammar
with more than one `Q ->` rule shows; forms that need different WeBWorK
contexts (`pg_context`); questions with several answer blanks (`{answer
...}` in the prompt); and productions shared with other files (`include`).
`polynomial_core.rhm` is a library of productions with no question of its
own; `factoring.rhm`, `polynomial_expand.rhm` and `polynomial_forms.rhm` include
it. See `RHEMA_LANGUAGE_EXTENSIONS.md`.
