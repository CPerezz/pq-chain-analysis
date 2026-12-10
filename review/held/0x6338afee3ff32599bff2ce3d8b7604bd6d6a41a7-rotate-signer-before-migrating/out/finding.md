---
id: contract-6338afee-rotate-signer-before-migrating
format: 2
title: Owner-signed actions fail once the signing owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed actions stop when the signing owner moves to real code; an owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  code: bytecode
  code_url: https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14537
impact: liveness
action: Add a new owner key with addOwner and remove the old one before moving a signing owner's account to real
  code.
evidence_level: executed
checks:
- id: dispatch
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 63e994e355146100f957
  says: selector 0xe994e355 is dispatched to the signed-action handler
  for:
  - what
- id: ecrecover
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 82805260015afa1561064657
  says: the code calls the ECDSA recovery precompile (address 1) with all remaining gas
  for:
  - what
- id: recover-owner
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 5b61360392916135fa916155ce565b90939193615626565b60018060a01b0382165f525f602052600160ff60405f2054161515036101e957
  says: the signature is recovered, a failed recovery reverts, and the recovered address must be set in the owner
    mapping (slot 0), else NOT_OWNER
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 6001600160a01b0382165f9081526001602052604090205481111561365d576001600160a01b0382165f9081526001602052604090205590565b60405162461bcd60e51b81526020600482015260146024820152734e4f4e43455f4e4f545f494e4352454153494e47
  says: the signer's nonce (slot-1 mapping) must rise, else NONCE_NOT_INCREASING
  for:
  - what
- id: add-owner
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 5b335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916600117905500
  says: addOwner requires the caller to be an owner and sets the argument in the owner mapping
  for:
  - action
  - justification
- id: remove-owner
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916905500
  says: removeOwner requires the caller to be an owner and clears the argument in the owner mapping
  for:
  - action
  - justification
- id: add-owner-sel
  selector: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  fn: addOwner(address)
  says: the code has addOwner(address), selector 0x7065cb48
  for:
  - notes
- id: signer-owner
  call: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  fn: checkOwner(address)(bool)
  args:
  - '0x33e5fbea8382a277a17e0320724c382ccf9c3f53'
  is: 'true'
  says: the recovered signing key is an owner at the block
  for:
  - action
  - evidence-1
  - what
- id: sender-owner
  call: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  fn: checkOwner(address)(bool)
  args:
  - '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: 'true'
  says: the sender of the cited transaction is an owner, which can call addOwner and removeOwner
  for:
  - notes
- id: signer-empty
  code: '0x33e5fbea8382a277a17e0320724c382ccf9c3f53'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: no-1271
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - evidence-2
- id: replay-today
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: today
  ok: true
  says: the real transaction succeeds as today
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: eip8151
  ok: true
  says: it succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: replay-code
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 when the signer has real code
  for:
  - evidence-1
  - justification
  - what
- id: replay-delegated
  replay: '0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract runs an action signed by one of its owner keys, recovered with ECDSA and checked against its owner list with a rising nonce. Its signing owner key has signed such actions in recent transactions; if that account moves to real code, they revert. An EIP-7702 delegation keeps working.

## Evidence

- In [this transaction](https://etherscan.io/tx/0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af) an owner-signed step recovers 0x33e5…9f53; with real code at that address the transaction reverts.
- The [contract's code](https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code) is unverified; it accepts the recovered signer only if it is in the owner list, and has no ERC-1271 check.

## Reviewer notes

### Mechanism

Selector 0xe994e355 (dispatch to 0x09f2) hashes the payload with chainid and address(this) and jumps to 0x35ec, which calls OpenZeppelin-style tryRecover (0x55ce; precompile call at 0x56e8, gas forwarded) and throwError (0x5626, reverts on a zero or malformed result). At 0x3603 it requires owners[signer] (mapping at slot 0) to be set, else reverts NOT_OWNER, then requires the nonce in the slot-1 mapping to rise (NONCE_NOT_INCREASING) and stores it. 0x35ec has one caller. In the cited transaction the owner 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad calls the owner-gated batch 0xbc73ddf0, whose steps include a self-call to 0xe994e355 signed by 0x33e5fbea8382a277a17e0320724c382ccf9c3f53. addOwner (0x7065cb48, at 0x0474) and removeOwner (0x173825d9, at 0x0194) set and clear owners[arg] and are gated on CALLER being an owner. Both addresses are owners at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: a break under EIP-8151 alone: the replay of 0x5332…97af succeeds under the change with nobody migrating, and with an EIP-7702 delegation at the signer.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x56e7).
- Ruled out: a second signed path: the recovery routine at 0x35ec has a single caller, reached from 0xe994e355.
- Ruled out: a stuck contract: owners still act by direct call, which is gated on CALLER and not on a signature; only the signed step depends on the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
