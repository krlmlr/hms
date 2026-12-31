test_that("seq.hms works", {
  expect_snapshot(
    error = TRUE,
    {
      seq(hms(1), 1)
      seq(hms(4), hms(1), by = hms(1))
      seq(hms(1), hms(4), by = hms(-1))
      seq(hms(1), hms(4), by = "test")
      seq(hms(1), hms(4), by = hms())
      seq(hms(1), hms(4), by = hms(0))
    }
  )

  expect_snapshot({
    seq(hms(1), hms(4), along.with = 1:2)
    seq(hms(1), hms(4), length.out = 2)

    seq(hms(1), hms(4))
    seq(hms(1), hms(4), by = hms(1))

    seq(hms(4), hms(1))
    seq(hms(4), hms(1), by = hms(-1))
  })
})

test_that("seq.hms keeps the results of calls that worked before", {
  # The expected values are those of the release before `to` became optional.
  # Each block walks `by` and the length for one state of `to`.

  # `to` missing, so that the documented default `hms(1)` applies.
  expect_identical(seq(hms(1)), hms(1))
  expect_identical(seq(hms(5)), hms(c(5, 4, 3, 2, 1)))
  expect_identical(seq(hms(1.5)), hms(1.5))
  expect_identical(seq(hms(1), length.out = 3), hms(c(1, 1, 1)))
  expect_identical(seq(hms(5), length.out = 3), hms(c(5, 3, 1)))
  expect_identical(seq(hms(1.5), length.out = 3), hms(c(1.5, 1.25, 1)))
  expect_identical(seq(hms(5), length.out = 0), hms())
  expect_identical(seq(hms(1), along.with = 1:3), hms(c(1, 1, 1)))
  expect_identical(seq(hms(5), along.with = 1:3), hms(c(5, 3, 1)))
  expect_identical(seq(hms(1.5), along.with = 1:3), hms(c(1.5, 1.25, 1)))
  expect_identical(seq(hms(5), along.with = integer()), hms())
  expect_identical(seq(hms(1), by = hms(2)), hms(1))
  expect_identical(seq(hms(5), by = hms(-1)), hms(c(5, 4, 3, 2, 1)))
  expect_identical(seq(hms(1.5), by = hms(-1)), hms(1.5))
  expect_identical(seq(hms(5), by = NULL), hms(c(5, 4, 3, 2, 1)))
  expect_identical(seq(hms(5), by = NULL, length.out = 3), hms(c(5, 3, 1)))
  expect_identical(seq(hms(5), by = hms(1), length.out = 0), hms())
  expect_identical(seq(hms(5), by = hms(1), along.with = integer()), hms())
  expect_error(seq(hms(5), by = hms(1)), "wrong sign")

  # `to` given.
  expect_identical(seq(hms(1), hms(4)), hms(c(1, 2, 3, 4)))
  expect_identical(seq(hms(5), hms(4)), hms(c(5, 4)))
  expect_identical(seq(hms(1.5), hms(4)), hms(c(1.5, 2.5, 3.5)))
  expect_identical(seq(hms(1), hms(4), length.out = 3), hms(c(1, 2.5, 4)))
  expect_identical(seq(hms(5), hms(4), length.out = 3), hms(c(5, 4.5, 4)))
  expect_identical(seq(hms(1.5), hms(4), length.out = 3), hms(c(1.5, 2.75, 4)))
  expect_identical(seq(hms(1), hms(4), along.with = 1:3), hms(c(1, 2.5, 4)))
  expect_identical(seq(hms(5), hms(4), along.with = 1:3), hms(c(5, 4.5, 4)))
  expect_identical(seq(hms(1), hms(4), by = hms(2)), hms(c(1, 3)))
  expect_identical(seq(hms(5), hms(4), by = hms(-1)), hms(c(5, 4)))
  expect_identical(seq(hms(1.5), hms(4), by = hms(2)), hms(c(1.5, 3.5)))
  expect_identical(seq(hms(1), hms(4), by = hms(2), length.out = 0), hms())
  expect_error(seq(hms(1), hms(4), by = hms(2), length.out = 3), "too many")
  expect_error(seq(hms(1), hms(4), by = hms(2), along.with = 1:3), "too many")
})

test_that("seq.hms works with `by` and a length when `to` is missing", {
  expect_identical(seq(hms(1), by = hms(2), length.out = 3), hms(c(1, 3, 5)))
  expect_identical(seq(hms(5), by = hms(1), length.out = 3), hms(c(5, 6, 7)))
  expect_identical(seq(hms(5), by = hms(-1), length.out = 3), hms(c(5, 4, 3)))
  expect_identical(seq(hms(1.5), by = hms(0.5), length.out = 1), hms(1.5))
  expect_identical(seq(hms(1), by = hms(2), along.with = 1:3), hms(c(1, 3, 5)))
  expect_identical(seq(hms(5), by = hms(1), along.with = 1:3), hms(c(5, 6, 7)))
  expect_identical(
    seq(hms(1), by = as.difftime(1, units = "mins"), length.out = 3),
    hms(c(1, 61, 121))
  )
  # Partially matched argument names reach `seq.default()` in the same way.
  expect_identical(seq(hms(1), by = hms(2), length = 2), hms(c(1, 3)))
})

