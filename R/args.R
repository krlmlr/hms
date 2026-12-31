check_args <- function(args, call = caller_env()) {
  is_null <- map_lgl(args, is.null)
  if (all(is_null)) {
    return()
  }

  valid <- map_lgl(args[!is_null], is_numeric_or_na)
  if (!all(valid)) {
    abort_numeric_or_na(call)
  }

  if (!all(diff(which(!is_null)) == 1L)) {
    cli_abort(
      paste(
        "Can't pass only {names(is_null)[!is_null]} to {.fn hms}."
      ),
      call = call
    )
  }
}

is_numeric_or_na <- function(x) {
  # These types have no arithmetic, even if empty or all `NA`.
  # Other classes can bring their own, also when they are stored as character or list.
  classes <- c("Date", "POSIXt", "list", "numeric_version")
  no_arithmetic <- inherits(x, classes) ||
    (!is.object(x) && (is.character(x) || is.raw(x) || is.list(x)))
  !no_arithmetic && (is.numeric(x) || all(is.na(x)))
}

abort_numeric_or_na <- function(call) {
  cli_abort("All arguments must be {.cls numeric} or {.val {NA}}", call = call)
}
