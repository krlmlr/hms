# coercion in from unparseable character fails

    Code
      as_hms("a")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms("12")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms("12:34abc")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms("12:34.5")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms("+08:00")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms("25:00:60")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms("23:60")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
    Code
      as_hms(c("12:34", "", "12:34:56", "x"))
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 2, 4

