---
id: franklinproxy-d3e44a63-proof-verifier
format: 2
title: Franklin prototype rollup accepts BN254 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: One key and a forged proof drain the ETH held; the verifier is fixed in code, so a redeploy fixes it.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  name: "FranklinProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3e44a63f0367daf14f3631b868325d302bd7b27#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: none
value:
  usd: 131
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Stop accepting deposits; a redeploy needs a hash-based verifier, and the operator should verify the committed batches so users can exit.
evidence_level: source
checks:
- id: verify
  source: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  file: FranklinProxy.sol
  line: 364
  has: "function verifyProof(Circuit circuitType, uint256[8] memory proof, bytes32 oldRoot, bytes32 newRoot, bytes32 finalHash)"
  says: blocks are accepted on a Groth16 proof per circuit
  for: [what, evidence-1]
- id: pairing
  source: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  file: FranklinProxy.sol
  line: 218
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the check calls the BN254 pairing precompile
  for: [what]
- id: exit
  source: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  file: FranklinProxy.sol
  line: 436
  has: "function exit() public payable {"
  says: exits go to the exitor module
  for: [what, evidence-1]
- id: exitor
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "exitor()(address)"
  is: "0xa756079526e2fb008290b93d65e297ade6fe5e03"
  says: the exitor module
  for: [notes]
- id: running
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "stopped()(bool)"
  is: false
  says: the contract is not stopped, so it still takes deposits and blocks
  for: [what, notes]
- id: no-creator-getter
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "testCreator()(address)"
  reverts: true
  says: this build has no creator getter, unlike the copies that also carry a selfdestruct
  for: [notes]
- id: no-kill
  selector: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "killThisTestContract()"
  absent: true
  says: the contract has no selfdestruct function, so its operator has no unconditional way to take the ETH
  for: [what, justification, evidence-2, action, notes]
- id: operators-once
  source: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  file: FranklinProxy.sol
  line: 393
  has: "operators[msg.sender] = true;"
  says: the operator set is written once in the constructor, and no function in the proxy or its modules adds another
  for: [what, notes]
- id: operator-registered
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "operators(address)(bool)"
  args: ['0xd1e101f680534086ffb507f402627b029dccc355']
  is: true
  says: the address that deployed the contract is the one it counts as an operator
  for: [what, justification, notes]
- id: operator-eoa
  code: '0xd1e101f680534086ffb507f402627b029dccc355'
  is: empty
  says: the operator is a plain account, not a contract
  for: [notes]
- id: operator-nonce
  nonce: '0xd1e101f680534086ffb507f402627b029dccc355'
  is: 168
  says: that account has sent transactions, so it holds a live key a quantum attacker could recover
  for: [notes]
- id: commit-gated
  source: "0x4db8e56adc756a892b39ff718d37a6093e7eaf50"
  file: Transactor.sol
  lines: [732, 733]
  has: "operator_only"
  says: a transfer block is committed and proved only by an operator
  for: [what, notes]
- id: exit-verify-gated
  source: "0xa756079526e2fb008290b93d65e297ade6fe5e03"
  file: Exitor.sol
  lines: [833, 834]
  has: "operator_only"
  says: an exit block is proved only by an operator
  for: [what, notes]
- id: exit-registered
  source: "0xa756079526e2fb008290b93d65e297ade6fe5e03"
  file: Exitor.sol
  line: 746
  has: "only accounts that are registered and not pending exit can exit"
  says: a user may start an exit only from an account a verified block registered
  for: [what, notes]
- id: no-verified-deposit
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "lastVerifiedDepositBatch()(uint256)"
  is: 0
  says: no deposit batch was ever verified, so no account was registered and none can start an exit
  for: [what, justification, action, notes]
- id: committed-deposits
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "lastCommittedDepositBatch()(uint256)"
  is: 10
  says: ten deposit batches were committed, so the cancel path closed behind the depositors
  for: [what, notes]
