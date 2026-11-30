# MoonTraceGate 0.2.13 published — 2026-11-30

Published from `24da4ac39535817dd10c507026f7a5d24f5d67aa`. The previous version accepted constructed timestamps and durations whose decimal text disagreed with their decoded values. The current version rejects them. The 3,000-event fractional trace produced byte-identical CLI output, and the fractional rollover still measured 1 ns. Local CLI medians were 213.4 ms before and 217.9 ms after.
Public ZIP and installation were independently verified on 2026-11-30.
See [acceptance](acceptance.md) for details.

# MoonTraceGate 0.2.12 published — 2026-11-30

Published from `04201411c97c4f064bfeb7fb0291a6802a07fea5`. The ordered and reversed 3,500-event traces and equal-start fixture produced byte-identical CLI output against the previous release. The 100-profile local ordered batch medians were 459.1 ms before and 459.4 ms after. Whole-CLI medians for the ordered/reversed comparison were 220.4 ms before and 222.0 ms after.
Public ZIP and installation were independently verified on 2026-11-30.
See [acceptance](acceptance.md) for details.

# MoonTraceGate 0.2.11 published — 2026-11-30

Published from `87e8fb83ad14c658114b5038e36beaf17130342a`. The 3,500-event trace produced identical CLI output. The fractional rollover fixture still measured 1 ns. Whole-CLI medians were 222.3 ms before and 226.5 ms after over nine runs per build.
Public ZIP and installation were independently verified on 2026-11-30.
See [acceptance](acceptance.md) for details.

# MoonTraceGate 0.2.10 published — 2026-11-29

Published from `5b92da1e99c68d5078a9ca5a370c7e9a32a17ce5`. The 3,500-event repeated-group and unique-group reports matched the prior build. The repeated-group core benchmark (80 profiles of 2,400 events) had median times of 220.4 ms before and 213.4 ms after. Whole-CLI medians were 199.6 ms and 200.9 ms.
Public ZIP and installation were independently verified on 2026-11-30.
See [acceptance](acceptance.md) for details.

# MoonTraceGate 0.2.9 published — 2026-11-29

Published from `1a4957c0fe3f2abdcbee95c2b594f6f4c44382e3`. The 3,500-event cross-lane report, including the maximum signed 32-bit ID, was byte-identical. Median local CLI time was 208.2 ms before and 204.8 ms after.
See [acceptance](acceptance.md) for the public download and install checks.

# MoonTraceGate 0.2.8 published — 2026-11-29

Published from `65787db1de474ead6bf4fd16929ad076267e9939`. The 3500-event integer trace and the exact decimal boundary produced byte-identical reports. Median local whole-trace CLI time was 251.0 ms before and 250.2 ms after.
See [acceptance](acceptance.md) for the public download and install checks.

# MoonTraceGate 0.2.7 published — 2026-11-29

Published from `5dbb4f16f4a30e946adc6deb34d4cd57109f6385`. The 64-capture report and an unrequested crossing-span diagnostic matched the old build byte for byte. Only one of 114 group keys per capture needed a summary in that fixture.
See [acceptance](acceptance.md) for the public download and install checks.

# MoonTraceGate 0.2.6 published — 2026-11-28

Published from `c5348e6f4cccfbc4806d75fc153b3a6036d91e92`. All 20 CLI reports matched the prior release byte for byte, including minimum, maximum, interior and missing-value cases. A regression checks the p95 rank transition between 19 and 20 samples.
See [acceptance](acceptance.md) for the public archive and exact install verification.

# MoonTraceGate 0.2.5 published — 2026-11-28

Published from `ebd2f74c3054fcf5c9b68c3f798a946f5588efaf`. The pairing sort takes 8 of 3,508 records in the mixed comparison. The CLI report and the malformed-input diagnostic match the previous release byte for byte.
See [acceptance](acceptance.md) for the public archive and exact install verification.

# MoonTraceGate 0.2.4 published — 2026-11-28

Published from `cff49cd1c3f03693b5096ee112b1c8cbfe8ed241`. Reports for 3,500 nested duration and marker events and 15 metric rules were byte-identical across the two CLI builds.
See [acceptance](acceptance.md) for the verified ZIP and exact-version consumer.

# MoonTraceGate 0.2.3 published — 2026-11-27

Published from `16d1f4c5bf1fb6711a5a14db286905a311a3fd2c`. Complete duration events need only the attribution sort. The CLI report matched the previous release byte for byte for 3,500 shuffled complete events and a mixed B/E/X trace.
The exact public package installs and passes both modes. See
[acceptance](acceptance.md) for CI and registry receipts.

# MoonTraceGate 0.2.2 published — 2026-11-27

Published from `2a25a1f34d3ac504612a201ae7b509cc13325c67`. The public ZIP and exact-version install
were verified. See [acceptance](acceptance.md) for release evidence.

# Local series memory optimization — 2026-11-27

Series profiling collects each rule's measurements immediately after profiling
a capture. The series retains the output measurements while the complete
profile is local to one iteration. A regression covers unequal series lengths,
rule and sample ordering, and a missing measurement.

Both local builds passed 14 unit tests, 132 interval models, 40 independent
percentile comparisons and six invalid series cases. PowerShell smoke passed.
The 32-by-32 capture comparison used 112 groups per capture and produced
byte-identical CLI reports. Across nine alternating runs on this Windows
machine, median peak RSS was 78.57 MiB before and 78.10 MiB after.

# Local timing precision fix — 2026-11-26

Epoch-sized fractional timestamps now convert from the original JSON decimal
to picoseconds. The old CLI reported zero for a 1 ns interval across a rounding
boundary and passed a zero budget. The revised CLI reports 1 ns and exits 1 for
that budget. Regressions also cover equivalent B/E events and decimal spellings
just outside the timestamp domain.

Debug and release each passed 13 units, 132 interval models, 40 independent
percentile cases and six invalid series cases. PowerShell smoke passed. A
separate 96-interval CLI check matched a BigInt reference for exact decimal
and exponent spellings at ordinary and large timestamps.

# MoonTraceGate 0.2.1 published - 2026-11-26

Published from 9b4cc8af90c03f6db9bf0697480fc1dcd9836fcb. The public registry download
and exact-version consumer were verified. See [acceptance](acceptance.md)
for CI, archive and installation evidence.

# Local validation fix — 2026-11-26

Budget fields, series percentiles and lane IDs validate exact JSON integers
before accepting their decoded values. The 0.2.0 CLI accepted
1.00000000000000001 as the growth limit 1. The revised release-mode CLI
returns invalid_input with exit 2 and empty stdout. Exact exponent forms,
integral decimals and signed zero have regression coverage.

The local debug and release verifiers each passed 11 units, 132 interval models,
40 independent percentile comparisons and six invalid series cases. PowerShell
smoke passed for stdin, absolute paths and series mode.


# Delivery state

Version 0.2.0 is published as JingLan0v0/tracegate from `b1603accb19cefcf8473e97c0aeaf643f4903a75`.
The revision corrected fractional endpoints and added multi-run percentile
budgets, sample reporting and verification. Both operating-system CI jobs,
the actual package extraction and the fresh registry installation passed.
See acceptance.md and publication-0.2.0.json for exact evidence.
The previous 0.1.0 release remains recorded in acceptance.md.

The revised proposal is available on the user's desktop.
