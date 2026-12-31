test_that("constructor", {
  expect_identical(
    hms(1:3, 2:4, 3:5, 4:6),
    hms(seconds = 1:3 + 2:4 * 60 + 3:5 * 3600 + 4:6 * 86400)
  )
  expect_identical(hms(-1, 1), hms(59))
  expect_identical(hms(3600), hms(hours = 1))

  expect_equal(length(hms(1)), 1L)
  expect_true(is_hms(hms(1)))
  expect_s3_class(hms(1), "difftime")
  expect_identical(as.numeric(hms(1)), 1)
  expect_identical(as.difftime(hms(1)), hms(1))

  expect_identical(hms(minutes = 1, hours = 2:3), parse_hm(c("02:01", "03:01")))
})


test_that("casting", {
  expect_identical(units(as_hms(as.difftime(1, units = "mins"))), "secs")
  expect_identical(as_hms(hms(1)), hms(1))

  expect_identical(
    as_hms(as.difftime(1:3, units = "secs")),
    hms(as.numeric(1:3))
  )
})

test_that("zero length (#35)", {
  expect_equal(length(hms()), 0L)
  expect_true(is_hms(hms()))
  expect_s3_class(hms(), "difftime")
  expect_identical(as.numeric(hms()), numeric())
  expect_identical(as.difftime(hms()), hms())

  expect_identical(hms(), hms(seconds = numeric()))
  expect_identical(hms(), hms(minutes = numeric()))
  expect_identical(hms(), hms(hours = numeric()))
  expect_identical(hms(), hms(days = numeric()))
  expect_identical(hms(), as_hms(numeric()))
})

test_that("bad input", {
  expect_error(hms(hours = 1, seconds = 3), "only")
  expect_error(hms(minutes = 1, days = 3), "only")
  expect_error(
    hms(seconds = 1:5, minutes = 6:10, hours = 11:17),
    "recycle"
  )
  expect_error(hms("05:00"), "must be <numeric> or NA")
})

test_that("zero-length input", {
  # A zero-length logical is the empty counterpart of `NA`.
  expect_identical(hms(logical()), hms())
  expect_identical(hms(days = logical()), hms())
  expect_identical(hms(numeric(), logical()), hms())
  expect_identical(hms(logical(), logical(), logical(), logical()), hms())
  # The type is checked after recycling to zero length.
  expect_identical(hms(numeric(), TRUE), hms())

  # Empty durations and complex numbers worked before, too.
  expect_identical(hms(hms()), hms())
  expect_identical(hms(as.difftime(numeric(), units = "secs")), hms())
  expect_identical(hms(complex()), hms())

  expect_error(hms(seconds = character()), "must be <numeric> or NA")
  expect_error(hms(days = raw(0)), "must be <numeric> or NA")
  expect_error(hms(list()), "must be <numeric> or NA")
})

test_that("types without arithmetic", {
  message <- "must be <numeric> or NA"
  expect_error(hms(NA_character_), message)
  expect_error(hms(c(NA_character_, NA_character_)), message)
  expect_error(hms(1, NA_character_), message)
  expect_error(hms(as.Date(NA)), message)
  expect_error(hms(as.Date(character())), message)
  expect_error(hms(.POSIXct(numeric())), message)
  expect_error(hms(.POSIXct(NA_real_)), message)
  expect_error(hms(as.POSIXlt(character())), message)
  expect_error(hms(list(NA)), message)
})

test_that("a class derived from a date can bring its own arithmetic", {
  registerS3method("Ops", "hms_test_date", function(e1, e2) {
    get(.Generic)(as.numeric(unclass(e1)), as.numeric(unclass(e2)))
  })
  x <- structure(NA_real_, class = c("hms_test_date", "Date"))
  expect_identical(hms(x), hms(NA_real_))
})

test_that("missing values of other types", {
  expect_identical(hms(NA), hms(NA_real_))
  expect_identical(hms(NA_complex_), hms(NA_real_))
  # Arithmetic on factors only warns, so that a missing factor worked before.
  expect_warning(out <- hms(factor(NA)), "factors")
  expect_identical(out, hms(NA_real_))
})

test_that("tibbles without columns", {
  skip_if_not_installed("tibble")
  expect_identical(hms(tibble::tibble()), hms())
})

test_that("data frames without columns", {
  # A zero-length data frame is a list, and it gave an empty result before.
  expect_identical(hms(data.frame()), hms())
  expect_identical(hms(1, data.frame()), hms())
  expect_identical(hms(data.frame(), 1), hms())
  expect_identical(hms(days = data.frame()), hms())
  expect_identical(hms(data.frame()[1:3, ]), hms())

  # A zero-length list that isn't a data frame never worked.
  expect_error(hms(1, list()), "must be <numeric> or NA")
})

test_that("is.hms()", {
  expect_deprecated(expect_identical(is.hms(hms), is_hms(hms)))
  expect_deprecated(expect_identical(is.hms(3), is_hms(3)))
})
