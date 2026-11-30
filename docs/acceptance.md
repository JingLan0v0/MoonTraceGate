# Acceptance evidence

## Mooncakes 0.2.13 — 2026-11-30

Release source: `24da4ac39535817dd10c507026f7a5d24f5d67aa`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46413193248) passed
on Windows and Ubuntu for this exact commit. The release archive was compared
to the committed source and passed both build modes and PowerShell smoke after
clean extraction. The previous version accepted constructed timestamps and durations whose decimal text disagreed with their decoded values. The current version rejects them. The 3,000-event fractional trace produced byte-identical CLI output, and the fractional rollover still measured 1 ns. Local CLI medians were 213.4 ms before and 217.9 ms after.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.13) returned HTTP 200, and the [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.13.zip)
matched the local publisher archive and registry SHA-256 `72a5bf7a401600f21c007f7ea53f85ca0e7f504283b993dcc54cf9d6acb9448e`.
Registry timestamp: 2026-11-30T11:53:16.523964+00:00.

On 2026-11-30, an independent project installed the exact package using a new
anonymous registry cache. All 51 installed files matched the public
ZIP byte for byte. Both Debug and Release passed. The installed regression checked that inconsistent timing numbers are rejected and valid fractional rollover remains exact.

## Mooncakes 0.2.12 — 2026-11-30

Release source: `04201411c97c4f064bfeb7fb0291a6802a07fea5`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46411315744) passed
on Windows and Ubuntu for this exact commit. The release archive was compared
to the committed source and passed both build modes and PowerShell smoke after
clean extraction. The ordered and reversed 3,500-event traces and equal-start fixture produced byte-identical CLI output against the previous release. The 100-profile local ordered batch medians were 459.1 ms before and 459.4 ms after. Whole-CLI medians for the ordered/reversed comparison were 220.4 ms before and 222.0 ms after.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.12) returned HTTP 200, and the [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.12.zip)
matched the local publisher archive and registry SHA-256 `54260b83fc348f1e3cf8edeb6e9c3fa0d6a0ea92cd6c7b35acd847875eff9448`.
Registry timestamp: 2026-11-30T11:40:37.707393+00:00.

On 2026-11-30, an independent project installed the exact package using a new
anonymous registry cache. All 51 installed files matched the public
ZIP byte for byte. Both Debug and Release passed. The installed regression checked inclusive and self time for equal-start spans in both input orders.

## Mooncakes 0.2.11 — 2026-11-30

Release source: `87e8fb83ad14c658114b5038e36beaf17130342a`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46410140221) passed
on Windows and Ubuntu for this exact commit. The release archive was compared
to the committed source and passed both build modes and PowerShell smoke after
clean extraction. The 3,500-event trace produced identical CLI output. The fractional rollover fixture still measured 1 ns. Whole-CLI medians were 222.3 ms before and 226.5 ms after over nine runs per build.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.11) returned HTTP 200, and the [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.11.zip)
matched the local publisher archive and registry SHA-256 `b64cd91ace0829b237172e97a0c5621aebe62fc3a12102ba0bb91d26b858d486`.
Registry timestamp: 2026-11-30T11:32:55.575115+00:00.

On 2026-11-30, an independent project installed the exact package using a new
anonymous registry cache. All 51 installed files matched the public
ZIP byte for byte. Both Debug and Release passed. The installed regression verified whole timestamps and durations at their bounds and a 1 ns fractional rollover.

## Mooncakes 0.2.10 — 2026-11-29

Release source: `5b92da1e99c68d5078a9ca5a370c7e9a32a17ce5`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46272961470) passed
on Windows and Ubuntu for this exact commit. The release archive was compared
to the committed source and passed both build modes and PowerShell smoke after
clean extraction. The 3,500-event repeated-group and unique-group reports matched the prior build. The repeated-group core benchmark (80 profiles of 2,400 events) had median times of 220.4 ms before and 213.4 ms after. Whole-CLI medians were 199.6 ms and 200.9 ms.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.10) returned HTTP 200, and the [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.10.zip)
matched the local publisher archive and registry SHA-256 `a6578d35267474fdfd59c55208cebc80a7ed27308c977286637d3f8a624a1446`.
Registry timestamp: 2026-11-29T14:29:00.827524+00:00.

