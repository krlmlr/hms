test_that("parse_hms", {
  expect_equal(parse_hms("12:34:56"), hms(56, 34, 12))
  expect_equal(parse_hms("12:34:56.789"), hms(56.789, 34, 12))
  expect_equal(parse_hms(NA), hms(NA))
  expect_equal(
    parse_hms(c("12:34:56", NA)),
    as_hms(c(hms(56, 34, 12), hms(NA)))
  )
  expect_identical(parse_hms("23:59:59.999999999"), as_hms(86399.999999999))
  expect_identical(parse_hms("24:00:00.999999999"), as_hms(86400.999999999))
  expect_identical(parse_hms(character()), hms())
})

test_that("parse_hm", {
  expect_identical(parse_hm("12:34"), hms(0, 34, 12))
  expect_identical(parse_hm(NA), hms(NA))
  expect_identical(parse_hm(c("12:34", NA)), as_hms(c(hms(0, 34, 12), hms(NA))))
  expect_identical(parse_hms(character()), hms())
})

test_that("parse_hms() keeps the values that strptime() reads", {
  # Seconds since midnight, computed before more than 24 hours were supported
  expected <- c(
    "00:00:00" = 0,
    "0:0:0" = 0,
    "1:2:3" = 3723,
    "01:02:03" = 3723,
    "12:34:56" = 45296,
    "12:34:56.789" = 45296.789,
    "12:34:56.789012345" = 45296.789012345,
    "12:34:59.9999" = 45299.9999,
    "9:9:9.9" = 32949.9,
    "00:00:00.000001" = 0.000001,
    "23:59:59" = 86399,
    "23:59:59.999999999" = 86399.999999999,
    "24:00:00" = 86400,
    "24:0:0" = 86400,
    "24:00:" = 86400,
    "24:00:00.5" = 86400.5,
    "24:00:00.999999999" = 86400.999999999,
    " 12:34:56" = 45296,
    "12:34:56 " = 45296,
    "  12:34:56  " = 45296,
    "\t12:34:56\n" = 45296,
    "12: 34:56" = 45296,
    "12:34: 56" = 45296,
    "12:34:56 PM" = 45296,
    "01:00:00 PM" = 3600,
    "12:34:56abc" = 45296,
    "12:34:56.5xyz" = 45296.5,
    "12:34:56:78" = 45296,
    "12:34:56." = 45296,
    "12:34:56,789" = 45296,
    "12:34:56Z" = 45296,
    "12:34:56+01:00" = 45296,
    "07:08:09 trailing 10:11:12" = 25689,
    "12:34:5" = 45245,
    "12:34:" = 45240,
    "08:00:" = 28800,
    "12:3:4" = 43384,
    "12:34:056" = 45296,
    "00:00:60" = 60,
    "00:59:60" = 3600,
    "23:59:60" = 86400,
    "12:34:60.5" = 45300.5
  )

  expect_identical(parse_hms(names(expected)), new_hms(unname(expected)))
})

test_that("parse_hm() keeps the values that strptime() reads", {
  # Seconds since midnight, computed before more than 24 hours were supported
  expected <- c(
    "00:00" = 0,
    "0:0" = 0,
    "1:2" = 3720,
    "12:34" = 45240,
    "23:59" = 86340,
    "24:00" = 86400,
    "24:00:" = 86400,
    "24:00:01" = 86400,
    " 12:34" = 45240,
    "12:34 " = 45240,
    "\t12:34\n" = 45240,
    "12: 34" = 45240,
    "12:34 PM" = 45240,
    "12:34abc" = 45240,
    "12:34:56" = 45240,
    "12:34:56.789" = 45240,
    "12:34 :56" = 45240,
    "12:3:4" = 43380,
    "12:034:56" = 43380,
    "00:00:61" = 0,
    "07:08:09 trailing 10:11:12" = 25680
  )

  expect_identical(parse_hm(names(expected)), new_hms(unname(expected)))
})

test_that("parse_hms() reads more than 24 hours", {
  expect_identical(parse_hms("25:00:00"), hms(hours = 25))
  expect_identical(parse_hms("24:00:01"), hms(1, 0, 24))
  expect_identical(parse_hms("24:30:00"), hms(0, 30, 24))
  expect_identical(parse_hms("123:45:06"), hms(6, 45, 123))
  expect_identical(parse_hms("100:00:00.5"), hms(0.5, 0, 100))
  expect_identical(parse_hms("012:34:56"), hms(56, 34, 12))
  expect_identical(parse_hms(" 25:00:00 "), hms(hours = 25))
  expect_identical(parse_hms("25:00:00 PM"), hms(hours = 25))
  expect_identical(
    parse_hms(c("25:00:00", NA, "12:34:56", "x", "48:00:00")),
    hms(c(0, NA, 56, NA, 0), c(0, NA, 34, NA, 0), c(25, NA, 12, NA, 48))
  )
})

