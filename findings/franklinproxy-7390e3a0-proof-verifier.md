---
id: franklinproxy-7390e3a0-proof-verifier
format: 2
title: Franklin prototype rollup accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: the one operator that alone may commit blocks is the contract's creator, who can selfdestruct it to itself.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  name: "FranklinProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7390e3a0a875d84de8fcbf4caaf32ca112d96466#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: none
value:
  usd: 147
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Stop accepting deposits; the operator should return the ETH it holds, and any redeploy needs a hash-based proof.
evidence_level: source
checks:
- id: verify
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 378
  has: "function verifyProof(Circuit circuitType, uint256[8] memory proof, bytes32 oldRoot, bytes32 newRoot, bytes32 finalHash)"
  says: blocks are accepted on a Groth16 proof per circuit
  for: [what, evidence-1]
- id: pairing
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 232
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the check calls the BN254 pairing precompile
  for: [what]
- id: exit
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 450
  has: "function exit() public payable {"
  says: exits go to the exitor module
  for: [what, evidence-1]
- id: exitor
  call: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  fn: "exitor()(address)"
  is: "0xf77909567eac8e5b62dad93a0bb3d5d573d9b925"
  says: the exitor module
  for: [notes]
- id: running
  call: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  fn: "stopped()(bool)"
  is: false
  says: the contract is not stopped, so it still takes deposits and blocks
  for: [what, notes]
- id: creator
  call: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  fn: "testCreator()(address)"
  is: '0xd63ea05d511e7d9d1f9d376c5ca32704b4e959ad'
  says: the address the contract records as its creator
  for: [justification, notes]
- id: kill
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 15
  has: "selfdestruct(testCreator);"
  says: the creator can destroy the contract and take its whole ETH balance without any proof
  for: [what, justification, evidence-2, action]
- id: creator-operator
  call: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  fn: "operators(address)(bool)"
  args: ['0xd63ea05d511e7d9d1f9d376c5ca32704b4e959ad']
  is: true
  says: the creator is the one address the contract counts as an operator
  for: [what, justification]
- id: creator-code
  code: '0xd63ea05d511e7d9d1f9d376c5ca32704b4e959ad'
  is: empty
  says: the creator and operator is an account, not a contract
  for: [notes]
- id: creator-nonce
  nonce: '0xd63ea05d511e7d9d1f9d376c5ca32704b4e959ad'
  is: 307
  says: that account has sent transactions, so it holds a live key
  for: [notes]
- id: operators-once
  source: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  file: FranklinProxy.sol
  line: 407
  has: "operators[msg.sender] = true;"
  says: the operator set is written once in the constructor, and no function in the proxy or its modules adds another
  for: [what, notes]
- id: commit-gated
  source: '0x61513dfb96676db360d91b278bddcc6613f1d333'
  file: Transactor.sol
  lines: [746, 747]
  has: "operator_only"
  says: a transfer block is committed and proved only by an operator
  for: [what, notes]
- id: exit-verify-gated
  source: '0xf77909567eac8e5b62dad93a0bb3d5d573d9b925'
  file: Exitor.sol
  lines: [883, 884]
  has: "operator_only"
  says: an exit block is proved only by an operator
  for: [what, notes]
- id: exit-registered
  source: '0xf77909567eac8e5b62dad93a0bb3d5d573d9b925'
  file: Exitor.sol
  line: 760
  has: "only accounts that are registered and not pending exit can exit"
  says: a user may start an exit only from an account a verified block registered, so completing it needs the operator
  for: [what, notes]
- id: slot-1967-impl
  storage: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [notes, upgradeable]
- id: slot-1967-admin
  storage: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: slot-beacon
  storage: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the beacon slot is empty
  for: [notes]
- id: slot-1822
  storage: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1822 slot is empty
  for: [notes]
- id: slot-zos-impl
  storage: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: slot-zos-admin
  storage: "0x7390e3a0a875d84de8fcbf4caaf32ca112d96466"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the ZeppelinOS admin slot is empty
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: killThisTestContract selfdestructs to testCreator, the only operator that may commit or prove a block, so a forged proof gains nothing."
  claims: "eba7826c031a85f4f8b3d9d75722ef39e336998d363f1a32f971710337dd9ff6"
related: []
---

## What happens

This early Matter Labs rollup accepts deposit, transfer and exit blocks on Groth16 proofs over BN254. Its one
operator, the address that deployed it, must commit and prove every block, and that same address can destroy the
contract and take its 0.1022 ETH, so a forged proof adds nothing.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7390e3a0a875d84de8fcbf4caaf32ca112d96466#code), verifyProof checks each block with a Groth16 verifier over BN254, and exit delegates to the exitor module.
- The [same source](https://etherscan.io/address/0x7390e3a0a875d84de8fcbf4caaf32ca112d96466#code) gives its creator `killThisTestContract`, which selfdestructs the contract to that creator, and the creator is the only entry in `operators`.

## Reviewer notes

### Mechanism

FranklinProxy delegates deposit, transfer and exit to modules fixed in its constructor (depositor 0x9A93Bb71, transactor 0x61513dfb, exitor 0xf7790956) and verifies each block with Verify (Groth16, pairing precompile 0x08) against verification keys in code. `operators` is written once in the constructor (line 407) with the deployer and no function in the proxy or in any module adds another, so exactly one address may commit or prove a block: the transactor's commitTransferBlock and verifyTransferBlock (Transactor.sol 740-767) and the exitor's commitExitBlock and verifyExitBlock (Exitor.sol 840-884) are operator_only. That address is `testCreator` (FranklinStorage 9-11), and killThisTestContract (13-15) selfdestructs the contract to it. So the ETH it holds is already at that key's disposal without any proof, and nobody else can submit a block: a quantum forger gains nothing through the verifier. Answer to the open questions: only the one deploying operator may commit and prove blocks, and users can leave only through it — exit() (line 450) requires an account a verified block registered (Exitor.sol 760) and is completed by the operator's commit and proof of the exit block.

### Checks

- Block 26,588,000, re-read on the node: testCreator 0xD63Ea05D511e7d9d1F9d376c5Ca32704B4E959Ad is the only operator, an account with no code and nonce 307; the six proxy slots are empty, so the address is not a proxy; stopped() is false; last committed block 12 and last verified 8, so its state is live.
- value at the block: 0.1022 ETH = $147, users' deposits.

### History

- 2026-12-08: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-10: answered the open questions for #918: the deployer is the only operator and may commit or prove every block, and users exit through it. Rated LOW on the same ground as its sibling copies (franklinproxy-36f3a888, -4a89f998): the operator can already selfdestruct the contract to itself, so a forged proof takes nothing extra.
