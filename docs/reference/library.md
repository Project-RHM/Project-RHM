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

Sixty grammars say what common mistakes lead to (chapter 9 of the tutorial).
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
