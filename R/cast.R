#' Casting
#'
#' Double dispatch methods to support [vctrs::vec_cast()].
#'
#' @inheritParams vctrs::vec_cast
#'
#' @method vec_cast hms
#' @export
#' @export vec_cast.hms
vec_cast.hms <- function(x, to, ...) UseMethod("vec_cast.hms")

#' @method vec_cast.hms default
#' @export
vec_cast.hms.default <- function(x, to, ...) vec_default_cast(x, to, ...)

#' @method vec_cast.hms hms
#' @export
vec_cast.hms.hms <- function(x, to, ...) x

#' @method vec_cast.hms difftime
#' @export
vec_cast.hms.difftime <- function(x, to, ...) {
  nms <- names(x)
  units(x) <- "secs"
  new_hms(vec_set_names(as.numeric(vec_data(x)), nms))
}

#' @method vec_cast.difftime hms
#' @export
vec_cast.difftime.hms <- function(x, to, ...) {
  nms <- names(x)
  # as.difftime() doesn't change the class
  class(x) <- "difftime"
  # Converting the units drops the names.
  set_names_if_any(vec_cast(x, to, ...), nms)
}

#' @method vec_cast.hms POSIXct
#' @export
vec_cast.hms.POSIXct <- function(x, to, ...) {
  vec_cast(as.POSIXlt(x), to)
}

#' @method vec_cast.POSIXct hms
#' @export
vec_cast.POSIXct.hms <- function(x, to, ...) {
  secs <- vec_set_names(as.numeric(x), names(x))
  structure(secs, tzone = "UTC", class = c("POSIXct", "POSIXt"))
}

#' @method vec_cast.hms POSIXlt
#' @export
vec_cast.hms.POSIXlt <- function(x, to, ...) {
  out <- hms(x$sec, x$min, x$hour)
  # The names of a POSIXlt vector are stored in its year component.
  nms <- names(x$year)
  # Components of a manually modified POSIXlt vector can differ in length.
  if (length(nms) == length(out)) {
    out <- vec_set_names(out, nms)
  }
  out
}

#' @method vec_cast.POSIXlt hms
#' @export
vec_cast.POSIXlt.hms <- function(x, to, ...) {
  as.POSIXlt(vec_cast(x, new_datetime()))
}

#' @method vec_cast.hms double
#' @export
vec_cast.hms.double <- function(x, to, ...) new_hms(x)

#' @method vec_cast.double hms
#' @export
vec_cast.double.hms <- function(x, to, ...) vec_data(x)

#' @method vec_cast.hms integer
#' @export
vec_cast.hms.integer <- function(x, to, ...) {
  new_hms(vec_set_names(as.numeric(x), names(x)))
}

#' @method vec_cast.integer hms
#' @export
vec_cast.integer.hms <- function(x, to, ...) {
  vec_set_names(as.integer(vec_data(x)), names(x))
}

#' @method vec_cast.hms character
#' @export
vec_cast.hms.character <- function(x, to, ..., call = caller_env()) {
  ret <- parse_hms(x)
  lossy <- is.na(ret) & !is.na(x)
  abort_lossy_cast(x, to, ..., lossy = lossy, call = call)
  vec_set_names(ret, names(x))
}

#' @method vec_cast.character hms
#' @export
vec_cast.character.hms <- function(x, to, ...) {
  set_names_if_any(format_hms(x), names(x))
}

# vec_set_names() with `NULL` clears the row names of a matrix.
set_names_if_any <- function(x, names) {
  if (is.null(names)) x else vec_set_names(x, names)
}

# Requires vctrs > 0.1.0
vec_default_cast <- NULL

utils::globalVariables("vec_unspecified_cast")
vec_default_cast_old <- function(x, to, ...) {
  if (is.logical(x)) {
    vec_unspecified_cast(x, to, ...)
  } else {
    stop_incompatible_cast(x, to, ...)
  }
}

abort_lossy_cast <- function(x, to, ..., lossy, call = caller_env()) {
  problems <- which(lossy)
  if (is_empty(problems)) {
    return()
  }

  abort(
    c(
      paste0(
        "Lossy cast from <character> to <hms> at position(s) ",
        commas(problems)
      ),
      i = 'Expected format "HH:MM:SS".',
      i = 'Parse strings without seconds, "HH:MM", with `parse_hm()`.'
    ),
    call = call
  )
}

commas <- function(problems) {
  MAX_BULLETS <- 6L
  if (length(problems) >= MAX_BULLETS) {
    n_more <- length(problems) - MAX_BULLETS + 1L
    problems[[MAX_BULLETS]] <-
      paste0(pre_dots("(and "), n_more, " more)")
    length(problems) <- MAX_BULLETS
  }

  paste0(problems, collapse = ", ")
}

pre_dots <- function(x) {
  if (length(x) > 0) {
    paste0("... ", x)
  } else {
    character()
  }
}