On 2026-11-30, an independent project installed the exact package using a new
anonymous registry cache. All 51 installed files matched the public
ZIP byte for byte. Both Debug and Release passed. The installed regression verified repeated groups, nested self time, peaks and zero-duration markers.

## Mooncakes 0.2.9 — 2026-11-29

Release source: `1a4957c0fe3f2abdcbee95c2b594f6f4c44382e3`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46271544675) passed on Windows
and Ubuntu for that commit. All 51 archive files matched the committed
source. Full Debug, Release and PowerShell checks passed after clean extraction.

The 3,500-event cross-lane report, including the maximum signed 32-bit ID, was byte-identical. Median local CLI time was 208.2 ms before and 204.8 ms after.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.9) returned HTTP 200. The [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.9.zip)
matches the publisher archive and registry SHA-256 `a318e9c6b64edaac5c9c4537c4bd8f610f201282bd633f1c9b10b7f1f4391a32`.
Registry publication timestamp: 2026-11-29T14:13:44.549395+00:00.

An anonymous consumer installed the exact version from a fresh cache.
All 51 files matched the public ZIP byte for byte. Both Debug and
Release passed. The consumer verified attribution across distinct lanes at the ID upper bound.

## Mooncakes 0.2.8 — 2026-11-29

Release source: `65787db1de474ead6bf4fd16929ad076267e9939`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46270706572) passed on Windows
and Ubuntu for that commit. All 51 archive files matched the committed
source. Full Debug, Release and PowerShell checks passed after clean extraction.

The 3500-event integer trace and the exact decimal boundary produced byte-identical reports. Median local whole-trace CLI time was 251.0 ms before and 250.2 ms after.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.8) returned HTTP 200. The [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.8.zip)
matches the publisher archive and registry SHA-256 `63112d144c190c452bc4f01d78cacc6aea72e90128bc7bc3dd3921d0a87e09f5`.
Registry publication timestamp: 2026-11-29T14:05:53.874333+00:00.

An anonymous consumer installed the exact version from a fresh cache.
All 51 files matched the public ZIP byte for byte. Both Debug and
Release passed. The consumer verified the maximum integer bounds and the exact decimal fallback.

## Mooncakes 0.2.7 — 2026-11-29

Release source: `5dbb4f16f4a30e946adc6deb34d4cd57109f6385`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46270024260) passed on Windows
and Ubuntu for that commit. All 51 archive files matched the committed
source. Full Debug, Release and PowerShell checks passed after clean extraction.

The 64-capture report and an unrequested crossing-span diagnostic matched the old build byte for byte. Only one of 114 group keys per capture needed a summary in that fixture.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.7) returned HTTP 200. The [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.7.zip)
matches the publisher archive and registry SHA-256 `f72fcb8bb78d0617dff791bc87b281be99ccd12db5543581a44579a1b241ff0e`.
Registry publication timestamp: 2026-11-29T13:57:00.255260+00:00.

An anonymous consumer installed the exact version from a fresh cache.
All 51 files matched the public ZIP byte for byte. Both Debug and
Release passed. The consumer confirmed that an unrequested child still reduces the required parent self time.

## Mooncakes 0.2.6 — 2026-11-28

Release source: `c5348e6f4cccfbc4806d75fc153b3a6036d91e92`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46118847677)
passed on Windows and Ubuntu for that commit. Full Debug, Release and
PowerShell tests passed on a clean extraction. All 51
packaged files match the release source.

All 20 CLI reports matched the prior release byte for byte, including minimum, maximum, interior and missing-value cases. A regression checks the p95 rank transition between 19 and 20 samples.

Mooncakes returned 202 Accepted for preflight and 200 OK for publication.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.6) returned HTTP 200. The
[public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.6.zip) and the publisher archive match the
registry SHA-256 `469ff8014483c2146b33bdd356d6a762a42176df8ddb0603784c0cfa9961a391`. Published at 2026-11-28T06:56:59.078042+00:00.

An anonymous consumer installed the exact version from a fresh cache.
All installed files matched the public ZIP byte for byte. Debug and
Release passed. The installed API passed the 19/20-sample p95 boundary.

## Mooncakes 0.2.5 — 2026-11-28

Release source: `ebd2f74c3054fcf5c9b68c3f798a946f5588efaf`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46118120985)
passed on Windows and Ubuntu for that commit. Full Debug, Release and
PowerShell tests passed on a clean extraction. All 51
packaged files match the release source.

