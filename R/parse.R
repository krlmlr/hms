#' Parsing hms values
#'
#' @description
#' These functions convert character vectors to objects of the [hms] class.
#' `NA` values are supported.
#'
#' `parse_hms()` accepts values of the form `"HH:MM:SS"`, with optional fractional seconds.
#'
#' @details
#' The hour is read on a 24-hour clock.
#' Values that do not match the format result in `NA`.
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
parse_hm <- function(x) {
  parse_time(x, format = "%H:%M")
}

parse_time <- function(x, format) {
  if (length(x) == 0) {
    return(hms())
  }

  parsed <- strptime(
    paste0("1970-01-01 ", as.character(x)),
    format = paste0("%Y-%m-%d ", format),
    tz = "UTC"
  )
  hms(
    seconds = parsed$sec,
    minutes = parsed$min,
    hours = parsed$hour + (parsed$mday - 1L) * 24L
  )
}
