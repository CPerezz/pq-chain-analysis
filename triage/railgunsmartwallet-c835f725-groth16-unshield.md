---
id: railgunsmartwallet-c835f725-groth16-unshield
format: 2
title: Second Railgun shielded pool pays out on proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc835f7252338e1a7a533927c64fc148d6a940c5f"
  name: "RailgunSmartWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc835f7252338e1a7a533927c64fc148d6a940c5f#code
  proxy_of: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3eb5b3409bb444440afcf1b215d520f5be980a77"
value:
  usd: 1625
  whose: users
  basis: held
activity:
  txs_90d: 621
  last:
impact:
action:
evidence_level: source
checks:
- id: pairing
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: Snark.sol
  line: 132
  has: "success := staticcall(sub(gas(), 2000), 8, input, PAIRING_INPUT_WIDTH, out, 0x20)"
  says: the proof check calls the BN254 pairing precompile at address 8
  for: [what, evidence-1]
- id: verifycall
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunLogic.sol
  line: 477
  has: "if (!Verifier.verify(_transaction)) return (false, \"Invalid Snark Proof\");"
  says: a transaction is valid only if its SNARK proof verifies
  for: [what, evidence-1]
- id: unshieldpay
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunLogic.sol
  line: 335
  has: "token.safeTransfer(address(uint160(uint256(_note.npk))), base);"
  says: an unshield sends the pool's ERC20 tokens to the address in the note
  for: [what, evidence-1]
- id: author
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunLogic.sol
  line: 23
  has: "* @author Railgun Contributors"
  says: the verified source names Railgun as its author
  for: [notes]
- id: unshield
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunSmartWallet.sol
  line: 115
  has: "RailgunLogic.transferTokenOut(_transactions[transactionIter].unshieldPreimage);"
  says: transact pays out the unshield of each validated transaction
  for: [what, evidence-1]
- id: impl
  storage: "0xc835f7252338e1a7a533927c64fc148d6a940c5f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000051a87ccb1e1cc35013ceb967953edf94815ce923"
  says: the proxy delegates to the RailgunSmartWallet implementation 0x51a8...e923
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Railgun shielded pool, a separate deployment from Railgun's main pool, holds its users' tokens and pays out an
unshield when a Groth16 proof over BN254 verifies. With the setup's trapdoor a quantum computer forges such proofs
and empties the pool.

## Evidence

- In the [implementation's verified source](https://etherscan.io/address/0x51a87ccb1e1cc35013ceb967953edf94815ce923#code), each spend needs a BN254 Groth16 proof, and an unshield then sends the pool's tokens out.

## Reviewer notes

### Mechanism

A PausableUpgradableProxy (deployed at block 24,702,699 by 0x3674...3e29) delegating to RailgunSmartWallet 0x51a8...e923,
the same Railgun code as the main pool 0xfa70...a4b9 (carded) plus a bundler setting. transact validates each
transaction (RailgunLogic.validateTransaction -> Verifier.verify -> Snark.verify, pairing at 0x08) and pays unshields
with transferTokenOut. 621 calls in the 90 days to the block (XATU).

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.

### Questions

- Who runs this deployment, and who holds the proxy's admin? Severity waits on who can upgrade it.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
