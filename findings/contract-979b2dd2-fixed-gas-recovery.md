---
id: contract-979b2dd2-fixed-gas-recovery
format: 2
title: Game's oracle proof check fails for everyone once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every proof-carrying oracle callback reverts under EIP-8151, and no upgrade or setting can change
  the gas.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  code: bytecode
  code_url: https://etherscan.io/address/0x979b2dd26bcf1b391ff5afa7b0c818209889a832#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd3c4ed0b731ade717fd0fdfac725f47b14bdc9ad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep this game paused and retire it; its proof check gives recovery a fixed gas amount that cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  has: 60808360006001610bb8f1
  says: the code calls address 0x01 with a constant 3,000 gas (PUSH2 0x0bb8 CALL), 128 bytes in and 32 out
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proof-revert
  bytecode: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  has: 60ff1615610d5557600080fd
  says: the callback reverts unless the proof check returns zero
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Oraclize callback that carries a proof
  for:
  - what
- id: cb-guard
  bytecode: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  has: 5b600160a060020a031633600160a060020a0316141515610d3d57600080fd
  says: the callback requires the caller to be the address the oracle connector returns
  for:
  - what
- id: paused
  call: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  fn: owner()(address)
  is: '0xd3c4ed0b731ade717fd0fdfac725f47b14bdc9ad'
  says: the owner, who can pause and unpause, is this address
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xd3c4ed0b731ade717fd0fdfac725f47b14bdc9ad'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: pause-tx
  tx: '0x59fd94f0f4c81326f8c00e73840d2a8a81cebe7bbd5664adceda5dc2f8bd3b12'
  to: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  ok: true
  says: the owner's pause() transaction succeeded
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: no-proxy
  storage: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: connector
  storage: '0x979b2dd26bcf1b391ff5afa7b0c818209889a832'
  slot: '0x1'
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract uses the Oraclize connector 0x3dbd...dcf6
  for:
  - notes
- id: cb-zero-a
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the connector does not name the first known sender as a callback address
  for:
  - notes
- id: cb-zero-b
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the connector does not name the second known sender as a callback address
  for:
  - notes
- id: oracle-a-2021
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known oracle sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: oracle-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and has sent none since
  for:
  - what
- id: oracle-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known oracle sender was at 63,418 at block 13,000,000
  for:
  - what
- id: oracle-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: it was at 63,426 at block 14,000,000
  for:
  - what
- id: oracle-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent none since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-979b2dd2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize game: its callback passes the random proof to a check that calls ecrecover
    with a fixed 3,000 gas, below EIP-8151''s recovery cost, so every proof fails and the callback reverts, including
    one with no proof. No proxy or upgrade path: PQ-14 with no update path is CRITICAL (was HIGH). It has been paused
    since 2018 and holds no ETH, and its owner (no code) can unpause it. The refuter agreed. A candidate on bytecode
    evidence; its check is left to another model family.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas and proof-revert show the oracle proof check gives recovery a constant 3,000 gas; no-proxy and no-upgrade show it cannot change; paused and pause-tx back the state"
  claims: "b8f7c3c1600a188e8e9768449fce56c104d5852370ed88f4b2ced4c168597f00"
related: []
---

## What happens

This game takes its random numbers from Oraclize callbacks that must carry a signed proof. Its proof check gives recovery a fixed 3,000 gas, so under EIP-8151 every proof fails and the callback reverts. It is paused, holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [contract code](https://etherscan.io/address/0x979b2dd26bcf1b391ff5afa7b0c818209889a832#code) calls the recovery precompile with a constant 3,000 gas inside the oracle proof check.
- The owner [paused the game](https://etherscan.io/tx/0x59fd94f0f4c81326f8c00e73840d2a8a81cebe7bbd5664adceda5dc2f8bd3b12) and it is still paused.

## Reviewer notes

### Mechanism

Unverified code (name() returns 以太红包). __callback(bytes32,string,bytes) (0x38bbfa50, entry 0x033b) requires msg.sender == the Oraclize connector's cbAddress() (bytes 0x0d1e-0x0d3c), then runs the Oraclize randomDS proof check and reverts unless it returns 0 (0x0d48-0x0d54). The check's verifySig (0x2c1e) calls safer_ecrecover (0x353e) with v=27 and then v=28; safer_ecrecover is CALL(gas 0x0bb8, address 0x01, in 0x80 bytes, out 0x20 bytes at the same pointer) at 0x356a and reads the output slot whatever the call returned. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the slot still holds the hash, neither v matches the session key, the check returns 2 and the callback reverts. The 2-argument __callback (0x27dc297e) passes an empty proof to the same path. The only PUSH2 0x0bb8 in the code is this one. No proxy slot, no DELEGATECALL, no upgrade selector; owner functions are pause, unpause, transferOwnership and setPresident, none of which touches the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: the recovered address is compared only with the keccak of the session public key carried in the proof (0x2d8c-0x2d97 and the v=28 branch).
- Ruled out: failure handled softly: the proof result is required to be 0, else REVERT at 0x0d51-0x0d54, so the draw cannot settle.
- Ruled out: path closed for good: the owner 0xd3c4...c9ad is an EOA with nonce 38 and can call unpause(); the connector's owner can register callback senders again. At the block the connector's cbAddress() returns zero for both known senders, so no callback can arrive today.
- Ruled out: local execution of the runtime code on a private devnet with mock oracle contracts: a proof with a valid session-key signature reaches the 3,000-gas CALL to 0x01 at 0x356a and matches; this is not a re-runnable check and is not cited on the card.
- Ruled out: the reader's lead that no call reached this address since block 15,000,000 is consistent with the owner's nonce (38 at block 15,000,000 and at the block) but logs were not scanned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
