# errors about `digits` name the called function

    Code
      digits_to_secs(0.5)
    Condition
      Error in `digits_to_secs()`:
      ! `digits` must be a single whole number.

---

    Code
      round_hms(parse_hms("12:34:56"), digits = 0.5)
    Condition
      Error in `round_hms()`:
      ! `digits` must be a single whole number.

---

    Code
      trunc_hms(parse_hms("12:34:56"), digits = 0.5)
    Condition
      Error in `trunc_hms()`:
      ! `digits` must be a single whole number.

---

    Code
      ceiling_hms(parse_hms("12:34:56"), digits = 0.5)
    Condition
      Error in `ceiling_hms()`:
      ! `digits` must be a single whole number.

---

    Code
      floor_hms(parse_hms("12:34:56"), digits = 0.5)
    Condition
      Error in `floor_hms()`:
      ! `digits` must be a single whole number.

# errors about `secs` and `digits` name the called function

    Code
      round_hms(parse_hms("12:34:56"))
    Condition
      Error in `round_hms()`:
      ! Exactly one of `secs` or `digits` is required.

---

    Code
      round_hms(parse_hms("12:34:56"), secs = 60, digits = -2)
    Condition
      Error in `round_hms()`:
      ! Exactly one of `secs` or `digits` is required.

