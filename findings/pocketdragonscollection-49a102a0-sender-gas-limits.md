---
id: pocketdragonscollection-49a102a0-sender-gas-limits
format: 2
title: Presale mints sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A tight mint fails under EIP-8151 while one with more spare passes; each buyer's wallet sets its
  own limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  name: PocketDragonsCollection
  code: verified
  code_url: https://etherscan.io/address/0x49a102a0c04723739f601c158b5d13920ab59d4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6dc2b6581c93e995087dbbe5225985593b35b9cf'
value:
  usd: 31033
  whose: operator
  basis: held
activity:
  txs_90d: 368
impact: liveness
action: Tell presale buyers, and the wallets or mint page that set their gas limit, to re-estimate mintPresale gas
  once EIP-8151 is active.
evidence_level: executed
checks:
- id: mint-sig
  source: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  file: contracts/collection/PocketDragonsCollection.sol
  line: 462
  has: '!SignatureChecker.isValidSignatureNow(presaleSigner, presaleDigest(a), signature)'
  says: mintPresale reverts unless the presale signer's signature checks out
  for:
  - evidence-1
  - what
- id: buyer
  source: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  file: contracts/collection/PocketDragonsCollection.sol
  line: 459
  has: a.recipient != msg.sender
  says: the allowance must name the caller, so the buyer sends the mint and sets its gas limit
  for:
  - action
  - justification
  - what
- id: code-first
  source: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  file: SignatureChecker.sol
  lines:
  - 33
  - 35
  has: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature);
  says: a signer without code is checked with ECDSA after its code size is read
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  has: 82805260015afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - what
- id: signer
  call: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  fn: presaleSigner()(address)
  is: '0x023238933de9ac7d1ec7cfdcef1f44349b06c8a8'
  says: the presale signer is 0x0232...c8a8
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x023238933de9ac7d1ec7cfdcef1f44349b06c8a8'
  is: empty
  says: the presale signer has no code, so its signature goes through ecrecover
  for:
  - evidence-1
  - what
- id: open
  call: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  fn: admissionsPaused()(bool)
  is: false
  says: admissions, presale mints included, are not paused
  for:
  - what
- id: ends
  call: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  fn: presaleEndsAt()(uint64)
  is: 1795910400
  says: the presale ends at 1795910400, 2026-11-29 00:00 UTC
  for:
  - what
- id: tx-tight
  tx: '0x8476462206d26aff5b801788aba2b16e775e12ae8057c8be7e51222afe742d37'
  to: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  ok: true
  says: a real one-egg mint sent to this contract, limit 106,069, gasUsed 100,982, succeeded
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0x1b4397b79955496e48e695db66d31acad7025ba9'
  is: empty
  says: 'that mint''s sender has no code: its own wallet set the gas limit'
  for:
  - evidence-2
  - justification
- id: r-today
  replay: '0x8476462206d26aff5b801788aba2b16e775e12ae8057c8be7e51222afe742d37'
  run: today
  ok: true
  says: the replay reproduces the real receipt, 100,982 gas
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0x8476462206d26aff5b801788aba2b16e775e12ae8057c8be7e51222afe742d37'
  run: eip8151
  ok: false
  says: under EIP-8151 the same mint runs out of gas at its sender's limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0xcfc988cf6d3eda5d43243e720b35b6a57ab178e1e0e1802e32570d6387b956d1'
  to: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  ok: true
  says: a real three-egg mint, limit 200,091, gasUsed 193,898, succeeded
  for:
  - evidence-3
- id: r2-today
  replay: '0xcfc988cf6d3eda5d43243e720b35b6a57ab178e1e0e1802e32570d6387b956d1'
  run: today
  ok: true
  says: the replay reproduces the real receipt, 193,898 gas
  for:
  - evidence-3
- id: r2-8151
  replay: '0xcfc988cf6d3eda5d43243e720b35b6a57ab178e1e0e1802e32570d6387b956d1'
  run: eip8151
  ok: true
  says: under EIP-8151 that mint passes using 194,098 gas, 200 more
  for:
  - evidence-3
  - justification
- id: proceeds
  call: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  fn: presaleProceeds()(uint256)
  is: '17197000000000000000'
  says: 17.197 ETH of presale proceeds wait to be withdrawn
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  is: '17197000000000000000'
  says: the contract holds 17.197 ETH, all of it presale proceeds
  for:
  - whose
- id: treasury-src
  source: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  file: contracts/collection/PocketDragonsCollection.sol
  lines:
  - 531
  - 534
  has: '(bool ok,) = treasury.call{value: amount}("");'
  says: governance withdraws the proceeds only to the fixed treasury
  for:
  - whose
