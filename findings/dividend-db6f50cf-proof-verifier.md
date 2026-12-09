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
- id: registries-count
  logs: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  topic: "0x34fbbb932061028a5177da0c6ca6a7359202a390c458f2c2c042ca3e4357d53e"
  from: 9390000
  to: 9710000
  count: 9
  says: the ACE created exactly 9 note registries ever (6 WETH, 3 DAI)
  for: [what, justification]
- id: setproof-count
  logs: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  topic: "0x056d19b176848b2ba83ba7d1d83c9022e6c1bd37d5c648a143ccec369e53f3c9"
  from: 9390000
  to: 9710000
  count: 3
  says: only 3 SetProof calls were ever made, for JoinSplit, BilateralSwap and Dividend
  for: [what, notes]
- id: ace-dai-balance
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb9bb032206da5b033a47e62d905f26269dabe839"]
  is: "1620000000000000000"
  says: the ACE itself holds 1.62 DAI, not any registryAddress from the event
  for: [what, justification]
- id: ace-weth-balance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb9bb032206da5b033a47e62d905f26269dabe839"]
  is: "0"
  says: the ACE holds no WETH across all 6 WETH registries
  for: [justification]
- id: dai-registry-value
  call: "0xb9bb032206da5b033a47e62d905f26269dabe839"
  fn: "getRegistry(address)(address,uint256,bytes32,bytes32,uint256,uint256,bool,bool)"
  args: ["0xc5c0b2e7a265c96d29ae1e4e70cd542dedc87aee"]
  is: ["0x6b175474e89094c44da98b954eedeac495271d0f", "10000000000000000", "0x26d21f105b054b61e8d9680855c3af0633bd7c140b87de95f0ac218046fc71db", "0x26d21f105b054b61e8d9680855c3af0633bd7c140b87de95f0ac218046fc71db", "162", "0", true, false]
  says: one of the 3 DAI registries has totalSupply 162 (1.62 DAI, scaled); the other 8 registries are 0
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: Dividend checks proofs with the BN254 pairing (Dividend.sol 600); ACE still maps 66561 to it and has not disabled it (disabledValidators false); owner can invalidateProof (ACE.sol 2367)"
  claims: "549cc48f2e75778ab07b5d6a3507a2611aca0398474f2bc038154184828e6728"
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
(66561) to this address (getValidatorAddress); only 3 SetProof calls were ever made (JoinSplit 65793, BilateralSwap
65794, Dividend 66561) -- MINT_PROOF/BURN_PROOF were never set. A Dividend proof's publicOwner and public value are
hardcoded to 0 (Dividend.sol 101/104), so a forged one never triggers ACE's transferPublicTokens directly; what it
does do is let the output note -- which is supposed to be a fixed percentage of the input note -- enter the
registry's note set without actually being that percentage. A note inserted this way is ordinary afterwards,
spendable like any other by a later JoinSplit withdrawal (sibling card joinsplit-64dbd013: a validated JoinSplit
proof's public value pays the ACE's own linked-token balance straight out, ACE.sol 1700), so a forged Dividend
proof is a first step to draining the registry, not a direct one. The ACE created 9 note registries ever (6 WETH,
3 DAI); it holds 0 WETH but 1.62 DAI, all of it one registry's (owner 0xc5c0...87aee) totalSupply (getRegistry, 162
scaled by 1e16) -- the other 8 are 0. Dividend itself has no owner, no proxy; the ACE's owner (0x19b8...a4a2, live)
can invalidate the proof, but setProof refuses to replace an already-set proof id (ACE.sol 2461) -- invalidation is
final, locking every registry's dividend path, which keeps this MEDIUM over LOW. No call to it since block
15,000,000.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts; getValidatorAddress and owner() on the ACE.
- SetProof and CreateNoteRegistry logs, via node eth_getLogs (chunked) over the ACE's active window
  (9,390,000-9,710,000): 3 and 9 respectively, no others.
- The ACE's DAI/WETH balances and getRegistry's totalSupply for each of the 9 registry owners, at the block.
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: checked for #666 by CPerezz:01a257f1; the ACE still routes DIVIDEND_PROOF here and no note registry
  holds value, closing the question; rated MEDIUM, status confirmed; impact funds-loss (a forged dividend note is
  later spendable by a real JoinSplit withdrawal) and justification/action revised per Main's review; confirmed
  MEDIUM over LOW: ACE's setProof cannot replace an already-set proof id (ACE.sol 2461), so invalidation is the
  owner's only lever.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1 after a model-check rejection on the sibling joinsplit card:
  the ACE created 9 note registries, not 4, and `transferPublicTokens` pays from the ACE's own balance, not the
  behaviour contract named in each CreateNoteRegistry event. The ACE holds 1.62 DAI (one registry's totalSupply)
  and 0 WETH, re-read via the node and getRegistry. MEDIUM unchanged (value exists now, strengthening the finding).
- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
