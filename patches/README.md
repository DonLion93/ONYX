# Downstream patches

Keep downstream patches small, documented and independently reviewable.

Before adding a patch:
1. Identify the exact upstream revision it targets.
2. Explain the security or product requirement it implements.
3. Include tests and a rollback path.
4. Review the impact on Tor Browser fingerprinting resistance, isolation and updates.

Do not add preference overrides, extensions, or branding changes that weaken the upstream security model. The initial ARM64 test milestone intentionally carries no downstream patches.
