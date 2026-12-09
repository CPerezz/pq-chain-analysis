---
id: depositwallet-e4aec02d-rotate-signer-before-migrating
format: 2
title: DepositWallet owner must start a key rotation before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can start a transfer to a new key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  name: "DepositWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c#code
  proxy_of: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  copies: 26
  family: "0x233c4b01a490c9b9029b25fbb28bec1d84599bc37cf118f50d49f7b4cfffb396"
  upgradeable: "yes"
  admin: "0x623ac749858298ee338bdf705d2b0570d4551838"
value:
  usd: 58
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Call execute to start transferOwnership to a new address, and complete the handover, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000058ca52ebe0dadfdf531cde7062e76746de4db1eb"
  says: the proxy runs the verified DepositWallet implementation
  for:
  - notes
- id: owner
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: owner()(address)
  is: "0x623ac749858298ee338bdf705d2b0570d4551838"
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
  - admin
- id: owner-code
  code: "0x623ac749858298ee338bdf705d2b0570d4551838"
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0x623ac749858298ee338bdf705d2b0570d4551838"
  is: 1
  says: the owner has sent one transaction
  for:
  - notes
- id: execute-gate
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [187, 189]
  has: isValidSignature(batchDigest, _signature) == ERC1271_MAGIC_VALUE, InvalidSignature()
  says: every batch, the wallet's only entry point for an outside call, needs a valid signature
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-ecdsa-only
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [448, 450]
  has: 'return (signer != address(0)) && (ECDSA.tryRecoverCalldata(hash, signature) == signer);'
  says: the signature check is always plain ECDSA against the resolved signer, regardless of that signer's code
  for:
  - evidence-1
  - justification
  - what
- id: onlyself-mod
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [69, 72]
  has: require(msg.sender == address(this), OnlySelf());
  says: transferOwnership and the upgrade function run only from inside a signed batch, never by a direct call
  for:
  - evidence-2
  - justification
  - what
- id: transferownership-src
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [243, 245]
  has: function transferOwnership(address _newOwner) external onlySelf {
  says: transferOwnership is the owner's own replacement path, reachable only through a signed batch
  for:
  - action
  - evidence-2
  - what
- id: handover-ecdsa
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/libraries/Ownable.sol
  line: 151
  has: require(ECDSA.recoverCalldata(digest, _signature) == pending, InvalidSignature());
  says: completing the handover needs the new owner's own ECDSA signature, not the old owner's
  for:
  - action
  - evidence-2
  - what
- id: exec-nofactory
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  data: "0xe8c8bf64000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x623ac749858298ee338bdf705d2b0570d4551838"
  reverts: true
  says: not even the owner can call execute directly; only the factory may
  for:
  - evidence-2
  - what
- id: initialize-again
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: initialize(address)
  args:
  - "0x000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  is: "58059606"
  says: the wallet holds 58.06 USDC
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-17
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is the only entry and its signer check is always ECDSA (lines 442-451, comment line 449); transferOwnership is self-only; checks ok."
  claims: "c70011ce1d5d5d0ac64fbbc1eb19333ec85a37323ba084a20d75eeda7bbceb87"
related: []
---

## What happens

This DepositWallet runs owner-signed batches by ECDSA only, deliberately ignoring any code at the owner. If the owner's account takes real code, batches and the two-step ownership transfer both need the old key, so nothing can move again.

## Evidence

- [execute](https://sourcify.dev/server/repo-ui/1/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb) is the wallet's only outside entry point, and its signature check always does plain ECDSA, never ERC-1271, against the resolved signer.
- [transferOwnership and the session-signer functions](https://sourcify.dev/server/repo-ui/1/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb) can be called only from inside a signed batch, never directly by the owner.
- The [wallet](https://etherscan.io/address/0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c) holds 58.06 USDC.

## Reviewer notes

### Mechanism

The address is a minimal proxy (LibClone, carrying immutable factory and id args) at the EIP-1967 implementation slot of DepositWallet 0x58ca52ebe0dadfdf531cde7062e76746de4db1eb, initialized. Its only outside entry point, execute (lines 172-215), is onlyFactory and requires isValidSignature(batchDigest, signature) == the ERC-1271 magic value (line 188) before running any call. isValidSignature (lines 401-423) resolves the signer (owner, or an authorized session signer) and hands it to the parent Solady ERC-1271 flow, which in this override always calls _erc1271IsValidSignatureNowCalldata (lines 442-451): "always ECDSA, regardless of signer.code.length" (comment, line 449), i.e. ECDSA.tryRecoverCalldata(hash, signature) == signer, with the ERC-1271 branch Solady would otherwise take for a signer with code deliberately removed. transferOwnership, the session-signer setters and upgrade are all onlySelf (modifier, lines 69-72: msg.sender == address(this)), reachable only from inside a call the wallet makes to itself during a signed batch. transferOwnership (lines 243-245) only sets a pending owner; completing the handover (Ownable.sol, _completeOwnershipHandover, line 151) needs the new owner's own ECDSA signature over an EIP-712 digest, not the old owner's. So the escape is: while the owner's key still controls an empty-code address, sign one batch that calls transferOwnership(newAddress); the new address (anyone, since completion is permissionless) then completes the handover with its own signature. Once the owner's address itself has real code, no batch can ever be signed again, by ECDSA or otherwise, and the wallet is stuck as is.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 26 addresses running this proxy code; this is the family's richest by stablecoin holdings.
- Ruled out: a lost signed shortcut (PQ-19): there is no direct-call path at all; even the owner calling execute directly reverts, and every owner-only function (transferOwnership, upgrade, session-signer changes) is onlySelf, reachable only from inside a signed batch, so there is no "direct call" escape for the owner to fall back on.
- Ruled out: an ERC-1271 route for a migrated owner: the override explicitly always does ECDSA, by design ("regardless of signer.code.length"), so a migrated owner's new code is never asked.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset owner: owner() returns a non-zero address and initialize reverts as already initialized.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
