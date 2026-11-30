///|
fn unit_at(units : ArrayView[UInt16], index : Int32) -> Int32 {
  if index < units.length() {
    units[index].to_int()
  } else {
    -1
  }
}

///|
fn is_digit(code : Int32) -> Bool {
  code >= 48 && code <= 57
}

///|
fn short_whole_decimal(units : ArrayView[UInt16]) -> Int64? {
  // Sixteen decimal digits fit in Int64 without per-digit overflow checks.
  if units.length() > 16 || (units.length() > 1 && unit_at(units, 0) == 48) {
    return None
  }
  let mut value = 0L
  for u in units {
    let code = u.to_int()
    if !is_digit(code) {
      return None
    }
    value = value * 10L + (code - 48).to_int64()
  }
  Some(value)
}

///|
/// Decode a bounded nonnegative integer, or convert microseconds to
/// picoseconds by rounding the first discarded digit.
fn bounded_decimal(
  spelling : String,
  limit : Int64,
  decoded : Double,
  to_picoseconds~ : Bool = false,
) -> Int64? {
  if spelling.length() == 0 || spelling.length() > 200000 {
    return None
  }
  let units = spelling.code_units()
  if short_whole_decimal(units) is Some(value) {
    if value > limit || value.to_double() != decoded {
      return None
    }
    return Some(if to_picoseconds { value * 1000000L } else { value })
  }
  let scale = if to_picoseconds { 6 } else { 0 }
  let scaled_limit = if to_picoseconds { limit * 1000000L } else { limit }
  let negative = unit_at(units, 0) == 45
  let first = if negative { 1 } else { 0 }
  let mut cursor = first
  let mut whole_digits = 0
  let mut fractional_digits = 0
  let mut after_dot = false
  let mut leading_zeros = 0
  let mut first_nonzero = -1
  let mut last_nonzero = 0
  while true {
    let code = unit_at(units, cursor)
    if is_digit(code) {
      let digit = code - 48
      if after_dot {
        fractional_digits += 1
      } else {
        whole_digits += 1
      }
      if digit != 0 {
        if first_nonzero < 0 {
          first_nonzero = cursor
        }
        last_nonzero = whole_digits + fractional_digits
      } else if first_nonzero < 0 {
        leading_zeros += 1
      }
      cursor += 1
    } else if code == 46 && !after_dot && whole_digits > 0 {
      after_dot = true
      cursor += 1
    } else {
      break
    }
  }
  if whole_digits == 0 ||
    (after_dot && fractional_digits == 0) ||
    (whole_digits > 1 && unit_at(units, first) == 48) {
    return None
  }
  let mut exponent = 0
  let marker = unit_at(units, cursor)
  if marker == 69 || marker == 101 {
    cursor += 1
    let sign = unit_at(units, cursor)
    if sign == 43 || sign == 45 {
      cursor += 1
    }
    let mut code = unit_at(units, cursor)
    if !is_digit(code) {
      return None
    }
    // An exponent beyond the spelling length cannot be cancelled by its digits.
    let cap = units.length() + 25
    while is_digit(code) {
      let next = exponent * 10 + code - 48
      exponent = if next > cap { cap } else { next }
      cursor += 1
      code = unit_at(units, cursor)
    }
    if sign == 45 {
      exponent = -exponent
    }
  }
  if cursor != units.length() {
    return None
  }
  if to_picoseconds {
    // A caller can construct a JSON Number with an unrelated spelling.
    // Compare with the JSON decoder while keeping exact decimal rounding below.
    let parsed = @json.parse(spelling) catch { _ => return None }
    if !(parsed is Number(value, ..) && value == decoded) {
      return None
    }
  }
  if first_nonzero < 0 {
    return Some(0L)
  }
  if negative {
    return None
  }
  let integer_digits = whole_digits + exponent + scale - leading_zeros
  let significant_digits = last_nonzero - leading_zeros
  let has_fraction = significant_digits > integer_digits
  if integer_digits > 19 || (has_fraction && !to_picoseconds) {
    return None
  }
  if integer_digits < 0 {
    return Some(0L)
  }
  let mut value = 0L
  cursor = first_nonzero
  for index in 0..<integer_digits {
    let digit = if index < significant_digits {
      if unit_at(units, cursor) == 46 {
        cursor += 1
      }
      let digit = (unit_at(units, cursor) - 48).to_int64()
      cursor += 1
      digit
    } else {
      0L
    }
    if value > (scaled_limit - digit) / 10L {
      return None
    }
    value = value * 10L + digit
  }
  if has_fraction {
    if value == scaled_limit {
      return None
    }
    if unit_at(units, cursor) == 46 {
      cursor += 1
    }
    if unit_at(units, cursor) >= 53 {
      value += 1L
    }
  }
  Some(value)
}
