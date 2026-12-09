---
id: tokenvaulteth-0b641fef-rotate-signer-before-migrating
format: 2
title: 'TOKENVaultETH: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  name: TOKENVaultETH
  code: verified
  code_url: https://etherscan.io/address/0x0b641fefd2dddf467803b723246c703ab580e5af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  file: TOKENVaultETH.sol
  line: 296
  has: 'require(hash.recover(signature) == getValidator(), "Vault: Invalid transaction.");'
  says: swapFromBSC recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  file: TOKENVaultETH.sol
  line: 271
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b641fefd2dddf467803b723246c703ab580e5af'
  fn: getValidator()(address)
  is: '0x7b6242cc800fc540754633d54cab3dc98016e693'
  says: The signer it keeps in storage is 0x7b6242cc800fc540754633d54cab3dc98016e693 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7b6242cc800fc540754633d54cab3dc98016e693'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: swapFromBSC (line 296) accepts only an ECDSA match with the stored validator, no 1271 selector; setValidator (line 271) rotates it; validator 0x7b62\u2026e693 has no code, nonce 4"
  claims: "f06eb177bcfc51c79da0a3885a58e95f9976638399cdf0b4fcbff74523a79009"
related: []
---

## What happens

TOKENVaultETH accepts a call to swapFromBSC only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidator changes the signer.

## Evidence

- [swapFromBSC](https://etherscan.io/address/0x0b641fefd2dddf467803b723246c703ab580e5af#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator](https://etherscan.io/address/0x0b641fefd2dddf467803b723246c703ab580e5af#code) changes the signer.
- The signer at the block is [0x7b62…e693](https://etherscan.io/address/0x7b6242cc800fc540754633d54cab3dc98016e693), an account without code.

## Reviewer notes

### Mechanism

swapFromBSC (TOKENVaultETH.sol, line 292) recovers a signer on line 296 and tests it on line 296 against the signer it keeps in storage (getValidator() returns 0x7b6242cc800fc540754633d54cab3dc98016e693). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (TOKENVaultETH.sol, line 271) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