test_that("seq.hms keeps empty arguments missing", {
  # An empty argument is missing in `seq.default()`, so the default `to` applies.
  expected <- hms(c(5, 4, 3, 2, 1))
  expect_identical(seq(hms(5), by = hms(-1), length.out = ), expected)
  expect_identical(seq(hms(5), by = hms(-1), along.with = ), expected)
  expect_identical(seq(hms(5), by = hms(-1), length = ), expected)
  expect_identical(seq(hms(5), , hms(-1), ), expected)
  expect_identical(seq(hms(5), length.out = ), expected)

  # The same holds for a call that is constructed.
  expect_identical(
    do.call(seq, alist(hms(5), by = hms(-1), length.out = )),
    expected
  )
  expect_identical(do.call(seq, alist(hms(5), , hms(-1), )), expected)

  # It also holds for arguments that pass through a wrapper.
  forward <- function(...) seq(hms(5), ...)
  expect_identical(forward(by = hms(-1), length.out = ), expected)
  expect_identical(forward(, hms(-1), ), expected)
  expect_identical(forward(by = hms(-1), length.out = 3), hms(c(5, 4, 3)))
})

test_that("seq.hms treats `NULL` as a supplied length", {
  # `along.with = NULL` has length zero, with and without the default `to`.
  expect_identical(seq(hms(5), by = hms(-1), along.with = NULL), hms())
  expect_identical(seq(hms(5), hms(1), by = hms(-1), along.with = NULL), hms())
  expect_error(
    seq(hms(5), by = hms(-1), length.out = NULL),
    "'length.out' must be of length 1"
  )
})

test_that("seq.hms takes a length by position when `by` is given", {
  expect_identical(seq(hms(5), , hms(1), 3), hms(c(5, 6, 7)))
  expect_identical(seq(hms(5), , hms(-1), , 1:3), hms(c(5, 4, 3)))
  expect_identical(seq(hms(5), , hms(1), along = 1:3), hms(c(5, 6, 7)))
  expect_identical(seq(hms(5), , hms(1), 0), hms())
})

test_that("seq.hms works with `by` and a length when `from` is missing", {
  expected <- hms(c(3, 4, 5))
  expect_identical(seq(to = hms(5), by = hms(1), length.out = 3), expected)
  expect_identical(seq(to = hms(5), by = hms(1), along.with = 1:3), expected)
  expect_identical(seq(to = hms(5), by = hms(1), length = 3), expected)
  expect_identical(seq(to = hms(5), by = hms(1), 3), expected)
  expect_identical(seq(to = hms(5), by = hms(1), along.with = NULL), hms())

  # With both ends missing, `from` keeps its default.
  expect_identical(seq(by = hms(1), length.out = 3), hms(c(1, 2, 3)))
  # Without `by`, `from` keeps its default, too.
  expect_identical(seq(to = hms(5), length.out = 3), hms(c(1, 3, 5)))
})

test_that("seq.hms needs a single `by` for a length", {
  by <- hms(c(1, 2))
  message <- "`by` must be of length 1"
  expect_error(seq(hms(5), by = by, length.out = 3), message)
  expect_error(seq(hms(5), by = by, length.out = 1), message)
  expect_error(seq(hms(5), by = hms(), along.with = 1:3), message)
  expect_error(seq(to = hms(5), by = by, length.out = 3), message)

  # An empty sequence doesn't use `by`, and these calls worked before.
  expect_identical(seq(hms(5), by = by, length.out = 0), hms())
  expect_identical(seq(to = hms(5), by = by, along.with = NULL), hms())
  expect_identical(seq(hms(0), hms(0), by = by), hms(0))
})

test_that("seq.hms rejects `from`, `to`, `by` and a length together", {
  expect_error(seq(hms(1), hms(4), hms(2), 3), "too many")
  expect_error(seq(hms(1), hms(4), by = hms(2), length.out = 3), "too many")
})

test_that("seq.hms takes a fourth argument as `by` when `by` is `NULL`", {
  # This worked before, so that `length.out` can't be an argument of `seq.hms()`.
  expect_identical(seq(hms(1), hms(4), NULL, 2), hms(c(1, 3)))
  expect_identical(seq(hms(1), hms(4), , 2), hms(c(1, 3)))
})
