///|
test "nested B E and X: direct child time is subtracted exactly once" {
  let trace = @tracegate.parse_json(
    (
      #|[{"ph":"B","pid":1,"tid":1,"cat":"build","name":"outer","ts":0.125},{"ph":"X","pid":1,"tid":1,"cat":"build","name":"child","ts":1,"dur":3.25},{"ph":"X","pid":1,"tid":1,"name":"grandchild","ts":2,"dur":1},{"ph":"E","pid":1,"tid":1,"ts":8.125}]
    ),
  )
  let p = @tracegate.profile(trace)
  guard p.lookup("build", "outer") is Some(outer) else { fail("missing outer") }
  guard p.lookup("build", "child") is Some(child) else { fail("missing child") }
  assert_eq(outer.total_ns, 8000L)
  assert_eq(outer.self_ns, 4750L)
  assert_eq(child.self_ns, 2250L)
}

///|
test "separate tracks and touching spans do not steal own time" {
  let trace = @tracegate.parse_json(
    (
      #|[{"ph":"X","pid":1,"tid":1,"name":"parse","ts":1,"dur":3},{"ph":"X","pid":1,"tid":2,"name":"parse","ts":2,"dur":4},{"ph":"X","pid":1,"tid":1,"name":"parse","ts":4,"dur":1}]
    ),
  )
  guard @tracegate.profile(trace).lookup("", "parse") is Some(s) else {
    fail("missing parse")
  }
  assert_eq(s.count, 3)
  assert_eq(s.self_ns, 8000L)
  assert_eq(s.max_ns, 4000L)
}

///|
test "crossed completed events produce an error" {
  let bad = @tracegate.parse_json(
    (
      #|[{"ph":"X","pid":1,"tid":1,"name":"a","ts":0,"dur":3},{"ph":"X","pid":1,"tid":1,"name":"b","ts":2,"dur":3}]
    ),
  )
  try @tracegate.profile(bad) |> ignore catch {
    @tracegate.TraceError(code, _) => assert_eq(code, "invalid_trace")
  } noraise {
    _ => fail("crossing spans accepted")
  }
}

///|
test "B/E and X representations of the same fractional interval agree" {
  let complete = @tracegate.parse_json(
    "[{\"ph\":\"X\",\"pid\":1,\"tid\":1,\"name\":\"build\",\"ts\":0.0006,\"dur\":0.0016}]",
  )
  let paired = @tracegate.parse_json(
    "[{\"ph\":\"B\",\"pid\":1,\"tid\":1,\"name\":\"build\",\"ts\":0.0006},{\"ph\":\"E\",\"pid\":1,\"tid\":1,\"ts\":0.0022}]",
  )
  guard @tracegate.profile(complete).lookup("", "build") is Some(x) else {
    fail("missing X")
  }
  guard @tracegate.profile(paired).lookup("", "build") is Some(be) else {
    fail("missing pair")
  }
  assert_eq(x.total_ns, be.total_ns)
  assert_eq(x.total_ns, 1L)
}

///|
test "earlier end cannot be hidden in the same nanosecond as begin" {
  let trace = @tracegate.parse_json(
    "[{\"ph\":\"B\",\"pid\":1,\"tid\":1,\"name\":\"early\",\"ts\":0.0004},{\"ph\":\"E\",\"pid\":1,\"tid\":1,\"ts\":0.0003}]",
  )
  try @tracegate.profile(trace) |> ignore catch {
    @tracegate.TraceError(code, _) => assert_eq(code, "invalid_trace")
  } noraise {
    _ => fail("earlier end accepted")
  }
}

///|
test "crossing spans are rejected before endpoint rounding" {
  let trace = @tracegate.parse_json(
    "[{\"ph\":\"X\",\"pid\":1,\"tid\":1,\"name\":\"a\",\"ts\":0,\"dur\":0.0004},{\"ph\":\"X\",\"pid\":1,\"tid\":1,\"name\":\"b\",\"ts\":0.0002,\"dur\":0.0004}]",
  )
  try @tracegate.profile(trace) |> ignore catch {
    @tracegate.TraceError(code, _) => assert_eq(code, "invalid_trace")
  } noraise {
    _ => fail("crossing spans accepted")
  }
}

///|
test "decimal X endpoint can coincide with its B/E parent" {
  let input =
    #|[{"ph":"B","pid":1,"tid":1,"name":"parent","ts":0},{"ph":"X","pid":1,"tid":1,"name":"child","ts":0.1,"dur":0.2},{"ph":"E","pid":1,"tid":1,"ts":0.3}]
  let profile = @tracegate.profile(@tracegate.parse_json(input))
  guard profile.lookup("", "parent") is Some(parent) else {
    fail("missing parent")
  }
  assert_eq(parent.self_ns, 100L)
}

