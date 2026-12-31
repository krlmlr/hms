test_that("round_hms()", {
  expect_equal(round_hms(parse_hms("12:34:56"), 5), hms(55, 34, 12))
  expect_equal(round_hms(parse_hms("12:34:56"), 60), hms(0, 35, 12))

  expect_equal(
    round_hms(parse_hms("12:34:56.78"), digits = 1),
    hms(56.8, 34, 12)
  )
  expect_equal(round_hms(parse_hms("12:34:56.78"), digits = 0), hms(57, 34, 12))
  expect_equal(round_hms(parse_hms("12:34:36"), digits = -1), hms(40, 34, 12))

  expect_equal(round_hms(parse_hms("12:34:56"), digits = -2), hms(0, 35, 12))
  expect_equal(round_hms(parse_hms("12:34:56"), digits = -3), hms(0, 30, 12))
  expect_equal(round_hms(parse_hms("12:34:56"), digits = -4), hms(0, 0, 13))
  expect_equal(round_hms(parse_hms("12:34:56"), digits = -5), hms(0, 0, 10))
  expect_equal(round_hms(parse_hms("12:34:56"), digits = -6), hms(0, 0, 0))

  expect_equal(round_hms(hms(0.7), 0.25), hms(0.75))
  expect_equal(round_hms(hms(NA), 5), hms(NA))
  expect_equal(
    round_hms(parse_hms(c("12:34:56", NA)), 5),
    as_hms(c(hms(55, 34, 12), hms(NA)))
  )
})

test_that("trunc_hms()", {
  expect_equal(trunc_hms(parse_hms("12:34:56"), 5), hms(55, 34, 12))
  expect_equal(trunc_hms(parse_hms("12:34:56"), 60), hms(0, 34, 12))

  expect_equal(
    trunc_hms(parse_hms("12:34:56.78"), digits = 1),
    hms(56.7, 34, 12)
  )
  expect_equal(trunc_hms(parse_hms("12:34:56.78"), digits = 0), hms(56, 34, 12))
  expect_equal(trunc_hms(parse_hms("12:34:36"), digits = -1), hms(30, 34, 12))

  expect_equal(trunc_hms(parse_hms("12:34:56"), digits = -2), hms(0, 34, 12))
  expect_equal(trunc_hms(parse_hms("12:34:56"), digits = -3), hms(0, 30, 12))
  expect_equal(trunc_hms(parse_hms("12:34:56"), digits = -4), hms(0, 0, 12))
  expect_equal(trunc_hms(parse_hms("12:34:56"), digits = -5), hms(0, 0, 10))
  expect_equal(trunc_hms(parse_hms("12:34:56"), digits = -6), hms(0, 0, 0))

  expect_equal(trunc_hms(hms(0.7), 0.25), hms(0.5))
  expect_equal(trunc_hms(hms(NA), 5), hms(NA))
  expect_equal(
    trunc_hms(parse_hms(c("12:34:56", NA)), 5),
    as_hms(c(hms(55, 34, 12), hms(NA)))
  )
})

test_that("ceiling_hms()", {
  expect_equal(ceiling_hms(parse_hms("12:34:56"), 5), hms(0, 35, 12))
  expect_equal(ceiling_hms(parse_hms("12:34:56"), 60), hms(0, 35, 12))

  expect_equal(
    ceiling_hms(parse_hms("12:34:56.78"), digits = 1),
    hms(56.8, 34, 12)
  )
  expect_equal(
    ceiling_hms(parse_hms("12:34:56.78"), digits = 0),
    hms(57, 34, 12)
  )
  expect_equal(ceiling_hms(parse_hms("12:34:36"), digits = -1), hms(40, 34, 12))

  expect_equal(ceiling_hms(parse_hms("12:34:56"), digits = -2), hms(0, 35, 12))
  expect_equal(ceiling_hms(parse_hms("12:34:56"), digits = -3), hms(0, 40, 12))
  expect_equal(ceiling_hms(parse_hms("12:34:56"), digits = -4), hms(0, 0, 13))
  expect_equal(ceiling_hms(parse_hms("12:34:56"), digits = -5), hms(0, 0, 20))
  expect_equal(ceiling_hms(parse_hms("12:34:56"), digits = -6), hms(0, 0, 100))

  expect_equal(ceiling_hms(hms(0.7), 0.25), hms(0.75))
  expect_equal(ceiling_hms(hms(NA), 5), hms(NA))
  expect_equal(
    ceiling_hms(parse_hms(c("12:34:56", NA)), 5),
    as_hms(c(hms(00, 35, 12), hms(NA)))
  )
})