The pairing sort takes 8 of 3,508 records in the mixed comparison. The CLI report and the malformed-input diagnostic match the previous release byte for byte.

Mooncakes returned 202 Accepted for preflight and 200 OK for publication.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.5) returned HTTP 200. The
[public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.5.zip) and the publisher archive match the
registry SHA-256 `5657ba9512d43c05fa84e8aacb2eb987861158cff88dd177e8c2c29d8835545e`. Published at 2026-11-28T06:47:12.039921+00:00.

An anonymous consumer installed the exact version from a fresh cache.
All installed files matched the public ZIP byte for byte. Debug and
Release passed. The installed API passed mixed pairing, attribution and skipped-event checks.

## Mooncakes 0.2.4 — 2026-11-28

Release source: `cff49cd1c3f03693b5096ee112b1c8cbfe8ed241`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/46043600238) passed
on Windows and Ubuntu for this commit. The 51 archive files
match the release source. Full Debug, Release and PowerShell checks passed
after clean extraction. Reports for 3,500 nested duration and marker events and 15 metric rules were byte-identical across the two CLI builds.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.4) returned HTTP 200.
The [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.4.zip) and tested publisher ZIP match the
registry SHA-256 `a5f264fc853d92376b3f425d76d83d6a4950b9e6f031dad065ff6a05a432eeea`. Registry timestamp: 2026-11-27T17:41:25.046301+00:00.

An anonymous consumer installed `JingLan0v0/tracegate@0.2.4` using a fresh cache. All
51 installed files matched the public ZIP byte for byte.
Debug and Release passed. The consumer confirmed fractional nesting attribution and zero-duration markers.

## Mooncakes 0.2.3 — 2026-11-27

Release source: `16d1f4c5bf1fb6711a5a14db286905a311a3fd2c`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/45956453717) passed
on Windows and Ubuntu for this commit. All 51 archive files
match the release source. Full Debug, Release and PowerShell verification
passed after clean extraction. Complete duration events need only the attribution sort. The CLI report matched the previous release byte for byte for 3,500 shuffled complete events and a mixed B/E/X trace.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [public version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.3) returned HTTP 200.
The [registry ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.3.zip) and the tested publisher ZIP
match the public SHA-256 `da45b55a4157f2afb89f52fe7f35ca13927fa426b571b0563be70e7eedb4b506`.
Registry publication timestamp: 2026-11-27T15:09:53.0962900+08:00.

An anonymous consumer installed `JingLan0v0/tracegate@0.2.3` from a fresh cache.
All 51 installed files matched the public ZIP.
Debug and Release passed. The installed build verified unsorted complete events and separate lane attribution.

## Mooncakes 0.2.2 — 2026-11-27

Release source: `2a25a1f34d3ac504612a201ae7b509cc13325c67`. [GitHub Actions](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/45955479778) passed
on Windows and Ubuntu for this commit. The archive contained 51
files matching the source. Full Debug and Release verification and the
PowerShell smoke test passed after clean extraction.

Mooncakes preflight returned 202 Accepted and publication returned 200 OK.
The [version page](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.2) returned HTTP 200.
The [public ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.2.zip) and the tested publisher ZIP share SHA-256
`e55e27c24e969ede17576f5bdd79df42b4d2684b7982d93d0ec891a75f02315a`. The public metadata records 2026-11-27T15:01:29.6705570+08:00.

A clean consumer installed `JingLan0v0/tracegate@0.2.2` from Mooncakes without a workspace
override or registry credentials. All 51 installed files
matched the ZIP byte for byte. Debug and Release passed. The consumer exercised unequal series sizes, the 1 ns timing boundary and a zero budget.

## Mooncakes 0.2.1 - 2026-11-26

Release source: 9b4cc8af90c03f6db9bf0697480fc1dcd9836fcb. The [GitHub Actions run](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/45763268591) passed on
Windows and Ubuntu for that commit. Full debug and release verification
and PowerShell smoke passed on a clean extraction of the publisher ZIP.