- id: reward
  call: '0x49a102a0c04723739f601c158b5d13920ab59d4d'
  fn: rewardSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the burn signer is unset, so the signed requestBurn path is off
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 200 gas to a recovery of a warm address, 3,100 of a cold one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-49a102a0, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PocketDragonsCollection presale mint: a buyer''s mint carries an allowance signed by the stored signer,
    checked with SignatureChecker (no fixed gas; the code-size read warms the signer, so +200). Replay 0x8476...2d37
    (one egg; ~2,287 unspent before the guard''s refund) runs out of gas in this contract under EIP-8151 alone;
    a three-egg mint passes. The buyer''s wallet sets the limit. Presale ends 2026-11-29 unless governance postpones
    it. 17.197 ETH presale proceeds paid only to the treasury (operator). LOW PQ-18, liveness, candidate (no more-gas
    run). Refuter agreed with no objection.'
related: []
---

## What happens

PocketDragonsCollection mints presale eggs to the buyer who sends the call, on the presale signer's ECDSA signature, recovered with no fixed gas amount. Under EIP-8151 a real one-egg mint that left 5,087 gas after refunds runs out of gas. The presale ends 2026-11-29 unless governance postpones it.

## Evidence

- [mintPresale](https://etherscan.io/address/0x49a102a0c04723739f601c158b5d13920ab59d4d#code) checks the presale signer's signature with SignatureChecker, which calls ecrecover for a signer without code.
- [A real one-egg mint](https://etherscan.io/tx/0x8476462206d26aff5b801788aba2b16e775e12ae8057c8be7e51222afe742d37) succeeds today and runs out of gas replayed under EIP-8151 at its sender's limit of 106,069.
- [A three-egg mint](https://etherscan.io/tx/0xcfc988cf6d3eda5d43243e720b35b6a57ab178e1e0e1802e32570d6387b956d1) that left 6,193 gas after refunds passes under EIP-8151, using 200 gas more.

## Reviewer notes

### Mechanism

mintPresale (PocketDragonsCollection.sol, lines 447-471) requires the allowance to name the caller (line 459) and SignatureChecker.isValidSignatureNow(presaleSigner, ...) (line 462). SignatureChecker reads the signer's code size first (line 33) and, for a signer without code, recovers with ECDSA.tryRecover, which calls ecrecover (ECDSA.sol line 190): a STATICCALL to address 1 given GAS, so the code fixes no gas amount. The presale signer 0x0232...c8a8 has no code. Because the code-size read warms the signer, EIP-8151 adds 200 gas per recovery here (EIP-8151's warm price), which the replay of 0xcfc988cf (193,898 today, 194,098 under EIP-8151) shows. Transaction 0x84764622 (block 26,430,837) is a direct one-egg mint from 0x1b4397b7...5ba9, an account without code, limit 106,069, gasUsed 100,982 after refunds (the reentrancy guard's reset refunds 2,800). The fork engine reproduces its receipt today and runs out of gas under EIP-8151 at its limit. No eip8151_more_gas run exists, so that more gas fixes it rests on the recovery being given all but 1/64 of the remaining gas. At the block admissions are open and presaleEndsAt is 1795910400 (2026-11-29 00:00 UTC); LaunchSchedule lets governance postpone it with 48 hours' notice. requestBurn, the other signed path, reverts while rewardSigner is zero. The 17.197 ETH held equals presaleProceeds, which governance can only send to the fixed treasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given GAS, and the three-egg mint 0xcfc988cf passes under EIP-8151 using 200 gas more.
- Ruled out: another signature check in 0x8476462206d26aff5b801788aba2b16e775e12ae8057c8be7e51222afe742d37: it is its sender's direct call of mintPresale, the sender has no code, so the safe mint makes no receiver callback, and the only signature checked is the presale signer's.
- Ruled out: every mint failing: of the 334 presale mints logged from block 26,427,752 to 26,438,925, 81 left under 6,000 gas after refunds and 7 left exactly 5,087; the median left 75,826.
- Ruled out: the runs with code at the presale signer (eip8151_signer_code, eip8151_signer_delegated of 0xcfc988cf) revert, but SignatureChecker asks a signer with code through ERC-1271 and the test code does not answer it; that is not a gas fault and is not folded here.
- Ruled out: the filed format-1 card says the mint passes with more gas: no more-gas run is in this dossier, so this card stays a candidate.

### Questions

- Replay 0x8476462206d26aff5b801788aba2b16e775e12ae8057c8be7e51222afe742d37 with run eip8151_more_gas: the dossier has only its today and eip8151 runs, so how much more gas this mint needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