///|
test "large decimal timestamps retain picoseconds before nanosecond rounding" {
  let complete =
    #|[{"ph":"X","pid":1,"tid":1,"name":"edge","ts":999999999999.000499,"dur":1e-6}]
  let paired =
    #|[{"ph":"B","pid":1,"tid":1,"name":"edge","ts":999999999999.000499},{"ph":"E","pid":1,"tid":1,"ts":999999999999000500e-6}]
  for source in [complete, paired] {
    let profile = @tracegate.profile(@tracegate.parse_json(source))
    guard profile.lookup("", "edge") is Some(stats) else {
      fail("expected span")
    }
    assert_eq(stats.total_ns, 1L)
    assert_eq(stats.self_ns, 1L)
  }
}

///|
test "fractional timestamp spellings cannot hide out-of-range values" {
  let prefix = "[{\"ph\":\"X\",\"pid\":1,\"tid\":1,\"name\":\"edge\",\"dur\":0,\"ts\":"
  for spelling in ["1000000000000.00000001", "-1e-999"] {
    let trace = @tracegate.parse_json(prefix + spelling + "}]")
    try @tracegate.profile(trace) |> ignore catch {
      @tracegate.TraceError(code, _) => assert_eq(code, "invalid_trace")
    } noraise {
      _ => fail("out-of-range timestamp accepted")
    }
  }
}

///|
test "unsorted complete events retain nesting and lane attribution" {
  let input =
    #|[{"ph":"X","pid":1,"tid":1,"name":"late","ts":4,"dur":1},{"ph":"X","pid":1,"tid":1,"name":"child","ts":0,"dur":2},{"ph":"X","pid":1,"tid":2,"name":"other","ts":1,"dur":3},{"ph":"X","pid":1,"tid":1,"name":"outer","ts":0,"dur":5}]
  let result = @tracegate.profile(@tracegate.parse_json(input))
  guard result.lookup("", "outer") is Some(outer) &&
    result.lookup("", "other") is Some(other) else {
    fail("expected both lanes")
  }
  assert_eq(outer.total_ns, 5000L)
  assert_eq(outer.self_ns, 2000L)
  assert_eq(other.self_ns, 3000L)
}

///|
test "nested nanosecond durations reuse the same rounded endpoints" {
  let source =
    #|[{"ph":"X","pid":1,"tid":1,"name":"root","ts":0.00049,"dur":0.00305},{"ph":"X","pid":1,"tid":1,"name":"child","ts":0.00051,"dur":0.002},{"ph":"X","pid":1,"tid":1,"name":"inner","ts":0.00149,"dur":0.00102},{"ph":"X","pid":1,"tid":1,"name":"marker","ts":0.001,"dur":0}]
  let profile = @tracegate.profile(@tracegate.parse_json(source))
  guard profile.lookup("", "root") is Some(root) &&
    profile.lookup("", "child") is Some(child) &&
    profile.lookup("", "inner") is Some(inner) &&
    profile.lookup("", "marker") is Some(marker) else {
    fail("expected all four spans")
  }
  assert_eq(root.total_ns, 4L)
  assert_eq(root.self_ns, 2L)
  assert_eq(child.total_ns, 2L)
  assert_eq(child.self_ns, 0L)
  assert_eq(inner.total_ns, 2L)
  assert_eq(inner.self_ns, 2L)
  assert_eq(marker.total_ns, 0L)
  assert_eq(marker.count, 1)
}

///|
test "mixed traces pair only the begin and end events across unsorted lanes" {
  let raw =
    #|[{"ph":"E","pid":1,"tid":1,"name":"outer","ts":6},{"ph":"X","pid":1,"tid":2,"name":"other","ts":1,"dur":2},{"ph":"X","pid":1,"tid":1,"name":"child","ts":2,"dur":1},{"ph":"i"},{"ph":"B","pid":1,"tid":1,"name":"outer","ts":0}]
  let result = @tracegate.profile(@tracegate.parse_json(raw))
  assert_eq(result.spans, 3)
  assert_eq(result.skipped, 1)
  guard result.lookup("", "outer") is Some(outer) &&
    result.lookup("", "other") is Some(other) else {
    fail("expected spans on both lanes")
  }
  assert_eq(outer.total_ns, 6000L)
  assert_eq(outer.self_ns, 5000L)
  assert_eq(other.self_ns, 2000L)
}

