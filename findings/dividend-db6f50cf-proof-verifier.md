---
id: dividend-db6f50cf-proof-verifier
format: 2
title: AZTEC Dividend validator accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: "The ACE still routes DIVIDEND_PROOF to this forgeable check; its owner can invalidate it in the ACE."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdb6f50cf0c521a98b6852839aa5cbea4e2430052"
  name: "Dividend"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdb6f50cf0c521a98b6852839aa5cbea4e2430052#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Invalidate DIVIDEND_PROOF (66561) in the ACE so a forged proof can never validate here again."
evidence_level: source
checks:
- id: static
  source: "0xdb6f50cf0c521a98b6852839aa5cbea4e2430052"
  file: Dividend.sol
  line: 12
  has: "* The intended use case is to call this externally via `staticcall`."
  says: the validator is meant to be called on its own, by staticcall
  for: [what, notes]
- id: pairing
  source: "0xdb6f50cf0c521a98b6852839aa5cbea4e2430052"
  file: Dividend.sol
  line: 600
  has: "let success := staticcall(gas, 8, 0x20, 0x180, 0x20, 0x20)"
  says: it checks proofs with the BN254 pairing precompile
  for: [what, evidence-1]
- id: no-proxy
  storage: "0xdb6f50cf0c521a98b6852839aa5cbea4e2430052"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: ace-routes
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  fn: "getValidatorAddress(uint24)(address)"
  args: ["66561"]
  is: "0xdb6f50cf0c521a98b6852839aa5cbea4e2430052"
  says: the ACE still maps the Dividend proof id to this validator
  for: [what, justification]
- id: ace-owner
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  fn: "owner()(address)"
  is: "0x19b8328f54017a6fa3a277209b7b6c5d2b50a4a2"
  says: the ACE's owner can invalidate this proof registration
  for: [justification, action]
- id: reg-dai2
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x82a6dcbfda2312089398c7bc112ada7fbe9a37fc"]
  is: "0"
  says: one of the two DAI note registries the ACE ever created holds no tokens
  for: [justification]
- id: reg-dai3
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8cf88030a10efd9a2c4b0f094c5336e68a7a09e"]
  is: "0"
  says: the third DAI note registry the ACE ever created holds no tokens
  for: [justification]
- id: dividend-no-public-value
  source: "0xdb6f50cf0c521a98b6852839aa5cbea4e2430052"
  file: Dividend.sol
  line: 101
  has: "mstore(0x240, 0x00)             // publicOwner"
  says: a Dividend proof's output always carries a zero publicOwner and public value (kPublic := 0, line 104)
  for: [what, notes]
- id: ace-no-replace
  source: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  file: ACE.sol
  line: 2461
  has: "require(validators[epoch][category][id] == address(0x0), \"existing proofs cannot be modified\");"
  says: the ACE refuses to set a new validator for an already-set proof id; invalidating this one is final, not a swap
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Dividend checks proofs with the BN254 pairing (Dividend.sol 600) against the CRS t2 point; ACE still maps 66561 to it, not disabled; owner may invalidateProof (ACE.sol 2367)"
  claims: "160085c8a08a76310a337fb1ae140db0bb305be25226937ba99d54a5e32048b4"
related: []
---

## What happens

This AZTEC protocol Dividend validator checks note proofs with a BN254 pairing against AZTEC's trusted setup, and is
called on its own by the AZTEC Cryptography Engine. With the setup's trapdoor a quantum computer proves false
note transfers for the assets that rely on it.

## Evidence

- In the [verified source](https://etherscan.io/address/0xdb6f50cf0c521a98b6852839aa5cbea4e2430052#code), the validator is called by staticcall and checks proofs with the pairing precompile.

## Reviewer notes

### Mechanism

Dividend has no storage and makes no calls but to precompiles. The ACE (0xb9bb...e839) still maps DIVIDEND_PROOF
(66561) to this address (getValidatorAddress); its entire log history (14 events) holds only three SetProof calls
ever: JoinSplit (65793), BilateralSwap (65794) and Dividend (66561) -- MINT_PROOF/BURN_PROOF were never set. A
Dividend proof's publicOwner and public value are hardcoded to 0 (Dividend.sol 101/104), so a forged one never
triggers ACE's transferPublicTokens directly; what it does do is let the output note -- which is supposed to be a
fixed percentage of the input note -- enter the registry's note set without actually being that percentage. A note
inserted this way is an ordinary note afterwards, spendable like any other by a later JoinSplit withdrawal (see the
sibling card joinsplit-64dbd013: a validated JoinSplit proof's public value pays the linked ERC20 straight out,
ACE.sol 1700), so a forged Dividend proof is a first step to draining the registry, not a direct one. Dividend
itself has no owner, no proxy; the ACE's owner (0x19b8...a4a2, live) can invalidate the proof, but ACE's own
setProof refuses to set a new validator for an already-set proof id (ACE.sol 2461, "existing proofs cannot be
modified") -- invalidating DIVIDEND_PROOF is final, not a swap, and would lock every registry's dividend path with
no replacement, which is why this stays MEDIUM rather than LOW. No call to it since block 15,000,000.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts; getValidatorAddress and owner() on the ACE.
- The ACE's full log history (Blockscout): 3 SetProof events ever, 4 CreateNoteRegistry events ever, no others.
- Token balances of all 4 note registries the ACE ever created, at the block: 0 WETH + 0 + 0 + 0 DAI.
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: checked for #666 by CPerezz:01a257f1; the ACE still routes DIVIDEND_PROOF here and no note registry
  holds value, closing the question; rated MEDIUM, status confirmed; impact funds-loss (a forged dividend note is
  later spendable by a real JoinSplit withdrawal) and justification/action revised per Main's review; confirmed
  MEDIUM over LOW: ACE's setProof cannot replace an already-set proof id (ACE.sol 2461), so invalidation is the
  owner's only lever.
- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
