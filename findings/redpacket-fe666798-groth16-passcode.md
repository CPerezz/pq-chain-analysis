---
id: redpacket-fe666798-groth16-passcode
format: 2
title: An emptied RedPacket pays nothing for a forged BN254 passcode proof
status: confirmed
severity: LOW
justification: "All three packets were paid out to nothing left and it holds no ETH, so a forged proof finds nothing to claim."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  name: "RedPacket"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f#code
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
  txs_90d: 0
  last:
impact: liveness
action: "Create packets only on a post-quantum proof system; the three live packets are empty."
evidence_level: source
checks:
- id: verify
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: RedPacket.sol
  line: 137
  has: "require(verifyProof(a, b, c, input), \"Failed verify proof\");"
  says: open pays only if a Groth16 proof of the passcode verifies
  for: [what, evidence-1]
- id: pay
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: RedPacket.sol
  line: 157
  has: "(IERC20(p.token)).safeTransfer(msg.sender, bonus);"
  says: open then sends the packet's tokens to the caller
  for: [what, evidence-1]
- id: pairing
  source: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  file: Verifier.sol
  line: 111
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what]
- id: no-proxy
  storage: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: paid-out
  logs: "0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f"
  topic: "0x98ae10cde2519298a29f9d069abdf1971fa4cceb70f49a01994333fe70c7cf10"
  from: 16760000
  to: 19400000
  count: 3
  says: the contract emitted one Withdraw for each of its three packets, and each left nothing to pay
  for: [what, evidence-2, justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: paid-out shows three Withdraw logs each leaving nothing; the source pays a share of the packet and no packet has funds left."
  claims: "f919f99790f5821560e9f567c70531f9dbfcaeb6b64572196bcf8f44a8c860e7"
related: []
---

## What happens

Red packets pay a share of what they hold to whoever proves, with a Groth16 proof over BN254, that they know the
packet's passcode. A quantum computer could forge that proof, but all three packets were paid out to nothing left and
the contract holds no ETH, so a forged proof finds nothing.

## Evidence

- In the [verified source](https://etherscan.io/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f#code), open verifies a passcode proof bound to the caller and then sends the caller a share of the packet.
- Its [three Withdraw events](https://eth.blockscout.com/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f?tab=logs) each leave bonusLeft and totalLeft at 0, the last at block 19,387,404.

## Reviewer notes

### Mechanism

open (RedPacket.sol 106-162) checks the packet's optional condition contract, marks the caller as having opened it,
verifies a Groth16 proof over BN254 with public inputs (passcodeHash, msg.sender) and pays a share in ETH or an ERC20.
No owner, no proxy, no refund path. Each packet was created with total 1 and opened once: the Withdraw events report
bonusLeft 0 and totalLeft 0 for packets 1 to 3, so the contract's USDT and ETH balance is the only thing left and it is
zero.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts; the address holds 0.00 ETH.
- One Create and one Withdraw per packet, for packets 1, 2 and 3; the last Withdraw is at block 19,387,404.
- Not a proxy (EIP-1967 slot empty); the source has no owner, pause or withdraw.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: fifth reading for #850: every packet is empty and the contract holds nothing, so a forged proof finds nothing
  to claim; confirmed LOW.
