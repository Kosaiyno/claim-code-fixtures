# Claim-code fixtures

Synthetic fixtures for a claim-vs-code verification demo. Every file is pinned
by commit SHA so the content cannot change.

- `contracts/CappedToken.sol` — supply really is capped on every mint path.
- `contracts/PausableToken.sol` — owner-only `pause()` exists.
- `contracts/MintableCappedToken.sol` — public mint is capped, privileged mint is not.
- `contracts/Treasury.sol` — `withdraw` is treasury-gated.
- `claims/*.md` — claim documents used as the claim side of each check.

No deployment is required: the verifier reads the pinned source text.
