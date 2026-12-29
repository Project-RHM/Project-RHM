# The question library

Rhema is installed with a library of grammars, in `share/rhema` beside the
command (in the repository, `generator/stdlib`). Every file can be run as it
is, imported into a file of your own (chapter 6 of the tutorial), or used in
a set. `rhema list FILE` shows what a file offers; the files themselves are
commented, and are the best examples of the language there are.

```text
$ rhema run calculus.rhm --question integral --set cost=5
$ rhema list logic_forms.rhm
```

The tables give, for each grammar, what it asks, what its difficulty budget
`cost` pays for, its default budget and the WeBWorK context of its answers.
Prices are per production: a sum that costs 1 and a product that costs 3
make `x + 2x \cdot \sin x` cost at least 4.

--8<-- "QUESTION_TYPES.md:tables"

## Mistakes

Ninety-eight grammars say what common mistakes lead to (chapter 9 of the tutorial).
`rhema run` lists them under each answer, and none of these grammars asks a
question in which a mistake changes the working and still gives the right
answer.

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

The mistakes of `calculus.rhm` concern its derivative questions; an
integral question lists none. `power_term_by_term` is declared in
`polynomial_core.rhm` and concerns a question that asks for the expansion;
`factoring.rhm` is built on the same productions and lists none. A modulus
question of `complex.rhm` lists none. In `probability.rhm` and
`binomial_theorem.rhm` a mistake is listed with the forms it can be made
in: a product of two independent probabilities, for one, has nothing to
count twice. The same holds for `implicit_differentiation.rhm`,
`markov_chain.rhm`, `regression.rhm` and `relations.rhm`: a curve with no
product term has no product rule to miss, and only the question that shows
a transition matrix can have it read the wrong way round.

## Libraries and examples

`polynomial_core.rhm`
:   The tree of polynomial factors that `factoring.rhm`,
    `polynomial_expand.rhm` and `polynomial_forms.rhm` are built on. It has
    no question of its own.

`matrix_core.rhm`
:   The matrices `A`, `B` and `C` that the linear algebra grammars use, in 2
    by 2 and 3 by 3 sizes.

`homework_set.rhm`
:   An assignment: two sets over four of the grammars above. Run it with
    `rhema run homework_set.rhm --run homework`.

## Named questions

Most grammars have one question, `main`. `calculus.rhm` also offers
`derivative` and `integral` separately, so that a set can ask for one
kind:

```rhema
3 of calc.derivative(cost ~ 6 spread 2)
1 of calc.integral(cost = 5)
```
