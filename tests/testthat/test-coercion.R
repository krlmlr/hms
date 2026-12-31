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

test_that("coercion in from character without seconds", {
  expect_identical(as_hms("08:00"), hms(hours = 8))
  expect_identical(as_hms("8:05"), hms(minutes = 5, hours = 8))
  expect_identical(as_hms(" 12:34 "), hms(minutes = 34, hours = 12))
  expect_identical(
    as_hms(c("12:34", "12:34:56", NA)),
    hms(c(0, 56, NA), c(34, 34, NA), c(12, 12, NA))
  )
  expect_identical(vctrs::vec_cast("12:34", hms()), parse_hm("12:34"))

  x <- hms(1:3)
  x[2] <- "00:01"
  expect_identical(x, hms(c(1, 60, 3)))
})

test_that("coercion in from character keeps existing results", {
  expect_identical(as_hms("12:34:56.789"), parse_hms("12:34:56.789"))
  expect_identical(as_hms("8:0:0"), hms(hours = 8))
  expect_identical(as_hms("08:00:"), hms(hours = 8))
  expect_identical(as_hms(NA_character_), hms(NA))
  expect_identical(as_hms(character()), hms())
})

test_that("coercion in from character with more than 24 hours or a sign", {
  expect_identical(as_hms("25:00:00"), hms(hours = 25))
  expect_identical(as_hms("25:00"), hms(hours = 25))
  expect_identical(as_hms("123:45"), hms(minutes = 45, hours = 123))
  expect_identical(as_hms("-01:00:00"), hms(hours = -1))
  expect_identical(as_hms("-08:00"), hms(hours = -8))
  expect_identical(as_hms(" -25:30 "), hms(minutes = -30, hours = -25))
})

test_that("coercion in from unparseable character fails", {
  expect_snapshot(error = TRUE, {
    as_hms("a")
    as_hms("12")
    as_hms("12:34abc")
    as_hms("12:34.5")
    as_hms("+08:00")
    as_hms("25:00:60")
    as_hms("23:60")
    as_hms(c("12:34", "", "12:34:56", "x"))
  })
})
