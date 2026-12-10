---
id: peniwalletv12-f43e1918-rotate-signer-before-migrating
format: 2
title: Signed swap plans stop if the quote signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the quote signer key takes real code; the Validator's owner can set another signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  name: "PeniwalletV12"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf43e1918cac38e0d39c502dd954b59df2701459d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a quote signer that stays without code with setQuoterSigner before the current one migrates.
evidence_level: source
checks:
- id: plan-gate
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 623
  has: "if (auth.requiresSignedPlan) _verifyPlanSignature(params);"
  says: an aggregator swap checks a plan signature when the Validator asks for one
  for: [what, evidence-1]
- id: signer-read
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 1735
  has: "address signer = IValidator(VALIDATOR).quoterSigner();"
  says: the trusted signer is the Validator's quoterSigner
  for: [what, evidence-1]
- id: compare
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 1749
  has: "if (_recover(digest, params.planSig) != signer) {"
  says: the recovered address must equal the quote signer
  for: [what, evidence-1]
- id: recover
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 1764
  has: "signer = ecrecover(digest, v, r, s);"
  says: the plan signature is recovered with ecrecover
  for: [what, evidence-1]
- id: validator-immutable
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 144
  has: "address public immutable VALIDATOR;"
  says: the Validator is fixed in the code
  for: [notes]
- id: validator
  call: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  fn: VALIDATOR()(address)
  is: "0x43190cb39bD30c100391392e58C28247BCAe38AE"
  says: the Validator is 0x43190cb3
  for: [what, evidence-2]
- id: quoter
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  fn: quoterSigner()(address)
  is: "0x4a9ff9Cf51704F0B8ED9A8f5056E3873d6E7Faa8"
  says: the quote signer at the block is 0x4a9ff9cf
  for: [what, evidence-3]
- id: quoter-code
  code: "0x4a9ff9cf51704f0b8ed9a8f5056e3873d6e7faa8"
  is: empty
  says: the quote signer has no code
  for: [what, evidence-3]
- id: setter
  selector: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  fn: setQuoterSigner(address)
  says: the Validator has setQuoterSigner
  for: [justification, action, evidence-2]
- id: owner
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  fn: owner()(address)
  is: "0x174e6A955e824888Dd4526e8E7d10d56b28321a2"
  says: the Validator's owner is 0x174e6a95
  for: [justification, action]
- id: set-owner
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  data: "0x452e4700000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x174e6a955e824888dd4526e8e7d10d56b28321a2"
  is: "0x"
  says: the owner's setQuoterSigner goes through at the block
  for: [justification, action, evidence-2]
- id: set-stranger
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  data: "0x452e4700000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: anyone else is refused
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- peniwalletstorage-d6fceb73-rotate-signer-before-migrating
---

## What happens

This swap core, used directly or as an EIP-7702 delegate, checks signed swap plans in aggregator calls against its Validator's quote signer, recovered with ecrecover. If that signer's account takes real code, plans it signs are refused until the Validator's owner sets another signer.

## Evidence

- [_verifyPlanSignature](https://etherscan.io/address/0xf43e1918cac38e0d39c502dd954b59df2701459d#code) recovers the plan signature with ecrecover and accepts only the Validator's quote signer.
- [The Validator](https://etherscan.io/address/0x43190cb39bd30c100391392e58c28247bcae38ae) has setQuoterSigner, which its owner can call.
- The quote signer at the block is [0x4a9f…faa8](https://etherscan.io/address/0x4a9ff9cf51704f0b8ed9a8f5056e3873d6e7faa8), an account without code.

## Reviewer notes

### Mechanism

swap (line 548) asks the Validator 0x43190cb3, an immutable, to authorize the call; in aggregator context, when the answer requires a signed plan (line 623), _verifyPlanSignature (lines 1734-1752) reads quoterSigner() from the Validator and compares it with the address _recover gets from ecrecover (line 1764). No ERC-1271 path exists. Under EIP-8151 a quote signer with real code is not recovered and signed-plan swaps revert; the Validator's owner calls setQuoterSigner to replace it.

### Checks

- Header facts at block 26,590,000; row 433 of the post-snapshot rows (#524), an EIP-7702 delegate target alone in its family.
- The Validator is unverified: setQuoterSigner (0x452e4700) is in its code, an eth_call from its owner 0x174e6a95 (no code, nonce 34) succeeds and one from another address reverts with Unauthorized (0x82b42900).
- The quote signer 0x4a9ff9cf has no code and nonce 0.
- Delegated swaps, transfers and sprays also need the relayer permit and user signatures checked by the storage contract 0xd6fceb73, which has its own card; this card covers only the quote signer.
- eth_getCode at block 26,590,000: 18,740 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf43e1918cac38e0d39c502dd954b59df2701459d: verified, name PeniwalletV12
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified core and calls to its unverified Validator (task #561).

### Questions

- For which caller keys the Validator requires a signed plan was not read; if none, the check is dormant until the owner turns it on.
