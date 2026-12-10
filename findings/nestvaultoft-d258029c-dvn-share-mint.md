---
id: nestvaultoft-d258029c-dvn-share-mint
format: 2
title: "Plume Nest vault mints shares on forgeable DVN signatures"
status: confirmed
severity: MEDIUM
justification: "A forged delivery mints vault shares redeemable for its USDC; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd258029cf5a177e3306e09fbea63424543a505c0"
  name: "NestVaultOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd258029cf5a177e3306e09fbea63424543a505c0#code
  proxy_of: "0x4939ef8f28a808c894c4ec34eb16e62ea8774960"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa8ebf1df79594cb6147613bda62977ac40c0c20e"
value:
  usd: 132334
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: source
checks:
- id: c1
  source: "0x4939ef8f28a808c894c4ec34eb16e62ea8774960"
  file: "contracts/NestVaultOFT.sol"
  line: 124
  has: "SHARE.enter(address(0), ERC20(address(0)), 0, _to, _amountLD);"
  says: "_credit mints shares with no assets in"
  for:
  - what
  - evidence-1
- id: c2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd258029cf5a177e3306e09fbea63424543a505c0"]
  is: 172381947276
  says: "the vault holds 172,382 USDC"
  for:
  - what
  - evidence-1
  - whose
- id: c3
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd258029cf5a177e3306e09fbea63424543a505c0", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30370"
  for:
  - evidence-2
  - notes
- id: c4
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d258029cf5a177e3306e09fbea63424543a505c000000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30370 needs 3 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c5
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd258029cf5a177e3306e09fbea63424543a505c0"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: r1
  call: "0xd258029cf5a177e3306e09fbea63424543a505c0"
  fn: "share()(address)"
  is: "0x119dd7daff816f29d7ee47596ae5e4bdc4299165"
  says: "the vault's shares are the token 0x119dd7da"
  for:
  - what
  - notes
- id: r2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x119dd7daff816f29d7ee47596ae5e4bdc4299165"]
  is: 132334050722
  says: "the share token holds 132,334 USDC"
  for:
  - what
  - evidence-1
  - notes
- id: r3
  call: "0x4e9be1e46366e0f255ca7578467e3e0bbe7514de"
  fn: "isCapabilityPublic(address,bytes4)(bool)"
  args: ["0xd258029cf5a177e3306e09fbea63424543a505c0", "0x77a84317"]
  is: true
  says: "anyone may call instantRedeem"
  for:
  - what
  - evidence-1
- id: r4
  source: "0x4939ef8f28a808c894c4ec34eb16e62ea8774960"
  file: "contracts/libraries/nest-vault/NestVaultRedeemLogic.sol"
  line: 188
  has: "uint256 amountReceived = shareToken.safeExit(assetToken, address(this), _assets, _shares);"
  says: "instantRedeem pays out of the share token through exit"
  for:
  - what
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: c1/r4 source and r3 node check confirm _credit mints shares with no assets and public instantRedeem drains the share token's USDC; c3/c4 confirm 3 required DVNs, fitting PQ-5"
  claims: "84ba7136a6b3bf7bbce15824384ccadd39e62902d608bed9de52a5b37a298253"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This Nest vault mints shares when LayerZero delivers a transfer from eid 30370. Anyone may redeem shares at once with instantRedeem, paid from the share token's 132,334 USDC. A forged delivery from DVNs that check ECDSA keys would mint shares that take that USDC.

## Evidence

- [_credit](https://etherscan.io/address/0x4939ef8f28a808c894c4ec34eb16e62ea8774960#code) mints shares with no assets in; [instantRedeem](https://etherscan.io/address/0xd258029cf5a177e3306e09fbea63424543a505c0#code) is public and pays from the share token's 132,334 USDC.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from eid 30370.

## Reviewer notes

### Mechanism

NestVaultOFT (implementation 0x4939ef8f) is a NestVaultCore with OFTCoreUpgradeable. _credit (line 122-125) calls SHARE.enter with zero assets, minting shares to the recipient. Shares redeem through instantRedeem (NestVaultCore.sol line 342), which the vault's authority 0x4e9be1e4 makes public: executeInstantRedeem calls shareToken.exit (NestVaultRedeemLogic.sol line 188), which pays USDC out of the share token 0x119dd7da, then pays the holder. requestRedeem, which an operator fulfils, is also public here. For eid 30370, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa59ba433 and no optional ones; the endpoint delegate 0xa08a0dc4 can change that config.

### Checks

- eth_getCode at block 26,588,000: 793 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x4939ef8f28a808c894c4ec34eb16e62ea8774960
- EIP-1967 admin slot at block 26,588,000: 0xa8ebf1df79594cb6147613bda62977ac40c0c20e
- Sourcify/Blockscout for 0xd258029cf5a177e3306e09fbea63424543a505c0: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x4939ef8f28a808c894c4ec34eb16e62ea8774960: verified, name NestVaultOFT
- value at block 26,588,000: 0.00 ETH + 1 priced token = $172,358
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- Value basis escrow: the 132,334 USDC sit in the share token 0x119dd7da, which instantRedeem draws on; the vault's own balance is not counted.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: redeem path and value basis added for issue #404 (lead, 2026-12-09: minting shares counts as a release).
