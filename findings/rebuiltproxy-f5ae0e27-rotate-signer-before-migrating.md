---
id: rebuiltproxy-f5ae0e27-rotate-signer-before-migrating
format: 2
title: Signed calls fail if a whitelisted signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a listed signer moves its account to real code; the owner can swap the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  name: RebuiltProxy
  code: bytecode
  code_url: https://etherscan.io/address/0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd#code
  proxy_of: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: 'Owner: replace a listed signer (addAddressToWhitelist, removeAddressFromWhitelist) before that signer''s
  account takes real code.'
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  says: the ZeppelinOS implementation slot points at the unverified implementation
  for:
  - proxy_of
- id: admin-slot
  storage: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x4fea14bf21be36cec7d03af5c20a8af891d87842'
  says: the proxy admin slot names an account that can upgrade
  for:
  - upgradeable
- id: upgrade-src
  source: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  file: AdminUpgradeabilityProxy.sol
  lines:
  - 83
  - 85
  has: function upgradeTo(address newImplementation) external ifAdmin { _upgradeTo(newImplementation); }
  says: the proxy admin can replace the implementation
  for:
  - upgradeable
- id: dispatch
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 630485b6361461
  says: the implementation dispatches on selector 0x0485b636, the signed function
  for:
  - what
- id: ecrec
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 60019360a0808401949293601f19830193908390039091019190865af115
  says: a call to the precompile at address 1 with GAS (all gas forwarded), its result read back
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 5b905060076000610ec6838a8a8080601f01602080910402602001604051908101604052809392919081815260200183838082843750612f0f945050505050565b600160a060020a0316815260208101919091526040016000205460ff161515610f39
  says: the recovered address indexes mapping slot 7 and its low byte must be nonzero, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-a
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the implementation
  for:
  - what
- id: no-1271-b
  bytecode: '0x8d6b27b731567cd120cbd8dddfda534080974799'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the implementation
  for:
  - what
- id: owner
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: owner()(address)
  is: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  says: owner() is this account
  for:
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  min: 1
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: add-owner
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: addAddressToWhitelist(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  is: true
  says: the owner can call the add function (the read returns true for an address not yet listed)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: addAddressToWhitelist(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: another caller's add reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-owner
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: removeAddressFromWhitelist(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x9e2655bda4940dfb9e446110f7180f7da1e58822'
  is: false
  says: 'the owner can call the remove function (false: that address is not listed)'
  for:
  - action
  - evidence-2
- id: remove-other
  call: '0xf5ae0e27cf423b1ed6513c3ca35cc14c22ee66fd'
  fn: removeAddressFromWhitelist(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: another caller's remove reverts
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZeppelinOS proxy (RebuiltProxy, owner a live plain account with 450 transactions, holds 0.0009735
    ETH) whose unverified implementation 0x8d6b27b7 recovers the signer of 0x0485b636 with ecrecover (all gas forwarded)
    and accepts it only if it is on an owner-edited whitelist; no ERC-1271 path (both selectors absent): INFORMATIONAL
    PQ-17 notice, candidate because the code is unverified. Refuter unsure, no sentence false. Objections resolved:
    (1) no listed signer identified and (2) use/dormancy and whose funds not established: both need AddressAdded/AddressRemoved
    logs from deployment and per-contract use data that no check can give; the card says so (Activity and whose
    ''not established'') and its sentences are conditional (''a listed signer whose account takes real code'').
    I did not read the logs for a 2 USD contract. (3) direct path not read in unverified code: the author''s decompile
    shows other functions need the owner and none was seen to move funds without the signature; left as an unverified
    lead, not a claim.'
related: []
---

## What happens

The contract's signed function recovers an ECDSA signer from a signature and accepts it only if that signer is on a whitelist its owner edits. A listed signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The code behind the proxy](https://etherscan.io/address/0x8d6b27b731567cd120cbd8dddfda534080974799#code) recovers the signer with ecrecover and reverts unless that signer is on the whitelist.
- The whitelist is edited through functions the proxy's [owner](https://etherscan.io/address/0x9e2655bda4940dfb9e446110f7180f7da1e58822) calls; the same calls from another address revert.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS admin proxy (verified source) whose implementation slot holds 0x8d6b27b731567cd120cbd8dddfda534080974799, which is unverified. The tool's header read it as not a proxy because it does not know that slot. In the implementation's bytecode, the function with selector 0x0485b636 hashes its six arguments, wraps the hash, copies the signature argument to memory and calls the precompile at address 1 with all gas forwarded (recover routine at 0x2f0f). It then reads mapping slot 7 at the recovered address and reverts with 'The signature is an incorrect...' when the low byte is zero. The mapping is written by addAddressToWhitelist (0x7b9417c8) and removeAddressFromWhitelist (0x286dd3f5), both callable only by owner(), which is slot 1. Read from bytecode and a decompiler's output, not verified source. The proxy admin (0x4fea14bf21be36cec7d03af5c20a8af891d87842, an account with 8 transactions) can also swap the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has neither isValidSignature selector 0x1626ba7e nor the legacy 0x20c13b0b, so a signer with real code is never asked.
- Ruled out: Fixed gas: the call to the precompile is preceded by GAS (all gas forwarded), so no gas amount is fixed.
- Ruled out: Setter: the owner is an account with 450 transactions; eth_call from it succeeds on both whitelist functions and from another address reverts, so the whitelist can be changed today.
- Ruled out: Paused or closed: paused() is false at the block and the planet, auction and balance contract slots are set, so the path is not closed.
- Ruled out: Direct path: other functions in the decompiled code require the caller itself to be whitelisted (a lead, not checked); none does what the signed function does.
- Ruled out: Implementation address itself: it is only reached through proxies; the proxy is the address in use.

### Questions

- Which addresses are on the whitelist at block 26,438,999 (AddressAdded 0xd1bba68c... and AddressRemoved 0xf1abf01a... events of the proxy), and does any of them hold real code now? State does not show it; logs do.
- Has anyone called 0x0485b636 or any whitelisted function in the last 90 days, and which contract relies on this one (the planet contract 0x06a6a7af298129e3a2ab396c9c06f91d3c54aba8 is stored at slot 15)? The dossier has no use data.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
