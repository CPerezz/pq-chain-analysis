---
id: mercedesonchainbuy-66001637-rotate-signer-before-migrating
format: 2
title: 'MercedesOnchainBuy: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  name: MercedesOnchainBuy
  code: verified
  code_url: https://etherscan.io/address/0x66001637ca8580cc20667c4b86bd74eb5b78a0b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b77d6a2dda1343d5e44670a17373f50f1d4589e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use approveAdmin so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/mojito/onchain/MercedesOnchainBuy.sol
  line: 191
  has: address signer = getListingSigner(list);
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/mojito/onchain/MercedesOnchainBuy.sol
  line: 193
  has: require(isAdmin(signer), "Signature invalid or signer is not an admin");
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  line: 67
  has: function approveAdmin
  says: approveAdmin changes who may sign
  for:
  - action
  - evidence-2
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy recovers via ECDSA and requires isAdmin(signer) (lines 191-193), no 1271 selector; approveAdmin (onlyOwner) lets the live owner contract change the signer set"
  claims: "5c6a650b08dbfcb353ce47a4ee87c183f4693edcb874a4532e1f9f52450c0455"
related: []
---

## What happens

MercedesOnchainBuy accepts a call to buy only with an ECDSA signature of an address in the signer set it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. approveAdmin changes who may sign.

## Evidence

- [buy](https://etherscan.io/address/0x66001637ca8580cc20667c4b86bd74eb5b78a0b0#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [approveAdmin](https://etherscan.io/address/0x66001637ca8580cc20667c4b86bd74eb5b78a0b0#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

buy (contracts/mojito/onchain/MercedesOnchainBuy.sol, line 167) recovers a signer on line 191 and tests it on line 193 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. approveAdmin (contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
