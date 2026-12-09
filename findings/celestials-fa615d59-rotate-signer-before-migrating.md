---
id: celestials-fa615d59-rotate-signer-before-migrating
format: 2
title: 'Celestials: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale is over. If the owner restarts it, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  name: Celestials
  code: verified
  code_url: https://etherscan.io/address/0xfa615d59ebe8736527e36b32364012e9db8dad06#code
  copies: 1
  upgradeable: 'no'
  admin: '0x446daae7bb860fe2e59378816de272b7757d466c'
value:
  usd: 487
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  file: contracts/Celestials.sol
  line: 73
  has: if(hash.toEthSignedMessageHash().recover(signature) != signer) revert NotWhitelisted();
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  file: contracts/Celestials.sol
  line: 141
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x446daae7bb860fe2e59378816de272b7757d466c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  file: 'contracts/Celestials.sol'
  line: 70
  has: 'if(saleStatus != SaleStatus.WHITELIST) revert SaleNotStarted();'
  says: whitelistMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  fn: 'saleStatus()(uint8)'
  is: 3
  says: At the block saleStatus() is 3, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  file: 'contracts/Celestials.sol'
  lines:
  - 125
  - 126
  has: 'function setWhitelistOn() external onlyOwner {'
  says: The owner can restart it with setWhitelistOn
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xfa615d59ebe8736527e36b32364012e9db8dad06'
  fn: 'owner()(address)'
  is: '0x446daae7bb860fe2e59378816de272b7757d466c'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if(saleStatus != SaleStatus.WHITELIST) revert SaleNotStarted();') that fails at the block ( fn: 'saleStatus()(uint8)'  is: 3 ); the owner, an account without code, can reopen it ('function setWhitelistOn() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "bec9293b713908f6b1e1eaf5554926467fe539627068d74943aa1fcf7c3424d9"
related: []
---

## What happens

Celestials checks the signer's ECDSA signature for whitelist mints, but the whitelist sale is over. The owner can restart it; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xfa615d59ebe8736527e36b32364012e9db8dad06#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWhitelistOn](https://etherscan.io/address/0xfa615d59ebe8736527e36b32364012e9db8dad06#code) change the signer and restart the whitelist sale, which is over; only the owner can call them.
- The address recovered in its latest signature check on record is [0x446d…466c](https://etherscan.io/address/0x446daae7bb860fe2e59378816de272b7757d466c), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Celestials.sol, line 69) recovers a signer on line 73 and tests it on line 73 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Celestials.sol, line 141) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 3, PUBLIC, so whitelistMint, the signed entry, reverts at line 70. The owner, an account without code that has sent transactions, can restart it with setWhitelistOn (line 125); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
