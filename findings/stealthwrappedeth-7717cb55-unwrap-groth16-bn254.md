---
id: stealthwrappedeth-7717cb55-unwrap-groth16-bn254
format: 2
title: "Private wrapped ETH pays out on Groth16 proofs a classical attacker forges"
status: confirmed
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
primitive: bn254
checks:
- id: code
  code: "0x7717cb55339f114a854863768eec3ebf1128521b"
  is: contract
  bytes: 21926
  says: "the address runs a 21,926-byte contract, not a 23-byte minimal proxy"
  for: [notes]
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
- id: key-unwrap
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/verifiers/Verifier.sol"
  line: 224
  has: "function verifyingKeyUnwrap() internal pure returns (VerifyingKey memory vk) {"
  says: "the unwrap verifying key is a constant in the code"
  for: [evidence-2, justification, action]
- id: key-wrap
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/verifiers/Verifier.sol"
  line: 192
  has: "function verifyingKeyWrap() internal pure returns (VerifyingKey memory vk) {"
  says: "the wrap verifying key is a constant in the code too"
  for: [evidence-2, notes]
- id: key-init
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/verifiers/Verifier.sol"
  line: 258
  has: "function verifyingKeyInitTransfer() internal pure returns (VerifyingKey memory vk) {"
  says: "the transfer-start verifying key is a constant in the code"
  for: [evidence-2, notes]
- id: key-complete
  source: "0x7717cb55339f114a854863768eec3ebf1128521b"
  file: "src/verifiers/Verifier.sol"
  line: 288
  has: "function verifyingKeyCompleteTransafer() internal pure returns (VerifyingKey memory vk) {"
  says: "the transfer-complete verifying key is a constant in the code"
  for: [evidence-2, notes]
- id: no-proxy
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [evidence-2, justification]
- id: no-proxy-admin
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty"
  for: [notes]
- id: no-proxy-beacon
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: "the EIP-1967 beacon slot is empty"
  for: [notes]
- id: no-proxy-1822
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: "the EIP-1822 implementation slot is empty"
  for: [notes]
- id: no-proxy-zos
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: "the ZeppelinOS implementation slot is empty"
  for: [notes]
- id: no-proxy-zos-admin
  storage: "0x7717cb55339f114a854863768eec3ebf1128521b"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: "the ZeppelinOS admin slot is empty"
  for: [notes]
- id: no-owner
  selector: "0x7717cb55339f114a854863768eec3ebf1128521b"
  fn: owner()
  absent: true
  says: "no owner() selector in the runtime code"
  for: [evidence-2, justification, action]
- id: no-admin
  selector: "0x7717cb55339f114a854863768eec3ebf1128521b"
  fn: admin()
  absent: true
  says: "no admin() selector in the runtime code"
  for: [notes]
- id: no-upgrade
  selector: "0x7717cb55339f114a854863768eec3ebf1128521b"
  fn: upgradeTo(address)
  absent: true
  says: "no upgradeTo(address) selector in the runtime code"
  for: [evidence-2, justification, action]
- id: no-upgrade-and-call
  selector: "0x7717cb55339f114a854863768eec3ebf1128521b"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: "no upgradeToAndCall(address,bytes) selector in the runtime code"
  for: [notes]
- id: no-transfer-owner
  selector: "0x7717cb55339f114a854863768eec3ebf1128521b"
  fn: transferOwnership(address)
  absent: true
  says: "no transferOwnership(address) selector in the runtime code"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Settled at block 26,588,000: unwrap requires verifyProofUnwrap and mints (244-260), withdraw pays ETH (206), all four keys are constants, every proxy slot is 0, no owner or upgrade selector exists."
  claims: "e80d7ab3c94bd68b014680d778ea7776cc17df2c6138f0f15a7eac1087f67fdb"
related: []
---

## What happens

This contract wraps ETH into tokens whose private balances change only on Groth16 proofs over BN254, a curve below
128-bit security. unwrap mints public tokens on a proof, and withdraw pays them out in ETH, so a forged proof drains
the ETH held here.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7717cb55339f114a854863768eec3ebf1128521b#code), unwrap
  requires a Groth16 proof checked with the BN254 pairing precompile 0x08, then mints tokens that withdraw pays out in
  ETH.
- The [contract](https://etherscan.io/address/0x7717cb55339f114a854863768eec3ebf1128521b#code) fixes four verifying
  keys in its code and has no owner, proxy or upgrade function.

## Reviewer notes

### Mechanism

deposit (44) mints swETH one for one against the ETH this contract holds; withdraw (51) burns swETH and _withdraw
pays out the ETH (204-207). A private balance is the hash in _privateHashBalance, written only behind a proof:
_wrap (209) burns public swETH and requires verifyProofWrap over the amount and the balance hashes (219-227),
initiatePrivateTransfer (88) requires verifyProofInitTransfer (99), completePrivateTransfer (123) requires
verifyProofCompleteTransfer (136), and _unwrap (233-263) requires verifyProofUnwrap over the amount, the balance
hashes, the relayer fee and the receiver (244-255) and mints the amount as public tokens (260). The four verifying
keys are pure functions of the code (Verifier.sol 192, 224, 258, 288) and every proof check ends at the BN254 pairing
precompile (Verifier.sol 103). BN254 is below
Ethereum's own account-key strength, so an attacker who breaks it, or who recovers the setup trapdoor from those
keys, satisfies the pairing for an unwrap of an amount it never deposited and redeems the pooled ETH. No owner,
admin, proxy or upgrade function exists and every proxy slot is empty, so nothing on chain can replace the verifier:
users' pooled funds, immutable, no fix that can be counted on. CRITICAL at steps 1 to 3 of the classical-exposure
table.

### Checks

- eth_getCode at block 26,588,000: 21,926 bytes, not an EIP-1167 clone
- EIP-1967 implementation, admin and beacon slots, EIP-1822 and the two ZeppelinOS slots: empty at block 26,588,000
- no owner, admin, upgradeTo, upgradeToAndCall or transferOwnership selector in the runtime code; no DELEGATECALL
  outside push data
- Sourcify for 0x7717cb55339f114a854863768eec3ebf1128521b: verified, name StealthWrappedETH; neither the source nor
  the chain names a team or a deployer
- value at block 26,588,000: 0.132 ETH + 0 priced tokens = $190 at the block's ETH/USD feed
- Source lines from the verified source; the slot, selector, code and balance reads at block 26,588,000

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: confirmed for #798 by a participant other than the finder (qu0b:coord-20261209): all four verifying
  keys, the six proxy slots and the owner and upgrade selectors were re-read at the block; the wording moved from a
  quantum computer to the classical BN254 attack, the category being classical-exposure.
