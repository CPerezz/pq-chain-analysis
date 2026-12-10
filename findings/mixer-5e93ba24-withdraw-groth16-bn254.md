---
id: mixer-5e93ba24-withdraw-groth16-bn254
format: 2
title: "Mixer pays out deposits on Groth16 proofs classical computing can forge"
status: confirmed
severity: CRITICAL
justification: "A forged proof would withdraw every deposit; the verifying key is fixed and no upgrade, admin or owner exists."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  name: "Mixer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e93ba247d598ce71842a7bf495ac7763eac4dc6#code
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
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  line: 753
  has: 'require(verifyProof(getRoot(), in_withdraw_address, in_nullifier, proof), "Proof verification failed");'
  says: withdraw() requires a Groth16 proof of a deposit in the tree
  for: [what, evidence-1]
- id: pay
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  line: 761
  has: 'in_withdraw_address.transfer(AMOUNT - relayerRefund); // leaf withdrawal'
  says: a verified withdrawal pays the fixed amount to the address named in the proof
  for: [what, evidence-1, justification]
- id: pairing
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  line: 306
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: amount
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  line: 632
  has: "uint constant public AMOUNT = 0.01 ether;"
  says: every deposit and withdrawal is this fixed amount
  for: [notes]
- id: deposit
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  line: 675
  has: 'require(msg.value == AMOUNT, "wrong value");'
  says: deposits are paid into this contract's own balance, shared by all depositors
  for: [what, justification, whose]
- id: fixed-key
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  lines: [646, 649]
  has: "constructor(uint256[14] memory in_vk, uint256[] memory in_gammaABC) public { vk = in_vk;"
  says: the verifying key is set once, in the constructor
  for: [justification, evidence-2, action]
- id: fallback
  source: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  file: Mixer.sol
  line: 687
  has: "function () external payable {"
  says: the only fallback is the payable one that funds a queued commitment
  for: [notes]
- id: no-proxy
  storage: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, evidence-2]
- id: no-proxy-admin
  storage: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification, evidence-2]
- id: no-beacon
  storage: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [justification, evidence-2]
- id: no-eip1822
  storage: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [justification, evidence-2]
- id: no-zos
  storage: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [justification, evidence-2]
- id: no-zos-admin
  storage: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [justification, evidence-2]
- id: no-owner
  selector: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  fn: owner()
  absent: true
  says: the contract has no owner function
  for: [justification, evidence-2, action]
- id: no-admin
  selector: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  fn: admin()
  absent: true
  says: the contract has no admin function
  for: [justification, evidence-2, action]
- id: no-upgrade
  selector: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function
  for: [justification, evidence-2, action]
- id: no-upgrade-call
  selector: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgrading proxy entry point
  for: [justification, evidence-2, action]
- id: no-transfer-owner
  selector: "0x5e93ba247d598ce71842a7bf495ac7763eac4dc6"
  fn: transferOwnership(address)
  absent: true
  says: the contract has no ownership function to hand control to another party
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw() pays AMOUNT on a Groth16 proof ending in BN254 pairing (Mixer.sol:753, :306); the key is set only in the constructor and no owner, admin or upgrade selector exists at 26,588,000."
  claims: "1a5c8c8125e0fa3876ef075f8d308c3dce344a3d6acfbcb26a26d21bf5041952"
related: [mixer-fdc0eb09-withdraw-groth16-bn254, mixer-e8873844-withdraw-groth16-bn254, mixer-a09e52b2-withdraw-groth16-bn254]
---

## What happens

This mixer takes fixed deposits into a Merkle tree and pays one out to whoever proves, with Groth16 over BN254, that they own an unspent deposit. BN254 is under 128 bits classically, so an attacker with that computing recovers the setup trapdoor, proves a deposit never made and takes the balance.

## Evidence

- In the [verified source](https://etherscan.io/address/0x5e93ba247d598ce71842a7bf495ac7763eac4dc6#code), withdraw() requires verifyProof, which ends in the BN254 pairing precompile 0x08, then pays the address named in the proof.
- The [contract](https://etherscan.io/address/0x5e93ba247d598ce71842a7bf495ac7763eac4dc6#code) sets its verifying key in the constructor; owner(), admin(), upgradeTo, upgradeToAndCall and transferOwnership are absent from its code, and every proxy slot is empty.

## Reviewer notes

### Mechanism

commit() records a leaf for a funding wallet; the payable fallback fundCommitment (line 687) takes exactly AMOUNT and inserts the leaf into a MiMC Merkle tree. withdraw() (line 744) requires the nullifier unused, runs verifyProof over the root, the recipient and the nullifier (Verifier.verify at line 741; Groth16 over BN254, pairing precompile at line 306), marks the nullifier and transfers AMOUNT less a relayer refund. The verifying key and gammaABC are written only in the constructor; no function, owner or admin can replace them, so the proof check cannot be changed. Groth16's soundness rests on a trusted setup: whoever holds its trapdoor can prove any statement. BN254's pairing is estimated below 128 bits classically, and the Ethereum Foundation advised on 2026-12-06 to treat BN254 as insecure against classical attackers, so an attacker with that computing recovers the trapdoor from the public setup parameters and can withdraw every deposit to itself. Rated CRITICAL: pooled depositor funds, a verifier nobody can change, no admin; that it holds nothing at the block does not change the rating.

### Checks

- code at block 26,588,000: 5,608 bytes, verified on Sourcify and Blockscout (Mixer.sol, solc 0.5.0), name Mixer.
- the EIP-1967 implementation and admin slots, the beacon slot, the EIP-1822 slot and both ZeppelinOS slots are empty at block 26,588,000.
- owner(), admin(), upgradeTo(address), upgradeToAndCall(address,bytes) and transferOwnership(address) are absent from the runtime code at block 26,588,000. An eth_call to owner() reverts with "wrong value" because it lands in the payable fallback (line 687), so the absence rests on the selector scan, not on a revert.
- the verifying key is written once, in the constructor (lines 646-649); a search of Mixer.sol for "vk =" finds that line and a Python comment fragment inside Verifier (line 213), and no function writes vk. gammaABC is written on the line after it, in the same constructor.
- value at block 26,588,000: 0 wei and 0 priced tokens, $0.
- the source has no owner, admin, pause, upgrade, selfdestruct or delegatecall, and no team name.
- deployer 0x10391442 is not Tornado Cash's deployer, and these contracts were created in June 2019, before the tornado-core repository; they are not the sanctioned protocol's own contracts.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: checked at block 26,588,000: runtime size, every proxy slot, the owner/admin/upgrade selector scan, the constructor key and the balance re-read; wording and checks rewritten, confirmed.
