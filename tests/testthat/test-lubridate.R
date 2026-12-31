test_that("duration", {
  skip_if_not_installed("lubridate")
  expect_identical(
    lubridate::as.duration(hms(minutes = 1:3)),
    lubridate::duration(minutes = 1:3)
  )
})

test_that("interval", {
  skip_if_not_installed("lubridate")
  timestamp <- Sys.time()
  expect_identical(
    lubridate::as.interval(hms(seconds = 2), timestamp),
    lubridate::interval(timestamp, timestamp + 2)
  )
})

test_that("period", {
  skip_if_not_installed("lubridate")
  expect_identical(
    lubridate::as.period(hms(hours = -1)),
    lubridate::period(hours = -1)
  )
})

test_that("as_hms() converts periods", {
  skip_if_not_installed("lubridate")
  x <- c(
    lubridate::hms("01:00:00"),
    lubridate::hours(25),
    lubridate::days(2),
    lubridate::seconds(1.5),
    lubridate::period(hours = -1, minutes = 30),
    lubridate::days(-1),
    lubridate::seconds(NA)
  )
  expect_identical(
    as_hms(x),
    new_hms(as.numeric(lubridate::as.difftime(x, units = "secs")))
  )
  expect_identical(as_hms(x[0]), hms())
})

test_that("as_hms() keeps the names of periods", {
  skip_if_not_installed("lubridate")
  x <- lubridate::minutes(1:2)
  names(x) <- c("a", "b")
  expect_identical(
    as_hms(x),
    vctrs::vec_set_names(hms(minutes = 1:2), names(x))
  )
})

test_that("as_hms() keeps missing periods with years or months", {
  skip_if_not_installed("lubridate")
  x <- c(lubridate::years(NA), lubridate::period(NA_real_, "months"))
  expect_identical(as_hms(x), hms(c(NA, NA)))
})

test_that("as_hms() rejects periods with years or months", {
  skip_if_not_installed("lubridate")
  expect_snapshot(error = TRUE, {
    as_hms(lubridate::years(1))
    as_hms(c(lubridate::days(1), lubridate::period(months = -1)))
  })
})
