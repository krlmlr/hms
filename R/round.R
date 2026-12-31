#' Round an hms object
#'
#' Convenience functions to round to a multiple of seconds or digits.
#' @param x A vector of class [hms]
#' @param secs Multiple of seconds, a positive numeric.
#'   Values less than one are supported.
#'   An [hms] or [difftime] object is also accepted
#'   and converted to seconds according to its units.
#' @param digits Number of digits, a single whole number.
#'   Negative numbers are supported,
#'   see [digits_to_secs()] for how digits map to seconds.
#' @return The input, rounded or truncated to the nearest multiple of `secs` (or number of `digits`)
#' @seealso [digits_to_secs()]
#' @export
#' @examples
#' round_hms(as_hms("12:34:56"), 5)
#' round_hms(as_hms("12:34:56"), 60)
#' round_hms(as_hms("12:34:56.78"), 0.25)
#' round_hms(as_hms("12:34:56"), hms(minutes = 1))
#' round_hms(as_hms("12:34:56"), as.difftime(15, units = "mins"))
#' round_hms(as_hms("12:34:56.78"), digits = 1)
#' round_hms(as_hms("12:34:56.78"), digits = -2)
round_hms <- function(x, secs = NULL, digits = NULL) {
  secs <- secs_or_digits(secs, digits)

  vec_restore(round(as.numeric(x) / secs) * secs, x)
}

#' @rdname round_hms
#' @export
#' @examples
#' trunc_hms(as_hms("12:34:56"), 60)
trunc_hms <- function(x, secs = NULL, digits = NULL) {
  secs <- secs_or_digits(secs, digits)

  vec_restore(trunc(as.numeric(x) / secs) * secs, x)
}

#' @rdname round_hms
#' @export
#' @examples
#' ceiling_hms(as_hms("12:34:56"), 60)
ceiling_hms <- function(x, secs = NULL, digits = NULL) {
  secs <- secs_or_digits(secs, digits)

  vec_restore(ceiling(as.numeric(x) / secs) * secs, x)
}

#' @rdname round_hms
#' @export
#' @examples
#' floor_hms(as_hms("12:34:56"), 60)
floor_hms <- function(x, secs = NULL, digits = NULL) {
  secs <- secs_or_digits(secs, digits)

  vec_restore(floor(as.numeric(x) / secs) * secs, x)
}

secs_or_digits <- function(secs, digits, call = caller_env()) {
  if (is.null(digits)) {
    if (is.null(secs)) {
      abort("Exactly one of `secs` or `digits` is required.", call = call)
    }

    # Division by a difftime is not defined, convert honoring the units.
    if (inherits(secs, "difftime")) {
      secs <- as.numeric(secs, units = "secs")
    }

    return(secs)
  }

  if (!is.null(secs)) {
    abort("Exactly one of `secs` or `digits` is required.", call = call)
  }

  # Unlike digits_to_secs(), infinite and classed `digits` are passed on,
  # because the rounding functions have always returned a value for some.
  if (!is_integerish(digits, n = 1) || is.na(digits)) {
    abort_digits(call = call)
  }

  digits_to_secs_impl(digits)
}

#' Convert digits to seconds
#'
#' Converts a number of digits to the corresponding multiple of seconds,
#' as used by the `digits` argument of [round_hms()], [trunc_hms()],
#' [ceiling_hms()] and [floor_hms()].
#'
#' Digits count positions in the `hh:mm:ss` display, starting from the
#' decimal point.
#' Positive values address fractions of a second, as in [round()].
#' Zero and negative values move left through seconds, minutes and hours.
#' Because a minute has 60 seconds and an hour has 60 minutes,
#' the step from tens of seconds to minutes
#' and from tens of minutes to hours is a factor of 6 rather than 10:
#'
#' | `digits` | Seconds | Rounds to nearest |
#' |---:|---:|:---|
#' | `2` | `0.01` | hundredth of a second |
#' | `1` | `0.1` | tenth of a second |
#' | `0` | `1` | second |
#' | `-1` | `10` | 10 seconds |
#' | `-2` | `60` | minute |
#' | `-3` | `600` | 10 minutes |
#' | `-4` | `3600` | hour |
#' | `-5` | `36000` | 10 hours |
#'
#' Below `-4`, each further step is a factor of 10.
#'
#' @param digits Number of digits, a single whole number.
#'   Negative numbers are supported.
#'   Missing and infinite values, vectors of a length other than one
#'   and classed objects such as factors and dates are an error.
#' @return A double vector of length one without attributes,
#'   the number of seconds that corresponds to `digits`.
#'   The result is `10^-digits` for `digits` of `-1` and above,
#'   `60` for `-2`, `600` for `-3`,
#'   and `3600 * 10^(-digits - 4)` for `-4` and below.
#'   It is positive and finite for `digits` between `-308` and `323`.
#'   Beyond that range it leaves the range of a double:
#'   the result is `0` for `digits` of `324` and above
#'   and `Inf` for `digits` of `-309` and below.
#' @seealso [round_hms()]
#' @export
#' @examples
#' digits_to_secs(1)
#' digits_to_secs(0)
#' digits_to_secs(-2)
#' digits_to_secs(-3)
#' digits_to_secs(-4)
#'
#' # These are equivalent:
#' round_hms(as_hms("12:34:56"), digits = -3)
#' round_hms(as_hms("12:34:56"), secs = digits_to_secs(-3))
digits_to_secs <- function(digits) {
  if (is.object(digits) || !is_integerish(digits, n = 1, finite = TRUE)) {
    abort_digits()
  }

  digits_to_secs_impl(as.numeric(digits))
}

digits_to_secs_impl <- function(digits) {
  if (digits >= -1) {
    secs <- 10^-digits
  } else if (digits == -2) {
    secs <- 60
  } else if (digits == -3) {
    secs <- 600
  } else if (digits <= -4) {
    secs <- 3600 * (10^(-digits - 4))
  }

  secs
}

abort_digits <- function(call = caller_env()) {
  abort("`digits` must be a single whole number.", call = call)
}
