# ONYX

ONYX is an experimental Android privacy-browser project based on the Tor Browser for Android build.

## Important status

The first milestone is an **unchanged upstream Tor Browser Android ARM64 test build**. This verifies the reproducible build environment only. It is not yet a branded ONYX browser and does not implement the privacy profile below.

Do not use test builds for sensitive activity. Do not describe ONYX as an official Tor Project product.

## Target

- Android ABI: `arm64-v8a`
- Build host: isolated Linux runner (Ubuntu 24.04 or compatible)
- Upstream: https://gitlab.torproject.org/tpo/applications/tor-browser-build

## Repository layout

- `config/privacy-profile.yaml`: product requirements; documentation only, not automatically applied.
- `branding/onyx-mark.svg`: draft project mark.
- `patches/`: reviewed downstream patches (initially empty).
- `scripts/`: bootstrap, build and APK verification helpers.
- `.github/workflows/`: self-hosted ARM64 test-build workflow.

## Local setup

1. Review the upstream Tor Browser build documentation and current target names.
2. Use a disposable/isolated Linux VM with at least 150 GB free disk and preferably 32 GB RAM.
3. Install the upstream documented prerequisites, Docker/Podman as required, Git, Java and Android SDK tools.
4. Run `scripts/bootstrap-upstream.sh`.
5. Run `scripts/build-arm64-test.sh`.

The exact RBM target can change upstream. Confirm it against the current upstream documentation before starting a long build.

## Security principles

- Tor-only networking; no direct-connection fallback.
- Preserve Tor Browser's anti-fingerprinting and isolation model.
- JavaScript security level intended: Safest.
- No account, cloud sync, telemetry or browsing-history persistence.
- Clear site data and temporary state on explicit exit.
- Do not add arbitrary extensions or preference overrides without security review.

A successful build is not proof of anonymity. Validate DNS/IP routing, Tor outage behavior, WebRTC, persistence, bridge behavior and the JavaScript security level before any real-world use.

## Legal and branding

Review all upstream licenses and trademark requirements before distributing a fork. ONYX must not imply endorsement by the Tor Project.
