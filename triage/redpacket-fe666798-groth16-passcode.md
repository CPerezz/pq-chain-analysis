---
id: redpacket-fe666798-groth16-passcode
format: 2
title: Red packets pay out on BN254 passcode proofs a quantum computer could forge
status: candidate
severity:
justification:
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
impact:
action:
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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Red packets hold the tokens or ETH their creators put in and pay a share to whoever proves, with a Groth16 proof over
BN254, that they know the packet's passcode. With the setup's trapdoor a quantum computer proves it without the
passcode and claims the packets.

## Evidence

- In the [verified source](https://etherscan.io/address/0xfe6667986f58f2f7ed1e7c17cee3951d8abb717f#code), open verifies a passcode proof bound to the caller and then sends the caller a share of the packet.

## Reviewer notes

### Mechanism

open (RedPacket.sol 106-162) checks the packet's optional condition contract, marks the caller as having opened it,
verifies a Groth16 proof with public inputs (passcodeHash, msg.sender) and pays a share in ETH or an ERC20. No
owner and no proxy; the source has no refund path. 9 calls since block 15,000,000, the last at block 19,387,404.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.

### Questions

- Do any packets with tokens left remain open today?

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
