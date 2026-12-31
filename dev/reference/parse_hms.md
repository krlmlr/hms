# Parsing hms values

These functions convert character vectors to objects of the
[hms](https://hms.tidyverse.org/dev/reference/hms.md) class. `NA` values
are supported.

`parse_hms()` accepts values of the form `"HH:MM:SS"`, with optional
fractional seconds.

`parse_hm()` accepts values of the form `"HH:MM"`.

## Usage

``` r
parse_hms(x)

parse_hm(x)
```

## Arguments

- x:

  A character vector

## Value

An object of class
[hms](https://hms.tidyverse.org/dev/reference/hms.md).

## Details

Parsing uses [`strptime()`](https://rdrr.io/r/base/strptime.html), see
there for details.

Durations of more than a day, such as `"25:00:00"`, and negative ones
result in `NA`. Parse durations of more than a day with
[`lubridate::hms()`](https://lubridate.tidyverse.org/reference/hms.html),
see the examples. Do not use it for negative durations, see
<https://github.com/tidyverse/lubridate/issues/511> for the explanation.

## Examples

``` r
parse_hms("12:34:56")
#> 12:34:56
parse_hms("12:34:56.789")
#> 12:34:56.789

# Input on a 12-hour clock
as_hms(strptime("01:00:00 PM", format = "%I:%M:%S %p", tz = "UTC"))
#> 13:00:00

# Durations of more than a day
as_hms(lubridate::hms("25:00:00"))
#> 25:00:00
parse_hm("12:34")
#> 12:34:00
```