test_that("parse_hm() reads more than 24 hours", {
  expect_identical(parse_hm("25:00"), hms(hours = 25))
  expect_identical(parse_hm("24:01"), hms(minutes = 1, hours = 24))
  expect_identical(parse_hm("123:45"), hms(minutes = 45, hours = 123))
  expect_identical(
    parse_hm(c("25:00", NA, "12:34")),
    hms(hours = c(25, NA, 12), minutes = c(0, NA, 34))
  )
})

test_that("parse_hms() and parse_hm() read negative values", {
  expect_identical(parse_hms("-01:00:00"), hms(hours = -1))
  expect_identical(parse_hms("-00:30:00"), hms(minutes = -30))
  expect_identical(parse_hms("-00:00:01.5"), hms(-1.5))
  expect_identical(parse_hms("-25:00:00"), hms(hours = -25))
  expect_identical(parse_hms(" -1:2:3 "), hms(-3, -2, -1))
  expect_identical(parse_hms("-  1:00:00"), hms(hours = -1))
  expect_identical(parse_hm("-01:30"), hms(minutes = -30, hours = -1))
  expect_identical(parse_hm("-25:00"), hms(hours = -25))
})

test_that("parse_hms() inverts format()", {
  x <- hms(c(0, 1.5, 86399, 86400, 90000.25, 1e6, -1, -1800, -90000.5, NA))
  expect_identical(parse_hms(format(x)), x)
  expect_identical(as_hms(as.character(x)), x)
})

test_that("parse_hms() and parse_hm() return NA for other input", {
  x <- c(
    "25:60:00",
    "25:00:60",
    "25:00:61",
    "25:00:99",
    "25:00:60.5",
    "24:00:60",
    "-01:60:00",
    "-01:00:60",
    "00:00:61",
    "00:60:00",
    "12:60:00",
    "12:034:56",
    "12 :34:56",
    "12:34 :56",
    "+01:00:00",
    "--01:00:00",
    "-:00:00",
    "1e1:00:00",
    "1.5:00:00",
    "25",
    "25:",
    "25:00",
    "12:34",
    "12",
    ":34:56",
    "12::56",
    "12-34-56",
    "12.34.56",
    "",
    " ",
    "a",
    "abc"
  )
  expect_identical(parse_hms(x), hms(rep(NA_real_, length(x))))

  x <- c(
    "25:60",
    "-01:60",
    "00:60",
    "12:60",
    "12 :34",
    "+01:00",
    "--01:00",
    "1e1:00",
    "25",
    "25:",
    ":34",
    "12-34",
    "",
    "a"
  )
  expect_identical(parse_hm(x), hms(rep(NA_real_, length(x))))
})

test_that("parse_hms() and parse_hm() return NA for too many hour digits", {
  expect_identical(parse_hms("999999999:59:59"), hms(59, 59, 999999999))
  expect_identical(parse_hms("-999999999:59:59.5"), hms(-59.5, -59, -999999999))
  expect_identical(parse_hm("999999999:59"), hms(0, 59, 999999999))

  x <- c(
    "1234567890:00:00",
    "-1234567890:00:00",
    "0000000001:00:00",
    "12345678901234567890:12:34",
    paste0(strrep("9", 400), ":00:00"),
    paste0("-", strrep("9", 400), ":00:00")
  )
  expect_identical(parse_hms(x), hms(rep(NA_real_, length(x))))
  expect_identical(parse_hm(x), hms(rep(NA_real_, length(x))))
  expect_error(as_hms("1234567890:00:00"), "Lossy cast")
  expect_error(as_hms(paste0(strrep("9", 400), ":00")), "Lossy cast")
})

test_that("parse_hms() and parse_hm() read only the strings that failed", {
  x <- c(NA, "25:00:00", "12:34:56", "x", NA, "-01:30:00", "123:45:06")
  expect_identical(
    parse_hms(x),
    new_hms(c(NA, 90000, 45296, NA, NA, -5400, 445506))
  )
  expect_identical(
    parse_hm(x),
    new_hms(c(NA, 90000, 45240, NA, NA, -5400, 445500))
  )
  expect_identical(
    as_hms(c(NA, "25:00", "12:34:56", "-01:30")),
    new_hms(c(NA, 90000, 45296, -5400))
  )
  expect_identical(parse_hms(c("x", "y", NA)), hms(rep(NA_real_, 3)))
})
