# Convert digits to seconds

Converts a number of digits to the corresponding multiple of seconds, as
used by the `digits` argument of
[`round_hms()`](https://hms.tidyverse.org/dev/reference/round_hms.md),
[`trunc_hms()`](https://hms.tidyverse.org/dev/reference/round_hms.md),
[`ceiling_hms()`](https://hms.tidyverse.org/dev/reference/round_hms.md)
and
[`floor_hms()`](https://hms.tidyverse.org/dev/reference/round_hms.md).

## Usage

``` r
digits_to_secs(digits)
```

## Arguments

- digits:

  Number of digits, a single whole number. Negative numbers are
  supported. Missing and infinite values, vectors of a length other than
  one and classed objects such as factors and dates are an error.

## Value

A number of seconds, a double vector of length one.

## Details

Digits count positions in the `hh:mm:ss` display, starting from the
decimal point. Positive values address fractions of a second, as in
[`round()`](https://rdrr.io/r/base/Round.html). Zero and negative values
move left through seconds, minutes and hours. Because a minute has 60
seconds and an hour has 60 minutes, the step from tens of seconds to
minutes and from tens of minutes to hours is a factor of 6 rather than
10:

|          |         |                       |
|----------|---------|-----------------------|
| `digits` | Seconds | Rounds to nearest     |
| `2`      | `0.01`  | hundredth of a second |
| `1`      | `0.1`   | tenth of a second     |
| `0`      | `1`     | second                |
| `-1`     | `10`    | 10 seconds            |
| `-2`     | `60`    | minute                |
| `-3`     | `600`   | 10 minutes            |
| `-4`     | `3600`  | hour                  |
| `-5`     | `36000` | 10 hours              |

Below `-4`, each further step is a factor of 10.

## See also

[`round_hms()`](https://hms.tidyverse.org/dev/reference/round_hms.md)

## Examples

``` r
digits_to_secs(1)
#> [1] 0.1
digits_to_secs(0)
#> [1] 1
digits_to_secs(-2)
#> [1] 60
digits_to_secs(-3)
#> [1] 600
digits_to_secs(-4)
#> [1] 3600

# These are equivalent:
round_hms(as_hms("12:34:56"), digits = -3)
#> 12:30:00
round_hms(as_hms("12:34:56"), secs = digits_to_secs(-3))
#> 12:30:00
```
