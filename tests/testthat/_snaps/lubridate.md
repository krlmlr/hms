# as_hms() rejects periods with years or months

    Code
      as_hms(lubridate::years(1))
    Condition
      Error in `as_hms()`:
      ! Can't convert periods with years or months, their length isn't fixed.
    Code
      as_hms(c(lubridate::days(1), lubridate::period(months = -1)))
    Condition
      Error in `as_hms()`:
      ! Can't convert periods with years or months, their length isn't fixed.

