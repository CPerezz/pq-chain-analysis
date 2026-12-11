---
id: contract-c295c2cf-rotate-signer-before-migrating
format: 2
title: Oxide name registry's domain owner key must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the domain owner key moves to real code; the contract owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  code: decompiled
  code_url: code/0xb358bf175d9ff11023ee8b571b1b034285ba45d63d5767354b6ac1bd5497ba10.sol
  copies: 5
  family: 301e717e3ead24a0657f5f64bc8ebfc4
  upgradeable: 'no'
  admin: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the domain owner with updateDomainOwner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  has: 5b6001600160a01b03161461093a5760405163278e32a1
  says: the recovered signer is compared with the stored domain owner and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: domain-owner
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: domainOwner()(address)
  is: '0x078987244486FF338f74db48530AFBd3abA60fD5'
  says: the stored domain owner at the block
  for:
  - what
- id: no-1271
  bytecode: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: rotate
  bytecode: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  has: 5b6107046107aa565b6006546040517f883c58dbc273aa7dd01774de638ced4b048faa6cfc94c8f0d0abbc64a87be60c
  says: updateDomainOwner runs the owner check, then emits DomainOwnerUpdated and writes the domain owner slot
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: owner()(address)
  is: '0x8c5EE3f90cA6D24eD2e2c1817f0caEE89e521601'
  says: the contract owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  min: 673
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: controller-gate
  bytecode: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  has: 60095433906001600160a01b0316811461034757
  says: the signed functions require the caller to be the registration controller
  for:
  - what
- id: controller-unset
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: registrationController()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no registration controller is set at the block
  for:
  - what
- id: set-controller
  selector: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: updateRegistrationController(address)
  says: the code has a function to set the registration controller
  for:
  - evidence-2
  - what
- id: name
  call: '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Oxide NameRegistry
  - '1'
  - 1
  - '0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it Oxide NameRegistry
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c295c2cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Oxide name registry (unverified): claims and changes need the stored domain owner''s ECDSA signature;
    the owner can replace it with updateDomainOwner. Closed today (no controller set), reopenable by the owner.
    PQ-17 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode (decompiled lead) shows ecrecover compared to the stored domain owner, no 1271; the owner, a live code-less account, can call updateDomainOwner. Closed today with a setter for the controller, stated as such. PQ-17 INFORMATIONAL fits."
  claims: "af106365d05e46e01d681ba7f289705aff939eb6b1ed1345b060759d85df9eae"
related: []
---

## What happens

This Oxide name registry lets names be claimed or changed only with a signature from its stored domain owner. If that key's account moves to real code, the check fails; an EIP-7702 delegation keeps working. Claims are closed today: no registration controller is set; the owner can set one.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc295c2cf67c2f9811f9815db5cf0f99e0312dcf6#code) recovers the signer with ECDSA and reverts unless it equals the stored domain owner.
- The [owner](https://etherscan.io/address/0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601) can replace the domain owner and set the registration controller.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode with a decompiler as a lead. The two signed functions (selectors 0x294aa9de and 0x49c2ce45) first require msg.sender to equal the registration controller (slot 9, check at 0x311). They then build an EIP-712 digest, recover the signer through ECDSA (staticcall to precompile 0x01 with all remaining gas, at 0xe41), and compare it with the domain owner in slot 6 (0x8b3-0x921), reverting with 0x278e32a1 on mismatch; on success they mark the nonce used and write the name. updateDomainOwner (0xee71a7fb) is behind the Ownable owner check (slot 2, 0x7aa) and writes slot 6. updateRegistrationController (0xe3d0d01e) is owner-only too. At the block the controller is zero, so no call reaches the signature check; the owner EOA (nonce 673) can set a controller and reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a domain owner with code: the ERC-1271 selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (GAS before STATICCALL).
- Ruled out: the copy 0xa9863b8f573d62377d987ccb9af6e0000f99d14a runs the same code with its own state (another domain owner and a set controller); its replay is about that address, not this one, and is not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
