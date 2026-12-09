---
id: stealthwrappedeth-7717cb55-unwrap-groth16-bn254
format: 2
title: "Private wrapped ETH pays out on Groth16 proofs a quantum computer can forge"
status: candidate
severity: CRITICAL
justification: "A forged unwrap proof mints tokens that redeem every deposit; the verifying keys are fixed and nobody can change them."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7717cb55339f114a854863768eec3ebf1128521b"
  name: "StealthWrappedETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7717cb55339f114a854863768eec3ebf1128521b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 190
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw any balance and stop depositing; this contract's verifying keys and code cannot be changed."
evidence_level: source
checks:
- id: unwrap
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/StealthWrappedETH.sol"
  lines: [244, 255]
  has: "require(receiverProofIsCorrect, \"INCORRECT_PROOF\");"
  says: "unwrap requires its Groth16 proof to verify"
  for: [what, evidence-1]
- id: mint
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/StealthWrappedETH.sol"
  line: 260
  has: "_mint(receiver, amount);"
  says: "a verified unwrap mints public tokens"
  for: [what, evidence-1, justification]
- id: pay
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/StealthWrappedETH.sol"
  line: 206
  has: "payable(receiver).transfer(amount);"
  says: "withdraw burns tokens and pays out ETH"
  for: [what, evidence-1, justification]
- id: deposit
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/StealthWrappedETH.sol"
  lines: [44, 45]
  has: "function deposit() public payable nonReentrant { _deposit(msg.value, msg.sender);"
  says: "deposits are held in this contract's own balance"
  for: [what, justification]
- id: pairing
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/verifiers/Verifier.sol"
  line: 103
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: "the proof check ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: fixed-key
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/verifiers/Verifier.sol"
  line: 224
  has: "function verifyingKeyUnwrap() internal pure returns (VerifyingKey memory vk) {"
  says: "the unwrap verifying key is a constant in the code"
  for: [evidence-2, justification, action]
- id: no-proxy
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [evidence-2, justification]
- id: no-owner
  call: "0x7717cb55339f114a854863768eec3ebf1128521b"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner function"
  for: [evidence-2, justification, action]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract wraps ETH into tokens with private balances that change only on Groth16 proofs over BN254. unwrap mints public tokens on a proof, and withdraw pays ETH for them. With the setup's trapdoor a quantum computer proves an unwrap it never funded and drains the deposits.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7717cb55339f114a854863768eec3ebf1128521b#code), unwrap requires a Groth16 proof (pairing precompile 0x08), then mints tokens that withdraw redeems for the contract's ETH.
- The [contract](https://etherscan.io/address/0x7717cb55339f114a854863768eec3ebf1128521b#code) fixes its verifying keys in code and has no owner, proxy or upgrade function.

## Reviewer notes

### Mechanism

deposit (44) mints swETH one for one against ETH held here; wrap and initiatePrivateTransfer move public balances into hashed, encrypted private balances on Groth16 proofs. _unwrap (234-261) requires verifyProofUnwrap over the amount, the receiver's balance hashes, the relayer fee and the receiver (244-255) and mints the amount as public tokens (260); withdraw burns them and sends ETH (204-207). The four verifying keys are pure functions in Verifier.sol (192, 224, 258, 288). With the setup's trapdoor a forger proves an unwrap of any amount and withdraws the pooled ETH. No owner, no proxy, no upgrade: CRITICAL; what it holds at the block does not change that.

### Checks

- eth_getCode at block 26,588,000: 21,926 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x7717cb55339f114a854863768eec3ebf1128521b: verified, name StealthWrappedETH
- value at block 26,588,000: 0.13 ETH + 0 priced tokens = $190
- Source lines from the verified source; slot and owner reads at block 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.

### Questions

- Who deployed it (0xb67b5c8b) and whether a front end still offers it: the source names no team.
