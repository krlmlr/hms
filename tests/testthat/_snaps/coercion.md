# coercion from character names the expected format

    Code
      as_hms("08:00")
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 1
      i Expected format "HH:MM:SS".
      i Parse strings without seconds, "HH:MM", with `parse_hm()`.
    Code
      as_hms(c("12:34:56", "08:00", NA))
    Condition
      Error in `abort_lossy_cast()`:
      ! Lossy cast from <character> to <hms> at position(s) 2
      i Expected format "HH:MM:SS".
      i Parse strings without seconds, "HH:MM", with `parse_hm()`.

