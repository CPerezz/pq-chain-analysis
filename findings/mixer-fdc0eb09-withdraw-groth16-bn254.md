---
id: mixer-fdc0eb09-withdraw-groth16-bn254
format: 2
title: "Mixer pays out deposits on Groth16 proofs a classical attacker can forge"
status: confirmed
severity: CRITICAL
justification: "A forged proof withdraws every deposit; the verifying key is fixed and no one can change or pause the contract."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  name: "Mixer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop depositing here and withdraw any open deposit; this contract's verifying key and code cannot be changed."
evidence_level: source
checks:
- id: verify
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 749
  has: 'require(verifyProof(getRoot(), in_withdraw_address, in_nullifier, proof), "Proof verification failed");'
  says: withdraw() requires a Groth16 proof of a deposit in the tree
  for: [what, evidence-1]
- id: pay
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 757
  has: 'in_withdraw_address.transfer(AMOUNT - relayerRefund); // leaf withdrawal'
  says: a verified withdrawal pays the fixed amount to the address named in the proof
  for: [what, evidence-1, justification]
- id: pairing
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 302
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: amount
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 628
  has: "uint constant public AMOUNT = 1 ether;"
  says: every deposit and withdrawal is this fixed amount
  for: [what, notes]
- id: deposit
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 671
  has: 'require(msg.value == AMOUNT, "wrong value");'
  says: deposits are paid into this contract's own balance, shared by all depositors
  for: [what, justification]
- id: fixed-key
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 645
  has: "vk = in_vk;"
  says: the verifying key is written once, from the constructor's argument
  for: [justification, evidence-2, action]
- id: key-constructor
  source: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  file: Mixer.sol
  line: 642
  has: "constructor(uint256[14] memory in_vk, uint256[] memory in_gammaABC)"
  says: the one verifier setup is the constructor, which runs at deployment
  for: [justification, evidence-2, action]
- id: code-size
  code: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  is: contract
  bytes: 5611
  says: the runtime code is 5,611 bytes at the block
  for: [notes]
- id: no-clone
  bytecode: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  has: "363d3d373d3d3d363d73"
  absent: true
  says: the code is not an EIP-1167 minimal proxy clone
  for: [notes]
- id: no-impl-slot
  storage: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, evidence-2]
- id: no-admin-slot
  storage: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification, evidence-2]
- id: no-beacon-slot
  storage: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the EIP-1967 beacon slot is empty
  for: [justification, evidence-2]
- id: no-eip1822-slot
  storage: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 implementation slot is empty
  for: [justification, evidence-2]
- id: no-zos-impl-slot
  storage: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [justification, evidence-2]
- id: no-zos-admin-slot
  storage: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [justification, evidence-2]
- id: no-owner
  selector: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  fn: owner()
  absent: true
  says: the runtime code has no owner function
  for: [justification, evidence-2, action]
- id: no-admin
  selector: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  fn: admin()
  absent: true
  says: the runtime code has no admin function
  for: [justification, evidence-2, action]
- id: no-upgrade
  selector: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for: [justification, evidence-2, action]
- id: no-upgrade-call
  selector: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgrade-and-call function
  for: [justification, evidence-2, action]
- id: no-transfer-ownership
  selector: "0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa"
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no ownership-transfer function
  for: [justification, evidence-2, action]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw() pays the recipient named in a BN254 Groth16 proof; the key is written only in the constructor and the code at the block has no proxy slot, owner, admin or upgrade selector."
  claims: "b7fd076129c9c3acd6f863691f7725dda47ad2f155b3aa2938f90f4c76ba6770"
related: [mixer-5e93ba24-withdraw-groth16-bn254, mixer-e8873844-withdraw-groth16-bn254, mixer-a09e52b2-withdraw-groth16-bn254]
---

## What happens

This mixer takes fixed deposits of 1 ETH into a Merkle tree and pays one out to whoever proves with a Groth16 proof over
BN254 that they own an unspent deposit. An attacker with classical computing recovers the setup's trapdoor and proves
deposits it never made, taking everything it holds.

## Evidence

- In the [verified source](https://etherscan.io/address/0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa#code), withdraw() requires verifyProof (pairing precompile 0x08), then pays the fixed amount to the address in the proof.
- The [contract](https://etherscan.io/address/0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa#code) sets its verifying key once in the constructor and has no owner, proxy or upgrade function.

## Reviewer notes

### Mechanism

commit() records a leaf for a funding wallet; the fallback and commit with value both call the private fundCommitment,
which takes exactly AMOUNT and inserts the leaf into a MiMC Merkle tree. withdraw() (line 740) checks the nullifier,
runs verifyProof over the root, the recipient and the nullifier (Verifier.verify, Groth16, pairing at line 302), marks
the nullifier and sends AMOUNT less a relayer refund capped at AMOUNT/20. The verifying key is written in the
constructor and nothing else writes it. An attacker who recovers the setup's trapdoor proves any fresh nullifier, so
every deposit can be withdrawn. Rated CRITICAL: pooled funds, a verifier nobody can change, no admin; it holds nothing
at the block, which does not change the rating.

### Checks

- eth_getCode at block 26,588,000: 5,611 bytes; the EIP-1167 minimal-proxy prefix is absent
- the EIP-1967 implementation, admin and beacon slots, and the EIP-1822 and ZeppelinOS implementation and admin slots, are all zero at block 26,588,000
- no owner(), admin(), upgradeTo(address), upgradeToAndCall(address,bytes) or transferOwnership(address) selector in the runtime code at block 26,588,000
- Sourcify and Blockscout for 0xfdc0eb098a6d27ca62bb67e0804d461cb698f9fa: verified, name Mixer
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source (Sourcify and Blockscout, Mixer.sol, solc 0.5.0).
- No source line names a team, so contract.project stays empty.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: confirmed at block 26,588,000: every proxy slot is zero, no owner, admin or upgrade selector, the key is written only in the constructor; wording read for a classical BN254 attacker.