///|
test "integer timing fast path keeps both exact bounds and fraction fallback" {
  let source =
    #|[{"ph":"X","pid":1,"tid":1,"name":"whole","ts":1000000000000,"dur":1000000000},{"ph":"X","pid":1,"tid":2,"name":"fraction","ts":9.99999999999e11,"dur":0.001}]
  let p = @tracegate.profile(@tracegate.parse_json(source))
  guard p.lookup("", "whole") is Some(whole) &&
    p.lookup("", "fraction") is Some(fraction) else {
    fail("expected both spans")
  }
  assert_eq(whole.total_ns, 1000000000000L)
  assert_eq(fraction.total_ns, 1L)
}

///|
test "lane attribution stays exact at the signed 32-bit ID boundary" {
  let source =
    #|[{"ph":"E","pid":2147483647,"tid":2147483647,"ts":8},{"ph":"X","pid":2147483647,"tid":0,"ts":2,"dur":4,"name":"other"},{"ph":"X","pid":2147483647,"tid":2147483647,"ts":2,"dur":4,"name":"child"},{"ph":"B","pid":2147483647,"tid":2147483647,"ts":0,"name":"outer"}]
  let profile = @tracegate.profile(@tracegate.parse_json(source))
  guard profile.lookup("", "outer") is Some(outer) &&
    profile.lookup("", "other") is Some(other) else {
    fail("expected separate lanes")
  }
  assert_eq(outer.self_ns, 4000L)
  assert_eq(other.self_ns, 4000L)
}

///|
test "repeated groups merge totals, own time, peak and zero markers" {
  let source =
    #|[{"ph":"X","pid":1,"tid":1,"name":"work","ts":0,"dur":5},{"ph":"X","pid":1,"tid":1,"name":"child","ts":1,"dur":1},{"ph":"X","pid":1,"tid":1,"name":"work","ts":5,"dur":3},{"ph":"X","pid":1,"tid":1,"name":"work","ts":8,"dur":0}]
  let result = @tracegate.profile(@tracegate.parse_json(source))
  guard result.lookup("", "work") is Some(work) else {
    fail("expected the merged group")
  }
  assert_eq(work.count, 3)
  assert_eq(work.total_ns, 8000L)
  assert_eq(work.self_ns, 7000L)
  assert_eq(work.max_ns, 5000L)
}

///|
test "ordered and reordered equal-start spans keep the same inclusive and self time" {
  let ordered =
    #|[{"ph":"X","pid":1,"tid":1,"name":"outer","ts":0,"dur":5},{"ph":"X","pid":1,"tid":1,"name":"child","ts":0,"dur":2},{"ph":"X","pid":1,"tid":1,"name":"marker","ts":0,"dur":0}]
  let reordered =
    #|[{"ph":"X","pid":1,"tid":1,"name":"child","ts":0,"dur":2},{"ph":"X","pid":1,"tid":1,"name":"marker","ts":0,"dur":0},{"ph":"X","pid":1,"tid":1,"name":"outer","ts":0,"dur":5}]
  for source in [ordered, reordered] {
    let report = @tracegate.profile(@tracegate.parse_json(source))
    guard report.lookup("", "outer") is Some(outer) &&
      report.lookup("", "child") is Some(child) &&
      report.lookup("", "marker") is Some(marker) else {
      fail("expected all timing groups")
    }
    assert_eq(outer.total_ns, 5000L)
    assert_eq(outer.self_ns, 3000L)
    assert_eq(child.self_ns, 2000L)
    assert_eq(marker.total_ns, 0L)
  }
}

///|
test "typed timing numbers require the spelling and decoded value to agree" {
  let source =
    #|[{"ph":"X","pid":1,"tid":1,"name":"work","ts":0,"dur":1}]
  let trace = @tracegate.parse_json(source)
  guard trace is Array(events) && events[0] is Object(event) else {
    fail("expected one complete event")
  }
  for
    (field, value, spelling) in [
      ("dur", 1.0, "2"),
      ("dur", 1.0, "2.0"),
      ("dur", 1.0, "0e-30"),
      ("ts", 0.0, "100"),
      ("ts", 0.0, "1e-3"),
    ] {
    let original = event[field]
    event[field] = Json::number(value, repr=spelling)
    try @tracegate.profile(trace) |> ignore catch {
      @tracegate.TraceError(code, _) => assert_eq(code, "invalid_trace")
    } noraise {
      _ => fail("accepted an inconsistent " + field + " spelling")
    }
    event[field] = original
  }
  event["dur"] = Json::number(1.0, repr="1000e-3")
  let report = @tracegate.profile(trace)
  guard report.lookup("", "work") is Some(stats) else {
    fail("expected the matching duration to be accepted")
  }
  assert_eq(stats.total_ns, 1000L)
}
