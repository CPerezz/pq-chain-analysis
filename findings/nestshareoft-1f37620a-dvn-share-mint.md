---
id: nestshareoft-1f37620a-dvn-share-mint
format: 2
title: "Plume Nest share token mints on forgeable DVN signatures"
status: confirmed
severity: MEDIUM
justification: "A forged delivery mints shares that the vault redeems from this contract's USDC; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1f37620a0e0660db3cdbb8cdbf62d8099f959925"
  name: "NestShareOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f37620a0e0660db3cdbb8cdbf62d8099f959925#code
  proxy_of: "0x28ef02b082ead90423ca71f5474bc8ad85b6a183"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7c3b19ef96beaeb329965c5e540f8ecd5c195e70"
value:
  usd: 24909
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
  source: "0x28ef02b082ead90423ca71f5474bc8ad85b6a183"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints shares"
  for:
  - what
  - evidence-1
- id: c2
  source: "0x28ef02b082ead90423ca71f5474bc8ad85b6a183"
  file: "contracts/NestShareOFT.sol"
  line: 246
  has: "if (assetAmount > 0) asset.safeTransfer(to, assetAmount);"
  says: "exit pays assets out of this contract when shares are burned"
  for:
  - what
  - evidence-1
- id: c3
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1f37620a0e0660db3cdbb8cdbf62d8099f959925"]
  is: 24912402706
  says: "it holds 24,912 USDC"
  for:
  - what
  - whose
- id: c4
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1f37620a0e0660db3cdbb8cdbf62d8099f959925", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30370"
  for:
  - evidence-2
  - notes
- id: c5
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001f37620a0e0660db3cdbb8cdbf62d8099f95992500000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30370 needs 3 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c6
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x1f37620a0e0660db3cdbb8cdbf62d8099f959925"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: r1
  call: "0xb195aebf42c93b50e768a97fd3087bb004b4187f"
  fn: "share()(address)"
  is: "0x1f37620a0e0660db3cdbb8cdbf62d8099f959925"
  says: "the Nest vault 0xb195aebf issues these shares"
  for:
  - what
  - evidence-1
  - notes
- id: r2
  call: "0xd6fab840e4bc9e92940bcce9e4b4e69d2a174db8"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0xb195aebf42c93b50e768a97fd3087bb004b4187f", "0x77a84317"]
  is: true
  says: "anyone may call that vault's instantRedeem"
  for:
  - what
  - evidence-1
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Checks all ok: _credit mints (OFTUpgradeable.sol:94), exit pays out (NestShareOFT.sol:246), 24,912 USDC held, 3 required ECDSA DVNs for eid 30370, public instantRedeem; PQ-5 covers LayerZero DVNs."
  claims: "3e595f95afb78726cafdb09e983e7250089db172569f9df4c34faa7045fcd1f7"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This Nest share token mints shares when LayerZero delivers a transfer from eid 30370. Anyone may redeem shares at once through its vault 0xb195aebf, which pays out of this contract's 24,912 USDC. A forged delivery from DVNs that check ECDSA keys would mint shares that take that USDC.

## Evidence

- [OFT _credit](https://etherscan.io/address/0x28ef02b082ead90423ca71f5474bc8ad85b6a183#code) mints shares; the [vault](https://etherscan.io/address/0xb195aebf42c93b50e768a97fd3087bb004b4187f#code)'s public instantRedeem calls exit, which pays from this contract's 24,912 USDC.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from eid 30370.

## Reviewer notes

### Mechanism

NestShareOFT (implementation 0x28ef02b0) inherits OFTUpgradeable, whose _credit mints (line 94). enter and exit (requiresAuth) mint and burn shares for the vault 0xb195aebf, whose authority 0xd6fab840 makes instantRedeem public; exit transfers assets out of this contract (line 246). For eid 30370, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa59ba433 and no optional ones; the endpoint delegate 0xa08a0dc4 can change that config.

### Checks

- eth_getCode at block 26,588,000: 793 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x28ef02b082ead90423ca71f5474bc8ad85b6a183
- EIP-1967 admin slot at block 26,588,000: 0x7c3b19ef96beaeb329965c5e540f8ecd5c195e70
- Sourcify/Blockscout for 0x1f37620a0e0660db3cdbb8cdbf62d8099f959925: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x28ef02b082ead90423ca71f5474bc8ad85b6a183: verified, name NestShareOFT
- value at block 26,588,000: 0.00 ETH + 1 priced token = $24,909
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: redeem path and value basis added for issue #404 (lead, 2026-12-09: minting shares counts as a release).