test_that("floor_hms()", {
  expect_equal(floor_hms(parse_hms("12:34:56"), 5), hms(55, 34, 12))
  expect_equal(floor_hms(parse_hms("12:34:56"), 60), hms(0, 34, 12))

  expect_equal(
    floor_hms(parse_hms("12:34:56.78"), digits = 1),
    hms(56.7, 34, 12)
  )
  expect_equal(floor_hms(parse_hms("12:34:56.78"), digits = 0), hms(56, 34, 12))
  expect_equal(floor_hms(parse_hms("12:34:36"), digits = -1), hms(30, 34, 12))

  expect_equal(floor_hms(parse_hms("12:34:56"), digits = -2), hms(0, 34, 12))
  expect_equal(floor_hms(parse_hms("12:34:56"), digits = -3), hms(0, 30, 12))
  expect_equal(floor_hms(parse_hms("12:34:56"), digits = -4), hms(0, 0, 12))
  expect_equal(floor_hms(parse_hms("12:34:56"), digits = -5), hms(0, 0, 10))
  expect_equal(floor_hms(parse_hms("12:34:56"), digits = -6), hms(0, 0, 0))

  expect_equal(floor_hms(hms(0.7), 0.25), hms(0.5))
  expect_equal(floor_hms(hms(NA), 5), hms(NA))
  expect_equal(
    floor_hms(parse_hms(c("12:34:56", NA)), 5),
    as_hms(c(hms(55, 34, 12), hms(NA)))
  )
})

test_that("digits_to_secs()", {
  expect_equal(digits_to_secs(2), 0.01)
  expect_equal(digits_to_secs(1), 0.1)
  expect_equal(digits_to_secs(0), 1)
  expect_equal(digits_to_secs(-1), 10)
  expect_equal(digits_to_secs(-2), 60)
  expect_equal(digits_to_secs(-3), 600)
  expect_equal(digits_to_secs(-4), 3600)
  expect_equal(digits_to_secs(-5), 36000)
  expect_equal(digits_to_secs(-6), 360000)
})

test_that("digits_to_secs() returns a bare double of length one", {
  expect_identical(digits_to_secs(1L), 0.1)
  expect_identical(digits_to_secs(-2L), 60)
  expect_identical(digits_to_secs(-3), 600)
  expect_identical(digits_to_secs(-5L), 36000)
  expect_identical(digits_to_secs(c(a = -1)), 10)
  expect_identical(digits_to_secs(matrix(-4)), 3600)

  expect_identical(digits_to_secs(323), 10^-323)
  expect_identical(digits_to_secs(324), 0)
  expect_identical(digits_to_secs(-308), 3600 * 10^304)
  expect_identical(digits_to_secs(-309), Inf)
})

test_that("digits_to_secs() rejects anything but a single whole number", {
  msg <- "`digits` must be a single whole number."

  expect_error(digits_to_secs(0.5), msg, fixed = TRUE)
  expect_error(digits_to_secs("1"), msg, fixed = TRUE)
  expect_error(digits_to_secs(TRUE), msg, fixed = TRUE)
  expect_error(digits_to_secs(NULL), msg, fixed = TRUE)
  expect_error(digits_to_secs(NA), msg, fixed = TRUE)
  expect_error(digits_to_secs(NA_integer_), msg, fixed = TRUE)
  expect_error(digits_to_secs(NA_real_), msg, fixed = TRUE)
  expect_error(digits_to_secs(NaN), msg, fixed = TRUE)
  expect_error(digits_to_secs(Inf), msg, fixed = TRUE)
  expect_error(digits_to_secs(-Inf), msg, fixed = TRUE)
  expect_error(digits_to_secs(c(1, 2)), msg, fixed = TRUE)
  expect_error(digits_to_secs(integer()), msg, fixed = TRUE)
  expect_error(digits_to_secs(factor(1)), msg, fixed = TRUE)
  expect_error(digits_to_secs(as.Date("2024-01-01")), msg, fixed = TRUE)
  expect_error(digits_to_secs(hms(1)), msg, fixed = TRUE)
})

