#' Parsing hms values
#'
#' @description
#' These functions convert character vectors to objects of the [hms] class.
#' `NA` values are supported.
#'
#' `parse_hms()` accepts values of the form `"HH:MM:SS"`, with optional fractional seconds.
#'
#' @details
#' The hours are a count that is not limited to a day and may have more than two digits,
#' so that `"25:00:00"` is parsed as 25 hours.
#' A leading minus sign gives a negative value, as in `"-01:00:00"`,
#' and may be separated from the hours by whitespace.
#' Hours with more than nine digits result in `NA`.
#' Within this range, the output of [format()] for an hms value is parsed back to that value,
#' up to the fractional seconds that [format()] rounds.
#' Minutes and seconds of 60 or more are not supported.
#' Input that cannot be read as a time results in `NA`.
#'
#' Markers of a 12-hour clock such as `"AM"` and `"PM"` are not interpreted.
#' Text that follows the time is ignored,
#' so that `"01:00:00 PM"` is parsed as `01:00:00`, without a warning.
#' To convert such input, parse it with [strptime()],
#' using the `%I` and `%p` conversion specifications,
#' and pass the result to [as_hms()].
#' `%p` matches the AM/PM markers of the current locale (see [strptime()]),
#' so such input may give `NA` in a locale with other markers.
#' @param x A character vector
#' @return An object of class [hms].
#'
#' @export
#' @examples
#' parse_hms("12:34:56")
#' parse_hms("12:34:56.789")
#'
#' # More than 24 hours and negative values
#' parse_hms(c("25:00:00", "-01:00:00"))
#'
#' # Markers of a 12-hour clock are not interpreted
#' parse_hms("01:00:00 PM")
#' # Use strptime() for such input
#' as_hms(strptime("01:00:00 PM", format = "%I:%M:%S %p", tz = "UTC"))
parse_hms <- function(x) {
  parse_time(x, format = "%H:%M:%OS")
}

#' @rdname parse_hms
#' @description
#' `parse_hm()` accepts values of the form `"HH:MM"`.
#' @export
#' @examples
#' parse_hm("12:34")
#' parse_hm("25:00")
parse_hm <- function(x) {
  parse_time(x, format = "%H:%M")
}

parse_time <- function(x, format) {
  if (length(x) == 0) {
    return(hms())
  }

  x <- as.character(x)
  ret <- parse_time_strptime(x, format)

  # `strptime()` reads at most 24 hours and no sign.
  # Only strings that it rejects are read a second time,
  # so that every string that it accepts keeps its value.
  failed <- which(is.na(ret) & !is.na(x))
  if (length(failed) > 0) {
    ret[failed] <- parse_time_long(x[failed], format)
  }

  ret
}

parse_time_strptime <- function(x, format) {
  parsed <- strptime(
    paste0("1970-01-01 ", x),
    format = paste0("%Y-%m-%d ", format),
    tz = "UTC"
  )
  hms(
    seconds = parsed$sec,
    minutes = parsed$min,
    hours = parsed$hour + (parsed$mday - 1L) * 24L
  )
}

# Hours with more digits are not read,
# so that the hours, the minutes and the seconds are represented exactly together.
max_hour_digits <- 9L

# Reads the sign and the hours at the start of `x`,
# and leaves the minutes and the seconds that follow to `strptime()`.
# `format()` pads the hours after the sign if the widths differ.
parse_time_long <- function(x, format) {
  out <- rep(NA_real_, length(x))

  sign_rx <- "^[[:space:]]*-?[[:space:]]*"
  prefix_length <- attr(
    regexpr(paste0(sign_rx, "[0-9]+:"), x),
    "match.length"
  )
  long <- which(!is.na(prefix_length) & prefix_length > 0L)
  if (length(long) == 0) {
    return(new_hms(out))
  }

  x <- x[long]
  prefix_length <- prefix_length[long]

  prefix <- substr(x, 1L, prefix_length - 1L)
  negative <- grepl("-", prefix, fixed = TRUE)
  digits <- sub(sign_rx, "", prefix)
  hours <- as.numeric(digits)
  hours[nchar(digits) > max_hour_digits] <- NA_real_

  rest <- substr(x, prefix_length + 1L, nchar(x))
  seconds <- vec_data(parse_time_strptime(paste0("00:", rest), format))

  # `strptime()` reads the 60 of a leap second, and turns larger values into 0.
  if (grepl("%OS", format, fixed = TRUE)) {
    minutes_rx <- "^[[:space:]]*[0-9]+:[[:space:]]*"
    upto_length <- attr(
      regexpr(paste0(minutes_rx, "[0-9]+"), rest),
      "match.length"
    )
    whole <- sub(minutes_rx, "", substr(rest, 1L, pmax(upto_length, 0L)))
    too_large <- which(upto_length > 0L & as.numeric(whole) >= 60)
    seconds[too_large] <- NA_real_
  }

  value <- hours * 3600 + seconds
  value[negative] <- -value[negative]
  value[!is.finite(value)] <- NA_real_

  out[long] <- value
  new_hms(out)
}