Mooncakes returned 202 Accepted for preflight and 200 OK for publication.
The [public version page](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.1) returned HTTP 200. The
[registry ZIP](https://download.mooncakes.io/user/JingLan0v0/tracegate/0.2.1.zip) SHA-256 equals the tested
publisher ZIP and the public metadata checksum:
05a5efca778d9be79dfd455e6c93a1253d4060a36a36f0ebe46cc0dc3db7bd4a

An independent consumer installed JingLan0v0/tracegate@0.2.1 from the public
registry using a fresh cache without credentials or a workspace override.
All 51 installed files matched the publisher ZIP byte for byte.
Both installed builds accepted an exact integral exponent and rejected a fractional budget that rounded to an integer in 0.2.0.
Registry publication timestamp: 11/26/2026 14:16:11.

## Mooncakes 0.2.0

Published from `b1603accb19cefcf8473e97c0aeaf643f4903a75` at 2026-11-25T10:11:02.444713+00:00.
[Release CI](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/45592206681)
succeeded on Windows and Ubuntu for this SHA. Actual archive extraction
verification completed at 2026-11-25T10:10:34.805Z. Each mode passed 9 unit
tests, 132 independent interval models and 40 independent percentile
comparisons. Both builds also passed all demos and malformed input checks.
PowerShell verified stdin and absolute paths in both single and series mode.

The 0.1.0 output matched byte for byte for the three previous CLI fixtures,
including the diagnostics and exit codes. Fractional regression tests
reproduced inconsistent X and B/E metrics and hidden invalid intervals before
the fixes. A separate test reproduced a false crossing from decimal addition.
The fixed implementation validates integer picosecond endpoints and rounds
for measurement afterward.

Preflight returned `202 Accepted` and publication returned `200 OK`. The
49-file publisher ZIP matched the Git source after newline normalization.
The public registry ZIP and all 49 files installed into a fresh consumer
matched it. SHA-256 is `6f4cf297df2ea3f4acd319ab9e4ec27065bb6ae90dd532e101e29fd00b3b67e3`. The exact-version consumer verified
fractional endpoint rounding and multi-run p95 outcomes in debug and release.

[Registry version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.2.0) ·
[Machine-readable release receipt](publication-0.2.0.json)

## Mooncakes 0.1.0

Published from `54e05f09a6a44460a6db0f6834286007561889cc` at 2026-11-23T13:23:01.429050+00:00.
The [release CI run](https://github.com/JingLan0v0/MoonTraceGate/actions/runs/45183075865)
succeeded on Windows and Ubuntu for this exact SHA. The repository is public.

Mooncakes accepted the preflight (202) and formal upload (200). The 39 files in
the release archive matched Git source after newline normalization. Full checks
in a separate extraction completed at 2026-11-23T13:22:28.131Z. Debug and
release each passed 3 unit tests, 132 independent interval models, the four-case
demo and public API example, invalid trace/rule and transport tests. PowerShell
passed as well.

An independent project with a fresh cache installed version 0.1.0 directly
from the registry. Debug and release confirmed nested self time and budget
decisions. All 39 installed files matched the verified ZIP. SHA-256:
`098a9801d22dcca6e63b809e6c0756ce6d644b5104bb3a01d7977efbfb4cc1a3`.

[Registry version](https://mooncakes.io/docs/JingLan0v0/tracegate@0.1.0) ·
[Machine-readable receipt](publication-0.1.0.json)

## Original local delivery

Checked on November 23, 2026 with the pinned MoonBit and Node.js toolchain.
The clean Git source archive is from `7415b75b5c4e71f2d88c45395e482ef1656ed9fa`. All 42 tracked files
matched the archive. SHA-256 is `5f23a46ba104dfe215645ff107368d737be6b682986fd4697e3165a6c8688c03`.
The extracted verifier completed at 2026-11-23T13:17:53.850Z.

- Debug and release each passed three core unit tests and 132 independently
  checked interval models, including 10 crossing-trace errors.
- Each mode ran the public library example, three deterministic gate outcomes
  and capture/replay of a four-span Node workload.
- Each mode checked 10 invalid trace or transport cases, four invalid rules,
  missing measurements, the 4,096-event inclusive cap, exit codes and
  stdout failure. PowerShell verified the wrapper, stdin and absolute paths.
- Reproduce using `node examples/demo.mjs` and `node scripts/verify.mjs`.
  The local archive and machine-readable evidence are in the ignored _build
  directory. This archive is for source reproduction.
