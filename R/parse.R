#' Parsing hms values
#'
#' @description
#' These functions convert character vectors to objects of the [hms] class.
#' `NA` values are supported.
#'
#' `parse_hms()` accepts values of the form `"HH:MM:SS"`, with optional fractional seconds.
#'
#' @details
#' Parsing uses [strptime()], see there for details.
#'
#' Durations of more than a day, such as `"25:00:00"`, and negative ones result in `NA`.
#' Parse durations of more than a day with [lubridate::hms()], see the examples.
#' Do not use it for negative durations,
#' see <https://github.com/tidyverse/lubridate/issues/511> for the explanation.
#'
#' @param x A character vector
#' @return An object of class [hms].
#'
#' @export
#' @examples
#' parse_hms("12:34:56")
#' parse_hms("12:34:56.789")
#'
#' # Input on a 12-hour clock
#' as_hms(strptime("01:00:00 PM", format = "%I:%M:%S %p", tz = "UTC"))
#' @examplesIf rlang::is_installed("lubridate")
#'
#' # Durations of more than a day
#' as_hms(lubridate::period_to_seconds(lubridate::hms("25:00:00")))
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
