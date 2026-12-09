---
id: ethertroopersmintpass-bdb91d4c-fixed-signer
format: 2
title: 'EtherTroopersMintPass: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it for good.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  name: EtherTroopersMintPass
  code: verified
  code_url: https://etherscan.io/address/0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9db8922f8044d4cfe9c361b53c149fd5d63d90f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  file: contracts/EthertroopersMintpass.sol
  line: 41
  has: 'recover(keccak256(abi.encode("\x19Ethereum Signed Message EtherTroopers Mint Pass:\n32", timestamp, tokenIds, '
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  file: contracts/EthertroopersMintpass.sol
  line: 23
  has: address private _signingAuthority = 0x8753fD9b83f0C713CdbD19D21a3b448035d6E5ce;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8753fd9b83f0c713cdbd19d21a3b448035d6e5ce'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  file: 'EthertroopersMintpass.sol'
  line: 34
  has: 'require(publicsaleActive, "Public sale is not active");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  fn: 'publicsaleActive()(bool)'
  is: false
  says: 'publicsaleActive at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  file: 'EthertroopersMintpass.sol'
  lines: [69, 70]
  has: 'function togglePublicsale() external onlyOwner { publicsaleActive = !publicsaleActive;'
  says: 'the owner can turn it on with togglePublicsale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467'
  fn: 'owner()(address)'
  is: '0x9db8922f8044d4cfe9c361b53c149fd5d63d90f9'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (publicsaleActive() read; EthertroopersMintpass.sol:34); the owner can reopen it with togglePublicsale (line 69); recovery against the signer, no 1271 selector."
  claims: "d5aa28516e85e05732281ce6b29b1ba6b2bb898e5a468373ef5712463996d7c4"
related: []
---

## What happens

EtherTroopersMintPass's mint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: publicsaleActive is off. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block publicsaleActive is off; the owner can turn it on with [togglePublicsale](https://etherscan.io/address/0xbdb91d4cc58ad6c3ff5e848b8d1f0ff0b35a9467#code).
- The address recovered in its latest signature check on record is [0x8753…e5ce](https://etherscan.io/address/0x8753fd9b83f0c713cdbd19d21a3b448035d6e5ce), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/EthertroopersMintpass.sol, line 32) recovers a signer on line 41 and tests it on line 41 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signingAuthority is written on line 23 of contracts/EthertroopersMintpass.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicsaleActive() is false at the block, so mint reverts (line 34). The owner, an account without code that has sent transactions, can turn it on with togglePublicsale (line 69); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
