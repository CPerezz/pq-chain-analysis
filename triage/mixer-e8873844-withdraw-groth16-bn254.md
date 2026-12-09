---
id: mixer-e8873844-withdraw-groth16-bn254
format: 2
title: "Mixer pays out deposits on Groth16 proofs a quantum computer can forge"
status: candidate
severity: CRITICAL
justification: "A forged proof withdraws every deposit; the verifying key is fixed and no one can change or pause the contract."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe8873844664780419d9da62df1fee887ece080c4"
  name: "Mixer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe8873844664780419d9da62df1fee887ece080c4#code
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
  source: "0xe8873844664780419d9da62df1fee887ece080c4"
  file: Mixer.sol
  line: 735
  has: 'require(verifyProof(getRoot(), in_withdraw_address, in_nullifier, proof), "Proof verification failed");'
  says: withdraw() requires a Groth16 proof of a deposit in the tree
  for: [what, evidence-1]
- id: pay
  source: "0xe8873844664780419d9da62df1fee887ece080c4"
  file: Mixer.sol
  line: 740
  has: 'in_withdraw_address.transfer(AMOUNT - gasUsed * tx.gasprice); // leaf withdrawal'
  says: a verified withdrawal pays the fixed amount to the address named in the proof
  for: [what, evidence-1, justification]
- id: pairing
  source: "0xe8873844664780419d9da62df1fee887ece080c4"
  file: Mixer.sol
  line: 302
  has: "success := staticcall(sub(gas, 2000), 8, input, 768, out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: amount
  source: "0xe8873844664780419d9da62df1fee887ece080c4"
  file: Mixer.sol
  line: 616
  has: "uint constant public AMOUNT = 1 ether;"
  says: every deposit and withdrawal is this fixed amount
  for: [notes]
- id: deposit
  source: "0xe8873844664780419d9da62df1fee887ece080c4"
  file: Mixer.sol
  line: 658
  has: 'require(msg.value == AMOUNT, "wrong value");'
  says: deposits are paid into this contract's own balance, shared by all depositors
  for: [what, justification]
- id: fixed-key
  source: "0xe8873844664780419d9da62df1fee887ece080c4"
  file: Mixer.sol
  line: 632
  has: "vk = in_vk;"
  says: the verifying key is set once, in the constructor
  for: [justification, evidence-2, action]
- id: no-proxy
  storage: "0xe8873844664780419d9da62df1fee887ece080c4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, evidence-2]
- id: no-owner
  call: "0xe8873844664780419d9da62df1fee887ece080c4"
  fn: "owner()(address)"
  reverts: true
  says: the contract has no owner function
  for: [justification, evidence-2, action]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [mixer-5e93ba24-withdraw-groth16-bn254, mixer-fdc0eb09-withdraw-groth16-bn254, mixer-a09e52b2-withdraw-groth16-bn254]
---

## What happens

This mixer takes fixed deposits of 1 ETH into a Merkle tree and pays one out to whoever proves, with a Groth16 proof over
BN254, that they own an unspent deposit. With the setup's trapdoor a quantum computer proves deposits it never made
and withdraws everything the contract holds.

## Evidence

- In the [verified source](https://etherscan.io/address/0xe8873844664780419d9da62df1fee887ece080c4#code), withdraw() requires verifyProof (pairing precompile 0x08), then pays the fixed amount to the address in the proof.
- The [contract](https://etherscan.io/address/0xe8873844664780419d9da62df1fee887ece080c4#code) sets its verifying key once in the constructor and has no owner, proxy or upgrade function.

## Reviewer notes

### Mechanism

commit() records a leaf for a funding wallet; fundCommitment (the fallback, or commit with value) takes exactly AMOUNT
and inserts the leaf into a MiMC Merkle tree. withdraw() (line 726) checks the nullifier, runs verifyProof over the
root, the recipient and the nullifier (Verifier.verify, Groth16, pairing at line 302), marks the nullifier and sends
AMOUNT less a relayer refund. The verifying key is set in the constructor; nothing can change it. With the setup's
trapdoor a forger proves any fresh nullifier, so every deposit can be withdrawn. Rated CRITICAL: pooled funds, a
verifier nobody can change, no admin; it holds nothing at the block, which does not change the rating.

### Checks

- eth_getCode at block 26,588,000: 5,534 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xe8873844664780419d9da62df1fee887ece080c4: verified, name Mixer
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source (Sourcify and Blockscout, Mixer.sol, solc 0.5.0).
- No team is named in the source.

### Questions

- Who deployed this mixer and its siblings (deployer 0x10391442), and does any front end still offer it?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
