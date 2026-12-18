# Build notes

## Milestone 0: establish a reproducible upstream build

The first milestone is an unchanged Tor Browser for Android ARM64 test build. It validates the build environment; it is not yet a customized ONYX browser.

Planning estimates for an isolated Linux VM/runner:
- Ubuntu 24.04 or a currently supported compatible distribution
- At least 150 GB free disk space
- 16 GB RAM minimum; 32 GB is more comfortable
- Stable network access and enough time for a large source/toolchain build

Install prerequisites from the current Tor Browser Build documentation. Do not blindly disable AppArmor, user namespaces, or other host security controls to make a build work. Diagnose the specific failure and use a disposable VM if necessary.

## Build sequence

1. Review current upstream instructions and target names.
2. Run `scripts/bootstrap-upstream.sh`.
3. Run `scripts/build-arm64-test.sh`.
4. Verify the resulting APK with `scripts/verify-apk.sh path/to/file.apk`.
5. Record upstream commit, build environment, artifact hash and test results.

The RBM command in the script is a starting point and must be checked against upstream documentation before use; upstream targets can change.

## Security validation before any real-world use

- Confirm traffic remains on Tor and there is no direct fallback.
- Test DNS and IP behavior, including Tor outage/kill-switch behavior.
- Check WebRTC and other potential network leak surfaces.
- Confirm JavaScript security level and bridge behavior.
- Test cookies, site data, cache and history across explicit exit and restart.
- Review update/signing behavior, package identity, licenses and trademarks.

A passing build or a single leak test does not prove anonymity. Do not use experimental builds for sensitive activity.
