---
id: proverset-39238182-rotate-signer-before-migrating
format: 2
title: Taiko prover keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A prover key whose account takes real code is refused; the live admin can enable a replacement key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39238182004a22ab471e17306ecc198ae06cd3f7'
  name: ProverSet
  code: verified
  code_url: https://etherscan.io/address/0xc2989407be3040767a5b357eb84c2bc28b3efeb7#code
  proxy_of: '0xc2989407be3040767a5b357eb84c2bc28b3efeb7'
  copies: 13
  family: 62ff5f6e007ddc803d1f729bef157a06
  upgradeable: 'yes'
  admin: '0x6779030bc30a2dda8a419f2b78495f34c469af42'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Enable a replacement prover with enableProver, and disable the old key, before that prover's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc2989407be3040767a5b357eb84c2bc28b3efeb7'
  file: contracts/team/proving/ProverSet.sol
  lines:
  - 129
  - 132
  has: ECDSA.tryRecover(_hash, _signature)
  says: the signature is recovered with ECDSA and accepted if the recovered address is an enabled prover
  for:
  - evidence-1
  - justification
  - what
- id: enable
  source: '0xc2989407be3040767a5b357eb84c2bc28b3efeb7'
  file: contracts/team/proving/ProverSet.sol
  lines:
  - 69
  - 74
  has: function enableProver(
  says: an authorized caller sets or clears a prover key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc2989407be3040767a5b357eb84c2bc28b3efeb7'
  file: contracts/team/proving/ProverSet.sol
  lines:
  - 82
  - 84
  has: LibAddress.sendEtherAndVerify(admin, _amount);
  says: ETH and TKO held by the contract go back to the admin
  for:
  - notes
- id: owner
  call: '0x39238182004a22ab471e17306ecc198ae06cd3f7'
  fn: admin()(address)
  is: '0x6779030BC30A2dDA8A419F2b78495F34C469af42'
  says: the admin is the account 0x6779…af42
  for:
  - action
  - justification
- id: admin-live
  nonce: '0x6779030bc30a2dda8a419f2b78495f34c469af42'
  min: 400
  says: the admin has sent hundreds of transactions
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39238182004a22ab471e17306ecc198ae06cd3f7'
  is: 135000000000
  says: the address holds 135000000000 wei of ETH
  for:
  - what
- id: tko
  call: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39238182004a22ab471e17306ecc198ae06cd3f7'
  is: 0
  says: it holds no TKO
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Taiko ProverSet (verified implementation 0xc2989407...; this row stands for 13 addresses, this card
    is this address only; holds dust ETH and no TKO; admin and owner one live plain account with 472 transactions):
    isValidSignature (ProverSet.sol lines 121-133) recovers with ECDSA.tryRecover and returns the ERC-1271 magic
    value if the recovered address has isProver set, never asking the recovered address; enableProver (lines 69-74)
    sets or clears it (admin or its recipient): INFORMATIONAL PQ-17 notice, candidate. First draft was a dust removal;
    the first refuter found the contract is a prover whose value (bonds) sits in TaikoL1, outside the drop rule,
    and the reader sent it to a full review. Second refuter unsure: the gas TaikoL1 passes to isValidSignature is
    not in the dossier and no replay is listed (breaks-by-itself not checked). Open on the card: which provers are
    enabled and whether TaikoL1 assigns this contract (ProverEnabled logs). My correction: whose ''operator'' had
    no check showing whose funds, so whose is null.'
related: []
---

## What happens

This prover contract accepts an ERC-1271 signature if ECDSA recovers a key that the admin enabled as a prover. A prover whose account moves to real code stops being accepted; an EIP-7702 delegation keeps working. It is idle now: it holds dust ETH and no TKO.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xc2989407be3040767a5b357eb84c2bc28b3efeb7#code) recovers the key with ECDSA and accepts it if it is an enabled prover.
- [enableProver](https://etherscan.io/address/0xc2989407be3040767a5b357eb84c2bc28b3efeb7#code) lets the admin enable or disable a prover key.

## Reviewer notes

### Mechanism

isValidSignature (ProverSet.sol lines 121-133) calls ECDSA.tryRecover and returns the ERC-1271 magic value if the recovered address has isProver set; it never asks the recovered address. enableProver (lines 69-74) sets or clears isProver and is callable by the admin (or by the admin's recipient()). The admin is also the owner and is a plain account that has sent 472 transactions. The contract is not paused. Under EIP-8151 a prover key whose account has real code recovers nothing and is refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for provers with code: isValidSignature has none (lines 121-133).
- Ruled out: a dormant contract that a live admin can restart is still a notice: the admin can enable provers, fund it and deposit a bond at any time.
- Ruled out: no usable-today fault looked at.

### Questions

- Which prover keys are enabled, and does TaikoL1 assign this contract as a prover today? Both need ProverEnabled logs and TaikoL1 state; the reader reads them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
