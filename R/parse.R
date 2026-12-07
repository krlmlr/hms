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
#' Therefore, the output of [format()] for an hms value is parsed back to that value,
#' up to the fractional seconds that [format()] rounds.
#' Minutes of 60 or more result in `NA`.
#' Seconds of 60 or more are not supported:
#' they result in `NA`, except for a few values of up to 24 hours that [strptime()] reads.
#' Other values that do not match the format also result in `NA`.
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
  # `format()` pads the hours after the sign if the widths differ.
  # Only strings that it rejects are read a second time,
  # so that every string that it accepts keeps its value.
  prefix <- regexpr("^[[:space:]]*-?[[:space:]]*[0-9]+:", x)
  long <- which(is.na(ret) & !is.na(prefix) & prefix != -1L)
  if (length(long) > 0) {
    ret[long] <- parse_time_long(
      x[long],
      attr(prefix, "match.length")[long],
      format
    )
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

# Reads the sign and the hours in the first `prefix_length` characters of `x`,
# and leaves the minutes and the seconds that follow to `strptime()`.
parse_time_long <- function(x, prefix_length, format) {
  prefix <- substr(x, 1L, prefix_length - 1L)
  negative <- grepl("-", prefix, fixed = TRUE)
  hours <- as.numeric(sub("^[[:space:]]*-?[[:space:]]*", "", prefix))

  rest <- substr(x, prefix_length + 1L, nchar(x))
  seconds <- vec_data(parse_time_strptime(paste0("00:", rest), format))

  # `strptime()` reads the 60 of a leap second, and turns larger values into 0.
  if (grepl("%OS", format, fixed = TRUE)) {
    digits <- regmatches(
      rest,
      regexec("^[[:space:]]*[0-9]+:[[:space:]]*([0-9]+)", rest)
    )
    too_large <- vapply(
      digits,
      function(x) length(x) == 2L && as.numeric(x[[2L]]) >= 60,
      logical(1)
    )
    seconds[too_large] <- NA_real_
  }

  out <- hours * 3600 + seconds
  out[negative] <- -out[negative]
  new_hms(out)
}
