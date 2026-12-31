test_that("coercion in", {
  expect_identical(as_hms(0.5 * 86400), hms(hours = 12))
  expect_identical(as_hms(-0.25 * 86400), hms(hours = -6))
  expect_hms_equal(as_hms("12:34:56"), hms(56, 34, 12))
  expect_hms_equal(
    as_hms(strptime("12:34:56", format = "%H:%M:%S", tz = "UTC")),
    hms(56, 34, 12)
  )
  expect_hms_equal(
    as_hms(strptime("12:34:56", format = "%H:%M:%S", tz = "Europe/Zurich")),
    hms(56, 34, 12)
  )
  expect_hms_equal(
    as_hms(strptime("12:34:56", format = "%H:%M:%S", tz = "PST8PDT")),
    hms(56, 34, 12)
  )
  expect_hms_equal(
    as_hms(as.POSIXct(strptime("12:34:56", format = "%H:%M:%S", tz = "UTC"))),
    hms(56, 34, 12)
  )
  expect_hms_equal(
    as_hms(as.POSIXct(strptime(
      "12:34:56",
      format = "%H:%M:%S",
      tz = "Europe/Zurich"
    ))),
    hms(56, 34, 12)
  )
  expect_hms_equal(
    as_hms(as.POSIXct(strptime(
      "12:34:56",
      format = "%H:%M:%S",
      tz = "PST8PDT"
    ))),
    hms(56, 34, 12)
  )

  now <- Sys.time()
  now_lt <- as.POSIXlt(now)
  expect_hms_equal(as_hms(now), hms(now_lt$sec, now_lt$min, now_lt$hour))
  expect_hms_equal(as_hms(now_lt), as_hms(now))

  expect_error(as_hms(FALSE))

  x <- c("12:34:56", "ab:cd:ef")
  expect_error(hms::as_hms(x))
})

test_that("coercion in preserves names (#247)", {
  expect_identical(as_hms(c(a = 1L)), as_hms(c(a = 1)))
  expect_identical(names(as_hms(c(a = 1L, b = 2L))), c("a", "b"))
  expect_identical(names(as_hms(c(a = 1L, 2L))), c("a", ""))
  expect_identical(names(as_hms(c(a = 1L)[0])), character())
  expect_null(names(as_hms(1L)))
})

test_that("coercion out", {
  expect_identical(as.character(hms(56, 34, 12)), "12:34:56")
  expect_identical(as.character(hms(NA)), NA_character_)
  expect_identical(as.character(hms()), character())
  expect_identical(
    as.POSIXlt(hms(hours = 6)),
    strptime("1970-01-01 06:00:00", format = "%Y-%m-%d %H:%M:%S", tz = "UTC")
  )
  expect_identical(
    as.POSIXct(hms(hours = -6)),
    strptime("1970-01-01 18:00:00", format = "%Y-%m-%d %H:%M:%S", tz = "UTC") -
      86400
  )

  df <- data.frame(a = 1:3)
  df$b <- hms(hours = df$a)
  expect_identical(df, data.frame(a = 1:3, b = hms(hours = 1:3)))
})

test_that("coercion from character names the expected format", {
  expect_snapshot(error = TRUE, {
    as_hms("08:00")
    as_hms(c("12:34:56", "08:00", NA))
  })
})

test_that("casts to and from hms keep names", {
  nms <- c("a", "b", "")
  secs <- set_names(c(1, NA, 3), nms)
  x <- new_hms(secs)
  lt <- as.POSIXlt(structure(
    secs,
    tzone = "UTC",
    class = c("POSIXct", "POSIXt")
  ))

  inputs <- list(
    double = secs,
    integer = set_names(c(1L, NA, 3L), nms),
    character = set_names(c("00:00:01", NA, "00:00:03"), nms),
    POSIXct = as.POSIXct(lt),
    POSIXlt = lt,
    hms = x
  )
  for (units in c("secs", "mins", "hours", "days", "weeks")) {
    inputs[[units]] <- structure(secs, units = units, class = "difftime")
  }

  for (input in inputs) {
    expect_identical(names(as_hms(input)), nms)
    expect_identical(names(vctrs::vec_cast(input, new_hms())), nms)
    expect_identical(names(as_hms(input[0])), character())
  }

  # vctrs handles vec_cast() from a logical vector of NA values itself.
  expect_identical(names(as_hms(set_names(c(NA, NA, NA), nms))), nms)

  outputs <- list(
    double(),
    integer(),
    character(),
    vctrs::new_duration(units = "secs"),
    vctrs::new_duration(units = "mins"),
    vctrs::new_datetime(),
    as.POSIXlt(vctrs::new_datetime()),
    new_hms()
  )
  for (to in outputs) {
    expect_identical(names(vctrs::vec_cast(x, to)), nms)
    expect_identical(names(vctrs::vec_cast(x[0], to)), character())
  }

  expect_identical(names(as.character(x)), nms)
  expect_identical(names(as.POSIXct(x)), nms)
  expect_identical(names(as.POSIXlt(x)), nms)
  expect_identical(names(as.character(x[0])), character())
})

test_that("casts to and from hms add no names to unnamed input", {
  x <- hms(c(1, NA))

  expect_identical(as_hms(c(1L, NA)), x)
  expect_identical(as_hms(c("00:00:01", NA)), x)
  expect_identical(as_hms(as.difftime(c(1, NA), units = "secs")), x)
  expect_identical(as_hms(as.POSIXct(x)), x)
  expect_identical(as_hms(as.POSIXlt(x)), x)
  expect_identical(as_hms(c(NA, NA)), hms(c(NA_real_, NA)))

  expect_identical(vctrs::vec_cast(x, double()), c(1, NA))
  expect_identical(vctrs::vec_cast(x, integer()), c(1L, NA))
  expect_identical(as.character(x), c("00:00:01", NA))
  expect_identical(as.character(hms()), character())
  expect_identical(
    vctrs::vec_cast(x, vctrs::new_duration(units = "mins")),
    as.difftime(c(1, NA) / 60, units = "mins")
  )
  expect_identical(
    as.POSIXct(x),
    structure(c(1, NA), tzone = "UTC", class = c("POSIXct", "POSIXt"))
  )
  expect_null(names(as.POSIXlt(x)))
})

test_that("casts from an hms matrix keep the row names", {
  x <- structure(
    matrix(c(1, 2), 2, dimnames = list(c("r", "s"), NULL)),
    units = "secs",
    class = c("hms", "difftime")
  )
  expect_identical(rownames(as.character(x)), c("r", "s"))
  expect_identical(
    rownames(vctrs::vec_cast(x, vctrs::new_duration(units = "secs"))),
    c("r", "s")
  )
})
