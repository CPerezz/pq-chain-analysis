# Offline notes: signed-shortcut-lost|0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122

Prepared from files only (dossier.json and source/). No chain read was made. Everything marked "to read" is unread.
Implementation source paths are relative to
`review/work/dossier/0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122-signed-shortcut-lost/source/0xe433673648c94fec0706e5ac95d4f4097f58b5fb/`.

## What the contract is

- The row's address is an EIP-1967 proxy (facts: `proxy_kind` eip1967, `upgradeable` yes, 177 bytes; OZ
  `ERC1967Proxy` source under `source/0x08cd…/`). Implementation at the block (tool read):
  0xe433673648c94fec0706e5ac95d4f4097f58b5fb, `StRSRP1Votes` (Reserve Protocol staked RSR with votes;
  `contracts/p1/StRSRVotes.sol` extends `contracts/p1/StRSR.sol`, Solidity 0.8.19). UUPS upgradeable
  (`contracts/p1/mixins/Component.sol` lines 5, 18).
- The row's own address is the proxy, which is in use per the leads (`use.calls_in_90_days`: 7 transactions, last
  block 26,333,459), so this is not an implementation-only row; no who-runs question. 21 addresses run this code
  (notes); each is its own row.
- Facts: `value_usd` 0 for the proxy.

## Signature recoveries

1. `delegateBySig(address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s)`,
   `contracts/p1/StRSRVotes.sol` lines 166-184.
   - Line 175: `ECDSAUpgradeable.recover(_hashTypedDataV4(…Delegation…), v, r, s)` — OZ upgradeable 4.9.0
     (`@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol`). ECDSA only; no ERC-1271 or
     code-size branch.
   - The recovered address is not compared with a stored value: it becomes the delegator (line 183
     `_delegate(signer, delegatee)`), checked only against its own delegation nonce (line 182).
2. `permit(owner, spender, value, deadline, v, r, s)`, `contracts/p1/StRSR.sol` lines 922-940, via
   `PermitLib.requireSignature` (`contracts/libraries/Permit.sol` lines 10-33).
   - Line 17: `if (AddressUpgradeable.isContract(owner))` → ERC-1271 `isValidSignature(hash, abi.encodePacked(r, s, v))`
     must return 0x1626ba7e (lines 18-22). Else `SignatureCheckerUpgradeable.isValidSignatureNow` (OZ 4.9.0, ECDSA
     tried first, then ERC-1271; lines 24-31).
   - So a holder whose account has real code is asked through ERC-1271 first: permit is NOT lost under EIP-8151 for
     a holder whose code answers ERC-1271. The old row note ("can no longer use delegateBySig, permit") overstates:
     only `delegateBySig` is lost.

## Direct twin of the signed act

- `delegate(address delegatee)`, `contracts/p1/StRSRVotes.sol` lines 162-164: `_delegate(_msgSender(), delegatee)` —
  the same act for the same party without a signature. Also `stakeAndDelegate` (lines 187-199) for a staker.
- (For permit, `approve` is at `contracts/p1/StRSR.sol` line 781, but permit itself stays open through ERC-1271.)

## Guards on the signed path (delegateBySig, rule 7)

| Guard | Where | Getter / slot |
|---|---|---|
| Expiry | line 174 `block.timestamp <= expiry` | per signature; no state read |
| Delegation nonce | line 182 `nonce == _useDelegationNonce(signer)` | `delegationNonces(address)` (StRSR.sol line 946); per signer |
| Pause / freeze | none: `delegateBySig` and `_delegate` (lines 220-229) have no `notFrozen`/pause modifier | — |
| Cap / window / phase | none | — |

The signed path has no global guard; it is live whenever the proxy runs this implementation.

## Likely root issue and pattern

- Likely `finding`, PQ-19, `signed-shortcut-lost`, INFORMATIONAL, impact liveness (no funds involved: delegation of
  votes only).
- Deciding lines: StRSRVotes.sol 175 (ECDSA only), 183 (recovered address is the delegator), 162-164 (direct
  `delegate`). A holder whose account takes real code loses `delegateBySig` and keeps `delegate`; an EIP-7702
  delegation keeps working.
- The card must name `delegateBySig` only and say permit stays open via ERC-1271 (Permit.sol lines 17-22); put that
  in `ruled_out`.
- Whose: users (stakers).
- The implementation can be swapped by an upgrade (UUPS); the card speaks of the code at the block.

## State reads at block 26,438,999 (minimum)

None is needed to settle the verdict: the implementation slot is already a tool fact, and the signed path has no
state guard. Optional, to show the proxy is initialized and in use if a check wants it:
1. `main()(address)` on 0x08cd1a59c44b79ebd0dbdaaacdf6043bf0ada122 (Component, `contracts/p1/mixins/Component.sol`
   line 21) — non-zero.

Count: 0 required (1 optional).
