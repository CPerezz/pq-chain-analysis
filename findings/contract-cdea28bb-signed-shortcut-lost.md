---
id: contract-cdea28bb-signed-shortcut-lost
format: 2
title: Cozy protection token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  code: bytecode
  code_url: https://etherscan.io/address/0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988#code
  copies: 20
  family: 1af978b4357da3029f9f9d34afe25dfe
  upgradeable: 'no'
  admin: '0x1725d89c5cf12f1e9423dc21fdadc81c491a868b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: name()(string)
  is: Cozy-USDC-6-Convex Curve tBTC Trigger
  says: the token's name is a Cozy protection token
  for:
  - what
- id: supply
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: permit-ok
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbd2bc51611d1c055342cca469234cc50f603d7b000553addc4070ad1139f3b4644cc70429a94e1222e2fa2afea1fdfb75e82fa1ca5902038d943e351072d678e'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbd2bc51611d1c055342cca469234cc50f603d7b000553addc4070ad1139f3b4644cc70429a94e1222e2fa2afea1fdfb75e82fa1ca5902038d943e351072d678e'
  reverts_with: Invalid signature
  says: 'the same signature for another owner is rejected: the recovered address must be the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: approve(address,uint256)
  says: the direct approve function exists
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdea28bb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Cozy protection token (unverified code): permit recovers an EIP-712 signature and requires
    the named owner, shown by two simulated calls at the block (accepted for the signer''s own address, reverted
    ''Invalid signature'' for another), and approve is the direct path; no ERC-1271 selector. A holder whose account
    takes real code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL, kept
    a candidate because the code is unverified. No tokens exist at the block (totalSupply 0). The refuter agreed.
    Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) accepts a signature only when ecrecover matches the named owner (permit-ok/permit-bad checks), while approve sets allowance by direct call"
  claims: "0e3ffd789e0d8a69a733978af69f6f616da447c1fb08192afa5a36981f015fde"
related: []
---

## What happens

This Cozy protection token lets a holder approve a spender with a signed permit, checked against the holder named in the call. A holder whose account takes real code can no longer use permit; approve still works. No tokens exist at the block.

## Evidence

- [Bytecode](https://etherscan.io/address/0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988#code): permit accepts a signature by the named holder and rejects the same signature for another holder.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) builds an EIP-712 digest with domain (name, chainId, verifyingContract), recovers the signer and requires it to equal the owner argument, else reverts 'Invalid signature'. A simulated permit signed by the key 0x...01 for its own address succeeds; the same signature with another owner reverts. approve (0x095ea7b3) is the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: a gas amount fixed for the recovery: the scanner found no constant gas, and the simulated permit succeeds through the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
