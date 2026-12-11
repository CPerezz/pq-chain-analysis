# Offline notes: signed-shortcut-lost|0x4fd63966879300cafafbb35d157dc5229278ed23

Prepared from files only (dossier.json and source/). No chain read was made. Everything marked "to read" is unread.
Source paths are relative to
`review/work/dossier/0x4fd63966879300cafafbb35d157dc5229278ed23-signed-shortcut-lost/source/0x4fd63966879300cafafbb35d157dc5229278ed23/`.

## What the contract is

- `StablePhantomPool` (`contracts/StablePhantomPool.sol` line 41, `is StablePool`), a Balancer V2 pool whose pool token
  (BPT) is pre-minted to the Vault (`_MAX_TOKEN_BALANCE = 2**112 - 1`, line 47; comment lines 821-828). Built on
  `@balancer-labs/v2-pool-utils` `BasePool` (line 49) → `BalancerPoolToken` → Balancer's own `ERC20Permit` copy
  (Solidity ^0.7.0). Not a proxy (facts: `upgradeable` "no").
- Facts: verified, 22,003 bytes, `admin` empty, `value_usd` 0 (the pool's assets sit in the Balancer Vault, not here).
  3 addresses run this code (notes). `scan.dependent_codes` 2 (lead: codes that reference it; not read).
- Use leads: 0 transactions to it in the 90 days to the block; `recoveries_to_block_24_7m` null.
- Project slug: the import paths name Balancer's packages, which is not evidence of who deployed or runs this pool;
  leave `project` out unless a check shows it.

## Signature recovery

- One: `permit(owner, spender, value, deadline, v, r, s)`,
  `@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol` lines 36-58.
  - Line 53: bare `ecrecover(hash, v, r, s)`; line 54: `signer != address(0) && signer == owner`.
  - No ERC-1271 or code-size branch, no checker library.
- The recovered address is compared with the `owner` named in the call (the BPT holder).

## Direct twin of the signed act

- `approve(address spender, uint256 amount)`, `@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol`
  lines 135-138: `_approve(msg.sender, spender, amount)` — same act, same party, no signature.
- Also: the Vault needs no approval at all (`BalancerPoolToken.allowance` returns max for the Vault,
  `@balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol` lines 57-63), so joins and exits through the Vault
  never need permit.

## Guards on the signed path (rule 7)

| Guard | Where | Getter / slot |
|---|---|---|
| Deadline | ERC20Permit.sol line 46 | per signature |
| Nonce | lines 48, 56 | `nonces(address)` (line 63); per owner |
| Pause | none: `whenNotPaused` is used on pool operations (e.g. `BasePool.sol` lines 139, 155), not on `permit` or `approve` | — |
| Cap / window / phase | none | — |

No global guard: permit is open to any BPT holder whatever the pool's pause or recovery state.

## Likely root issue and pattern

- Likely `finding`, PQ-19, `signed-shortcut-lost`, INFORMATIONAL, impact liveness.
- Deciding lines: ERC20Permit.sol 53-54 (ECDSA only, recovered must equal the named owner), ERC20.sol 135-138
  (direct `approve`). A BPT holder whose account takes real code loses `permit` and keeps `approve`; an EIP-7702
  delegation keeps working.
- Whose: users (BPT holders).
- Plain contract, not an implementation for proxies: no who-runs question.

## State reads at block 26,438,999 (minimum)

None is needed to settle the verdict: no state guard sits on the signed path. Optional, so the card can say whether
anyone holds BPT outside the Vault (`totalSupply` is the constant pre-mint and says nothing):
1. `getVirtualSupply()(uint256)` on 0x4fd63966879300cafafbb35d157dc5229278ed23 (`contracts/StablePhantomPool.sol`
   line 853; it calls the Vault's `getPoolTokens`).

Count: 0 required (1 optional).
