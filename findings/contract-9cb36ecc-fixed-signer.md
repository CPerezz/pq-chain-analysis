---
id: contract-9cb36ecc-fixed-signer
format: 2
title: Sworn trait checks stop if the attester's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the attester's account takes real code; no function replaces that key, so checks then
  fail.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  code: bytecode
  code_url: https://etherscan.io/address/0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the attester's account free of real code, or deploy a registry with a new attester first.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  has: 6009546001600160a01b0383811691161415
  says: the recovered address is compared with the address in storage slot 9
  for:
  - action
  - evidence-1
  - justification
  - what
- id: attester
  storage: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  slot: '0x9'
  is: '0x0000000000000000000000005598aa9146215bc13eb26f2c692ad1461fd32982'
  says: slot 9 holds the attester 0x5598aa91...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: attester-call
  call: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: attester()(address)
  is: '0x5598Aa9146215Bc13eb26f2c692Ad1461Fd32982'
  says: attester() returns the same key
  for:
  - notes
- id: nosetter
  bytecode: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  has: '600955'
  absent: true
  says: the runtime code never writes slot 9 directly
  for:
  - action
  - justification
  - what
- id: onlyintake
  call: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: intake()(address)
  is: '0xa43e6F75ee006411F79Ac1C84120606C2330DE82'
  says: the oracle intake that delivers attestations
  for:
  - what
- id: intake
  code: '0xa43e6f75ee006411f79ac1c84120606c2330de82'
  is: contract
  says: the intake is a deployed contract
  for:
  - what
- id: attester-eoa
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the attester has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: attester-nonce
  nonce: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: 0
  says: the attester has never sent a transaction
  for:
  - evidence-2
- id: supply
  call: '0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828'
  fn: totalSupply()(uint256)
  is: '0'
  says: no card has been minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17, INFORMATIONAL): no function writes the attester slot; the refuter
    was unsure whether the intake''s 200,000 callback gas still fits under EIP-8151, kept as a question (owner can
    raise it)'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-attester claim settled: cmp+attester pin slot 9 to 0x5598aa91, nosetter finds no writer, attester-eoa shows no code; stored-key comparison fits PQ-17"
  claims: "31eec5482a66ad5f675a70005421db9cb431e25553873174a0454e0867c129e7"
related: []
---

## What happens

Sworn records trait checks for accounts when its oracle intake returns an attestation that recovers to one stored attester key. No function replaces that key. If the attester's account takes real code, every attestation is refused; an EIP-7702 delegation keeps working. No card has been minted yet.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x9cb36ecca47d753e4e62ed87c12a2b7b20dfa828#code) recovers the attestation signer and compares it with the attester stored at deployment.
- The [attester](https://etherscan.io/address/0x5598aa9146215bc13eb26f2c692ad1461fd32982) is an account without code that has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The callback with selector 0x016fe8dc requires msg.sender == intake (slot 8, 0xa43e6f75...). The attestation path (around 0x2305-0x2398) takes a 65-byte signature, recovers it with the standard tryRecover routine (staticcall with all gas to precompile 1 at 0x38b5), and returns status 2 (the request is recorded as missed) when recovery errs, returns zero, or differs from sload(9), the attester 0x5598aa91.... On a match it stores the verified trait and emits Verified. Slot 9 is written only by the constructor: the runtime has no PUSH1 0x09 SSTORE, no selector that takes an address besides the ERC-721 ones, and no DELEGATECALL; owner() and admin() do not answer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the old row named this signer-upgrade-only, but the code has no DELEGATECALL and no upgrade selector; upgrade(uint16[],uint256) buys trait checks, it does not replace code. The key is fixed, so the root issue is fixed-signer.
- Ruled out: an ERC-1271 path for an attester with code: the comparison is a plain equality with the stored address after ecrecover (bytecode at 0x2373).
- Ruled out: a fixed gas amount on the recovery: the staticcall to precompile 1 forwards GAS.
- Ruled out: an unused implementation: this is a stand-alone contract, not a proxy target; it is configured (name Sworn, attester and intake set) but has minted nothing.

### Questions

- Who holds the attester key 0x5598aa91... (the team or an oracle service)? Not readable on chain; the action is addressed to the contract's team.
- What happens to a requester's fee when an attestation is refused (status 2)? Not read; no card states it.
- Does a successful attestation callback still fit the intake's stored 200,000 callbackGas once a recovery costs 6,100 gas instead of 3,000? No callback has run, so it was not measured; the intake's owner can raise it with setCallbackGas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