test_that("rounding functions reject missing and non-scalar `digits`", {
  x <- parse_hms("12:34:56")
  msg <- "`digits` must be a single whole number."

  expect_error(round_hms(x, digits = 0.5), msg, fixed = TRUE)
  expect_error(round_hms(x, digits = NA_integer_), msg, fixed = TRUE)
  expect_error(trunc_hms(x, digits = NA_real_), msg, fixed = TRUE)
  expect_error(ceiling_hms(x, digits = NaN), msg, fixed = TRUE)
  expect_error(floor_hms(x, digits = c(1, 2)), msg, fixed = TRUE)
  expect_error(round_hms(x, digits = integer()), msg, fixed = TRUE)
})

test_that("rounding functions keep accepting infinite `digits`", {
  x <- parse_hms("12:34:56")

  expect_identical(round_hms(x, digits = Inf), hms(NaN))
  expect_identical(floor_hms(x, digits = -Inf), hms(NaN))
})

test_that("rounding functions require exactly one of `secs` or `digits`", {
  x <- parse_hms("12:34:56")

  expect_error(round_hms(x), "Exactly one")
  expect_error(round_hms(x, secs = 60, digits = -2), "Exactly one")
})

test_that("rounding functions accept hms and difftime in `secs`", {
  x <- hms(100 * 1:5)

  expect_identical(round_hms(x, hms(minutes = 1)), round_hms(x, 60))
  expect_identical(trunc_hms(x, hms(minutes = 1)), trunc_hms(x, 60))
  expect_identical(ceiling_hms(x, hms(minutes = 1)), ceiling_hms(x, 60))
  expect_identical(floor_hms(x, hms(minutes = 1)), floor_hms(x, 60))

  expect_equal(round_hms(x, hms(minutes = 1)), hms(minutes = c(2, 3, 5, 7, 8)))
  expect_equal(trunc_hms(x, hms(minutes = 1)), hms(minutes = c(1, 3, 5, 6, 8)))
  expect_s3_class(round_hms(x, hms(minutes = 1)), "hms")

  expect_equal(
    round_hms(x, as.difftime(1, units = "mins")),
    hms(minutes = c(2, 3, 5, 7, 8))
  )
  expect_equal(
    trunc_hms(parse_hms("12:34:56"), as.difftime(1, units = "hours")),
    hms(hours = 12)
  )
  expect_equal(
    round_hms(parse_hms("12:34:56"), as.difftime(5, units = "secs")),
    hms(55, 34, 12)
  )
})

test_that("errors about `digits` name the called function", {
  expect_snapshot(error = TRUE, {
    digits_to_secs(0.5)
  })
  expect_snapshot(error = TRUE, {
    round_hms(parse_hms("12:34:56"), digits = 0.5)
  })
  expect_snapshot(error = TRUE, {
    trunc_hms(parse_hms("12:34:56"), digits = 0.5)
  })
  expect_snapshot(error = TRUE, {
    ceiling_hms(parse_hms("12:34:56"), digits = 0.5)
  })
  expect_snapshot(error = TRUE, {
    floor_hms(parse_hms("12:34:56"), digits = 0.5)
  })
})

test_that("errors about `secs` and `digits` name the called function", {
  expect_snapshot(error = TRUE, {
    round_hms(parse_hms("12:34:56"))
  })
  expect_snapshot(error = TRUE, {
    round_hms(parse_hms("12:34:56"), secs = 60, digits = -2)
  })
})
