# Offline notes: signed-shortcut-lost|0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988

Prepared from files only (dossier.json and source/). No chain read was made. Everything marked "to read" is unread.
Source path: `review/work/dossier/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988-signed-shortcut-lost/source/0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988/Toll.sol`.

## What the contract is

- `toll` (contract at `Toll.sol` line 276; token name "Toll", symbol "TOLL", lines 277-278), a fixed-supply ERC-20
  with EIP-2612 permit, Solidity 0.8.26. The whole supply is minted once in the constructor (line 291); no mint, pause
  or owner functions exist in the file. Transfers ask an immutable screening contract `gauge.maypass(from/to)`
  (lines 279, 290, 294-297). Not a proxy (facts: `upgradeable` "no", `admin` empty).
- Facts: verified, 3,895 bytes, holds nothing priced.
- Use leads: 26 transactions in the 90 days to the block, last block 25,806,788; no recoveries recorded
  (`recoveries_to_block_24_7m` null).

## Signature recovery

- One: `permit(owner, spender, value, deadline, v, r, s)`, `Toll.sol` lines 218-237.
  - Line 231: `sig.recover(digest, v, r, s)` → library `sig` lines 83-87: low-s and v checks, then bare `ecrecover`
    (line 86). No ERC-1271 or code-size branch, no checker library.
  - Line 232: `signer == address(0) || signer != owner` reverts: the recovered address must equal the `owner` named
    in the call (the token holder).

## Direct twin of the signed act

- `approve(address spender, uint256 value)`, `Toll.sol` lines 149-152: `_approve(_sender(), spender, value, true)` —
  same act, same party, no signature.

## Guards on the signed path (rule 7)

| Guard | Where | Getter / slot |
|---|---|---|
| Deadline | line 227 | per signature |
| Nonce | lines 228, 234 | `nonces(address)` (line 210); per owner |
| Screening (`gauge.maypass`) | only in `_move` (lines 294-297): applies when the allowance is spent by `transferFrom`, not to `permit` or `approve` | gauge address is an immutable (bytecode), not needed for this verdict |
| Pause / cap / window | none in the code | — |

No global guard: permit is open to any holder.

## Likely root issue and pattern

- Likely `finding`, PQ-19, `signed-shortcut-lost`, INFORMATIONAL, impact liveness.
- Deciding lines: 86 (bare `ecrecover`), 232 (recovered must equal the named owner), 149-152 (direct `approve`).
  A holder whose account takes real code loses `permit` and keeps `approve`; an EIP-7702 delegation keeps working.
- Whose: users (token holders).
- Plain contract, not an implementation for proxies: no who-runs question.

## State reads at block 26,438,999 (minimum)

None is needed to settle the verdict: no state guard sits on the signed path, and the supply is fixed in the
constructor. Optional:
1. `totalSupply()(uint256)` on 0x6a70c722a96b4c091b14640c6c6a1ab2d62dc988 — non-zero (holders exist).

Count: 0 required (1 optional).