- id: deposit-count
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "totalDepositRequests()(uint256)"
  is: 10
  says: ten deposits were requested, matching the committed batches
  for: [notes]
- id: no-verified-block
  call: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  fn: "lastVerifiedBlockNumber()(uint32)"
  is: 0
  says: no block of any circuit was ever proved here
  for: [what, notes]
- id: slot-1967-impl
  storage: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [notes, upgradeable]
- id: slot-1967-admin
  storage: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: slot-beacon
  storage: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the beacon slot is empty
  for: [notes]
- id: slot-1822
  storage: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1822 slot is empty
  for: [notes]
- id: slot-zos-impl
  storage: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: slot-zos-admin
  storage: "0xd3e44a63f0367daf14f3631b868325d302bd7b27"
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
  note: "tools/verify_card.py, another model, from --prepare: one operator gates every commit and proof, this build has no selfdestruct, and after ten committed deposit batches none was verified, so a forged proof from that key is the only route to the 0.091 ETH."
  claims: "bb93844dfdd22a6e23a64cdd7df639a812865cf3938d0cebcb2029c7a4e33d4d"
related: []
---

## What happens

This early Matter Labs rollup accepts deposit, transfer and exit blocks on Groth16 proofs over BN254. Only its one
operator may commit and prove a block, and no batch was ever verified, so no user can exit. A forged proof from that
key drains the 0.091 ETH it holds.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd3e44a63f0367daf14f3631b868325d302bd7b27#code), verifyProof checks each block with a Groth16 verifier over BN254, and exit delegates to the exitor module.
- [Transactor.sol](https://etherscan.io/address/0x4db8e56adc756a892b39ff718d37a6093e7eaf50#code) gates every commit and proof on `operators`, which the proxy writes once, and this build has no `selfdestruct` to fall back on.

## Reviewer notes

### Mechanism

FranklinProxy delegates deposit, transfer and exit to modules fixed in its constructor (depositor 0x897e2F9E, transactor 0x4db8E56a, exitor 0xa7560795) and verifies each block with Verify (Groth16, pairing precompile 0x08) against verification keys in code. `operators` is written once in the constructor (line 393) with the deployer 0xD1E101F6 and no function in the proxy or in any module adds another, so exactly one address may commit or prove a block: the transactor's commitTransferBlock and verifyTransferBlock (Transactor.sol 726-753) and the exitor's commitExitBlock and verifyExitBlock (Exitor.sol 826-870) are operator_only. This build has no `testCreator` and no killThisTestContract, so unlike its sibling copies (franklinproxy-36f3a888, -4a89f998, -7390e3a0) the operator has no unconditional way to take the ETH: the forged proof is the only route. Nobody else can submit a block, and an EOA's key is recoverable by a quantum attacker, so one forged proof from that key pays a false exit. The state is inert: ten deposit batches were committed and none verified (`lastVerifiedDepositBatch` 0, `lastVerifiedBlockNumber` 0), so no account is REGISTERED and `exit()` reverts for everyone (Exitor.sol 746); the batch-cancel path needs an uncommitted batch (Depositor.sol 818). Answers to the open questions: only the one deploying operator may commit and prove blocks, and users cannot exit what they hold here at all — neither today nor after the operator migrates.

### Checks

- Block 26,588,000, re-read on the node: operators(0xD1E101F6) true, that account has no code and nonce 168; testCreator() reverts and the killThisTestContract selector is absent; the six proxy slots are empty; stopped() is false; last committed block 81, last verified 0.
- value at the block: 0.091 ETH = $131, users' deposits.

### History

- 2026-12-08: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-10: answered the open questions for #918. Rated MEDIUM, not the LOW of its three sibling copies: this build has no selfdestruct to the operator, so the forged proof protects 0.091 ETH the operator cannot already take, and the verifier cannot be repointed here, which leaves a redeploy as the fix.
