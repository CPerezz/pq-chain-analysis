---
id: stakingvaultoftupgradeablehyperlane-e24a3dc8-dvn-release
format: 2
title: "sUSN staking vault unlocks its bridged shares on forgeable DVN signatures"
status: confirmed
severity: MEDIUM
justification: "Forged DVN signatures unlock the sUSN this vault holds for bridged shares; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe24a3dc889621612422a64e6388927901608b91d"
  name: "StakingVaultOFTUpgradeableHyperlane"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe24a3dc889621612422a64e6388927901608b91d#code
  proxy_of: "0xef2ea4250b7ce4d0aa9ca70607ecef278c6eab15"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1908284b50ee152c9f00c8e65a81fc1c4520bd81"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: source
checks:
- id: c1
  source: "0xef2ea4250b7ce4d0aa9ca70607ecef278c6eab15"
  file: "contracts/StakingVaultOFTUpgradeableHyperlane.sol"
  line: 289
  has: "_update(address(this), _to, _amountLD);"
  says: "_credit releases sUSN the vault holds instead of minting"
  for:
  - what
  - evidence-1
- id: c2
  source: "0xef2ea4250b7ce4d0aa9ca70607ecef278c6eab15"
  file: "contracts/StakingVaultOFTUpgradeableHyperlane.sol"
  line: 287
  has: "_checkAndUpdateRateLimit(TRANSPORT_LZ, _srcEid, false, _amountLD);"
  says: "each release passes a rate limiter first"
  for:
  - notes
- id: c3
  call: "0xe24a3dc889621612422a64e6388927901608b91d"
  fn: "rateLimiter()(address)"
  is: "0xe8c94fa4fedfa21b1d0d0dd78e41bce9d99d959f"
  says: "the rate limiter is set"
  for:
  - notes
- id: c4
  call: "0xe24a3dc889621612422a64e6388927901608b91d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe24a3dc889621612422a64e6388927901608b91d"]
  is: 9038250862253998192799072
  says: "the vault holds 9,038,251 of its own sUSN for bridged shares"
  for:
  - what
  - evidence-1
  - whose
- id: c5
  call: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe24a3dc889621612422a64e6388927901608b91d"]
  is: 35476763171107140781404335
  says: "the vault holds 35,476,763 USN, its staked asset"
  for:
  - notes
- id: c6
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe24a3dc889621612422a64e6388927901608b91d", 30165]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30165"
  for:
  - evidence-2
  - notes
- id: c7
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e24a3dc889621612422a64e6388927901608b91d00000000000000000000000000000000000000000000000000000000000075d5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30165 needs 3 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c8
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe24a3dc889621612422a64e6388927901608b91d"]
  is: "0x398dcddae394198e6f81d6d8f827cf93b60fb5ae"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: limiter-window
  call: "0xe8c94fa4fedfa21b1d0d0dd78e41bce9d99d959f"
  fn: "getRateLimit(address,uint8,uint32,bool)(uint256,uint256,uint256)"
  args: ["0xe24a3dc889621612422a64e6388927901608b91d", 0, 30165, false]
  is: [4000000000000000000000000, 28800, 4000000000000000000000000]
  says: "4,000,000 sUSN per 28,800-second window, all of it unused at the block"
  for:
  - what
  - justification
  - notes
- id: limiter-owner
  call: "0xe8c94fa4fedfa21b1d0d0dd78e41bce9d99d959f"
  fn: "owner()(address)"
  is: "0x398dcddae394198e6f81d6d8f827cf93b60fb5ae"
  says: "the rate limiter's owner can raise or reset the window"
  for:
  - justification
  - notes
- id: limiter-zero
  source: "0xe8c94fa4fedfa21b1d0d0dd78e41bce9d99d959f"
  file: "contracts/BridgeRateLimiter.sol"
  line: 127
  has: "if (rl.limit == 0) return;"
  says: "an unset bucket would let anything through, so the 4,000,000 window is the whole bound"
  for:
  - what
  - notes
- id: asset
  call: "0xe24a3dc889621612422a64e6388927901608b91d"
  fn: "asset()(address)"
  is: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  says: "the vault's asset is the USN token"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf3-060b-7013-b9c9-10341d57cc08, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claims settled: c1/c4 show _credit releases the vault's 9,038,251 held sUSN, c6/c7 show eid 30165 needs 3 required DVNs, c8 shows the delegate can switch them; PQ-5 names LayerZero DVNs"
  claims: "8c76b93409b8209bd51ba3a4a0584bbc3bcaaef05b823527f92b612d22b323c9"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds at block 26,588,000. _credit (lines 281-292) passes the rate limiter (287) and then transfers the vault's locked sUSN to the recipient (289); the vault holds 9,038,251 sUSN for bridged shares. The limiter 0xe8c94fa4 allows 4,000,000 sUSN per 28,800-second window for eid 30165 with all of it unused at the block (getRateLimit), so a forged release is bounded per window, and its owner 0x398dcdda - the vault's endpoint delegate - can change that, as it can change the 3 required DVNs. No verified source or the chain names an operator (the asset is USN; the explorer tag is a lead only), so project stays empty as the rules allow: MEDIUM."
  claims: "d27fc67c86523528397812681007d38da51998aa1d3f4560211dad65628ac3df"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-38654142-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This sUSN staking vault locks its shares when they leave for another chain and unlocks them when LayerZero delivers a transfer back. It holds 9,038,251 sUSN for that. A forged delivery from DVNs that check ECDSA keys would unlock them, and sUSN redeems for USN.

## Evidence

- [_credit](https://etherscan.io/address/0xef2ea4250b7ce4d0aa9ca70607ecef278c6eab15#code) moves sUSN out of the vault's own balance; the vault holds 9,038,251 sUSN.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from eid 30165.

## Reviewer notes

### Mechanism

The vault (proxy, implementation 0xef2ea425) is an ERC-4626 over USN and its own OFT. _debit locks shares in the vault (line 278) and _credit (lines 281-292) checks the rate limiter (line 287) and transfers locked shares to the recipient (line 289). sUSN redeems through withdraw or redeem (lines 205-235), directly for whitelisted holders and through the withdrawal handler otherwise. For eid 30165, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x38654142, 0x589dedbd and no optional ones; the endpoint delegate 0x398dcdda can change that config.

### Checks

- eth_getCode at block 26,588,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xef2ea4250b7ce4d0aa9ca70607ecef278c6eab15
- EIP-1967 admin slot at block 26,588,000: 0x1908284b50ee152c9f00c8e65a81fc1c4520bd81
- Sourcify/Blockscout for 0xe24a3dc889621612422a64e6388927901608b91d: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xef2ea4250b7ce4d0aa9ca70607ecef278c6eab15: verified, name StakingVaultOFTUpgradeableHyperlane
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- The rate limiter 0xe8c94fa4 allows 4,000,000 sUSN per 28,800-second window for eid 30165 with all of it unused at the block, and its owner 0x398dcdda (the vault's endpoint delegate) can change that. The vault's asset is USN; neither its verified source nor the chain names an operator (the explorer tags the USN token "Noon USN", a lead only), so `project` stays empty.
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- The same release runs from Hyperlane in handle (lines 353-382), behind its own ISM; this card covers the LayerZero path only.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: the rate limiter's window read at the block and the operator not established; confirmed.
