# digits_to_secs() rejects anything but a single whole number

    Code
      digits_to_secs(0.5)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs("1")
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(TRUE)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(NULL)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(NA)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(NA_integer_)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(NaN)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(Inf)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(-Inf)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(c(1, 2))
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(integer())
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(factor(1))
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(as.Date("2024-01-01"))
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.
    Code
      digits_to_secs(hms(1))
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.

# rounding functions reject missing and non-scalar `digits`

    Code
      round_hms(x, digits = 0.5)
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.
    Code
      round_hms(x, digits = NA_integer_)
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.
    Code
      round_hms(x, digits = NaN)
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.
    Code
      round_hms(x, digits = c(1, 2))
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.
    Code
      round_hms(x, digits = integer())
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.
    Code
      round_hms(x, digits = "1")
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.

---

    Code
      trunc_hms(x, digits = 0.5)
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.
    Code
      trunc_hms(x, digits = NA_integer_)
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.
    Code
      trunc_hms(x, digits = NaN)
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.
    Code
      trunc_hms(x, digits = c(1, 2))
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.
    Code
      trunc_hms(x, digits = integer())
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.
    Code
      trunc_hms(x, digits = "1")
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.

---

    Code
      ceiling_hms(x, digits = 0.5)
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.
    Code
      ceiling_hms(x, digits = NA_integer_)
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.
    Code
      ceiling_hms(x, digits = NaN)
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.
    Code
      ceiling_hms(x, digits = c(1, 2))
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.
    Code
      ceiling_hms(x, digits = integer())
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.
    Code
      ceiling_hms(x, digits = "1")
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.

---

    Code
      floor_hms(x, digits = 0.5)
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.
    Code
      floor_hms(x, digits = NA_integer_)
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.
    Code
      floor_hms(x, digits = NaN)
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.
    Code
      floor_hms(x, digits = c(1, 2))
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.
    Code
      floor_hms(x, digits = integer())
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.
    Code
      floor_hms(x, digits = "1")
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.

# rounding functions require exactly one of `secs` or `digits`

    Code
      round_hms(x)
    Condition
      Error in `round_hms()`:
      ! Exactly one of `secs` or `digits` is required.
    Code
      round_hms(x, secs = 60, digits = -2)
    Condition
      Error in `round_hms()`:
      ! Exactly one of `secs` or `digits` is required.

---

    Code
      trunc_hms(x)
    Condition
      Error in `trunc_hms()`:
      ! Exactly one of `secs` or `digits` is required.
    Code
      trunc_hms(x, secs = 60, digits = -2)
    Condition
      Error in `trunc_hms()`:
      ! Exactly one of `secs` or `digits` is required.

---

    Code
      ceiling_hms(x)
    Condition
      Error in `ceiling_hms()`:
      ! Exactly one of `secs` or `digits` is required.
    Code
      ceiling_hms(x, secs = 60, digits = -2)
    Condition
      Error in `ceiling_hms()`:
      ! Exactly one of `secs` or `digits` is required.

---

    Code
      floor_hms(x)
    Condition
      Error in `floor_hms()`:
      ! Exactly one of `secs` or `digits` is required.
    Code
      floor_hms(x, secs = 60, digits = -2)
    Condition
      Error in `floor_hms()`:
      ! Exactly one of `secs` or `digits` is required.

# rounding functions for a range of `digits`

    Code
      round_hms(x, digits = 2)
    Output
      12:34:56.79
      00:00:00.00
               NA
    Code
      round_hms(x, digits = 1)
    Output
      12:34:56.8
      00:00:00.0
              NA
    Code
      round_hms(x, digits = 0)
    Output
      12:34:57
      00:00:00
            NA
    Code
      round_hms(x, digits = -1)
    Output
      12:35:00
      00:00:00
            NA
    Code
      round_hms(x, digits = -2)
    Output
      12:35:00
      00:00:00
            NA
    Code
      round_hms(x, digits = -3)
    Output
      12:30:00
      00:00:00
            NA
    Code
      round_hms(x, digits = -4)
    Output
      13:00:00
      00:00:00
            NA
    Code
      round_hms(x, digits = -5)
    Output
      10:00:00
      00:00:00
            NA

---

    Code
      trunc_hms(x, digits = 2)
    Output
      12:34:56.78
      00:00:00.00
               NA
    Code
      trunc_hms(x, digits = 1)
    Output
      12:34:56.7
      00:00:00.0
              NA
    Code
      trunc_hms(x, digits = 0)
    Output
      12:34:56
      00:00:00
            NA
    Code
      trunc_hms(x, digits = -1)
    Output
      12:34:50
      00:00:00
            NA
    Code
      trunc_hms(x, digits = -2)
    Output
      12:34:00
      00:00:00
            NA
    Code
      trunc_hms(x, digits = -3)
    Output
      12:30:00
      00:00:00
            NA
    Code
      trunc_hms(x, digits = -4)
    Output
      12:00:00
      00:00:00
            NA
    Code
      trunc_hms(x, digits = -5)
    Output
      10:00:00
      00:00:00
            NA

---

    Code
      ceiling_hms(x, digits = 2)
    Output
      12:34:56.79
      00:00:00.01
               NA
    Code
      ceiling_hms(x, digits = 1)
    Output
      12:34:56.8
      00:00:00.1
              NA
    Code
      ceiling_hms(x, digits = 0)
    Output
      12:34:57
      00:00:01
            NA
    Code
      ceiling_hms(x, digits = -1)
    Output
      12:35:00
      00:00:10
            NA
    Code
      ceiling_hms(x, digits = -2)
    Output
      12:35:00
      00:01:00
            NA
    Code
      ceiling_hms(x, digits = -3)
    Output
      12:40:00
      00:10:00
            NA
    Code
      ceiling_hms(x, digits = -4)
    Output
      13:00:00
      01:00:00
            NA
    Code
      ceiling_hms(x, digits = -5)
    Output
      20:00:00
      10:00:00
            NA

---

    Code
      floor_hms(x, digits = 2)
    Output
      12:34:56.78
      00:00:00.00
               NA
    Code
      floor_hms(x, digits = 1)
    Output
      12:34:56.7
      00:00:00.0
              NA
    Code
      floor_hms(x, digits = 0)
    Output
      12:34:56
      00:00:00
            NA
    Code
      floor_hms(x, digits = -1)
    Output
      12:34:50
      00:00:00
            NA
    Code
      floor_hms(x, digits = -2)
    Output
      12:34:00
      00:00:00
            NA
    Code
      floor_hms(x, digits = -3)
    Output
      12:30:00
      00:00:00
            NA
    Code
      floor_hms(x, digits = -4)
    Output
      12:00:00
      00:00:00
            NA
    Code
      floor_hms(x, digits = -5)
    Output
      10:00:00
      00:00:00
            NA

