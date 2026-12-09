---
id: etherfil1syncpooleth-d789870b-dvn-sync-deposit
format: 2
title: "Ether.fi L1 sync pool mints weETH against forgeable DVN-verified deposits"
status: confirmed
severity: MEDIUM
justification: "A forged deposit message mints eETH against dummy tokens and sends weETH to the lockbox; the delegate can switch DVNs."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd789870bea40d056a4d26055d0befcc8755da146"
  name: "EtherfiL1SyncPoolETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd789870bea40d056a4d26055d0befcc8755da146#code
  proxy_of: "0x5d310451276d28a90cc6910449052d29a41e3abd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdbf6be120d4dc72f01534673a1223182d9f6261d"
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
  source: "0x5d310451276d28a90cc6910449052d29a41e3abd"
  file: "contracts/native-minting/layerzero-base/L1BaseSyncPoolUpgradeable.sol"
  line: 215
  has: "uint256 actualAmountOut = _anticipatedDeposit(origin.srcEid, guid, tokenIn, amountIn, amountOut);"
  says: "a delivered message is treated as an anticipated deposit"
  for:
  - what
  - evidence-1
- id: c2
  source: "0x5d310451276d28a90cc6910449052d29a41e3abd"
  file: "contracts/native-minting/EtherfiL1SyncPoolETH.sol"
  line: 224
  has: "dummyToken.mint(address(this), amountIn);"
  says: "the pool mints dummy tokens for the amount the message names"
  for:
  - what
  - evidence-1
- id: c3
  source: "0x5d310451276d28a90cc6910449052d29a41e3abd"
  file: "contracts/native-minting/EtherfiL1SyncPoolETH.sol"
  line: 227
  has: "liquifier.depositWithERC20(address(dummyToken), amountIn, 0, address(0));"
  says: "and deposits them into the liquifier for eETH"
  for:
  - what
  - evidence-2
- id: c4
  source: "0x5d310451276d28a90cc6910449052d29a41e3abd"
  file: "contracts/native-minting/EtherfiL1SyncPoolETH.sol"
  line: 232
  has: "IWeEth(address(tokenOut)).wrap(eEthBalance);"
  says: "the eETH is wrapped into weETH"
  for:
  - what
- id: c5
  call: "0xd789870bea40d056a4d26055d0befcc8755da146"
  fn: "getLockBox()(address)"
  is: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  says: "the weETH goes to the weETH OFT adapter"
  for:
  - evidence-2
  - notes
- id: c6
  call: "0xd789870bea40d056a4d26055d0befcc8755da146"
  fn: "getTokenOut()(address)"
  is: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  says: "the token out is weETH"
  for:
  - what
- id: c7
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd789870bea40d056a4d26055d0befcc8755da146", 30111]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for eid 30111"
  for:
  - notes
- id: c8
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d789870bea40d056a4d26055d0befcc8755da146000000000000000000000000000000000000000000000000000000000000759f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002d00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for eid 30111 needs 4 required DVNs and no optional ones"
  for:
  - what
  - justification
- id: c9
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd789870bea40d056a4d26055d0befcc8755da146"]
  is: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  says: "the endpoint delegate that can change the OApp's config"
  for:
  - justification
  - action
- id: liquifier
  call: "0xd789870bea40d056a4d26055d0befcc8755da146"
  fn: "getLiquifier()(address)"
  is: "0x9ffdf407cde9a93c47611799da23924af3ef764f"
  says: "the liquifier the pool deposits into"
  for:
  - what
  - notes
- id: dummy-token
  call: "0xd789870bea40d056a4d26055d0befcc8755da146"
  fn: "getDummyToken(uint32)(address)"
  args: [30111]
  is: "0x6a26e8894b9bbd684a13647f67822ef142e0e45e"
  says: "the dummy token it mints for eid 30111"
  for:
  - what
  - notes
- id: is-l2eth
  call: "0x9ffdf407cde9a93c47611799da23924af3ef764f"
  fn: "isL2Eth(address)(bool)"
  args: ["0x6a26e8894b9bbd684a13647f67822ef142e0e45e"]
  is: true
  says: "the liquifier mints eETH against that dummy token as if it were L2 ETH"
  for:
  - what
  - justification
  - notes
- id: time-cap
  call: "0x9ffdf407cde9a93c47611799da23924af3ef764f"
  fn: "timeBoundCap(address)(uint256)"
  args: ["0x6a26e8894b9bbd684a13647f67822ef142e0e45e"]
  is: 20000000000000000000000
  says: "20,000 eETH is the cap for one refresh interval"
  for:
  - what
  - justification
  - notes
- id: total-cap
  call: "0x9ffdf407cde9a93c47611799da23924af3ef764f"
  fn: "totalCap(address)(uint256)"
  args: ["0x6a26e8894b9bbd684a13647f67822ef142e0e45e"]
  is: 2000000000000000000000000
  says: "2,000,000 eETH is the cap in all"
  for:
  - notes
- id: deposited
  call: "0x9ffdf407cde9a93c47611799da23924af3ef764f"
  fn: "totalDeposited(address)(uint256)"
  args: ["0x6a26e8894b9bbd684a13647f67822ef142e0e45e"]
  is: 30911607844539287613071
  says: "30,911.6 eETH has been deposited against it so far"
  for:
  - notes
- id: cap-room
  call: "0x9ffdf407cde9a93c47611799da23924af3ef764f"
  fn: "isDepositCapReached(address,uint256)(bool)"
  args: ["0x6a26e8894b9bbd684a13647f67822ef142e0e45e", 20000000000000000000000]
  is: false
  says: "a 20,000 eETH deposit still fits under the cap at the block"
  for:
  - what
  - notes
- id: cap-source
  source: "0x263a74e56eb07c2a2a84fd510615a17b66e10e70"
  file: "src/deposits/Liquifier.sol"
  line: 530
  has: "return (totalDepositedThisPeriod_ + _amount > timeBoundCap(_token) || info.totalDeposited + _amount > totalCap(_token));"
  says: "the only cap on a dummy-token deposit is per token and per interval or in total, never per message"
  for:
  - what
  - justification
  - notes
- id: lockbox
  call: "0xd789870bea40d056a4d26055d0befcc8755da146"
  fn: "getLockBox()(address)"
  is: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  says: "the lockbox the weETH is sent to"
  for:
  - what
  - evidence-2
  - notes
- id: credit-transfer
  source: "0x5d310451276d28a90cc6910449052d29a41e3abd"
  file: "contracts/native-minting/layerzero-base/L1BaseSyncPoolUpgradeable.sol"
  line: 301
  has: "SafeERC20.safeTransfer(tokenOut, $.lockBox, amountToSend);"
  says: "each delivery transfers the weETH to the lockbox"
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: source lines 215/224/227/232 show the message-named mint, liquifier deposit, wrap and lockbox transfer; c5-c9 confirm weETH out, lockbox, 4 required DVNs, delegate"
  claims: "3a9b59557c7c9d8720a0abfafe4c81e4a2f920f3e7a68bc38b0af1fb64d11432"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds at block 26,588,000. L1BaseSyncPoolUpgradeable.sol line 208-218 decodes tokenIn, amountIn and amountOut; _anticipatedDeposit (EtherfiL1SyncPoolETH.sol 206-235) mints the amountIn dummy token (line 224), deposits it for eETH (227) and wraps it (232), then line 301 sends the weETH to the lockbox 0xcd2eb13d. The dummy token for eid 30111, 0x6a26e889, is registered as an L2-ETH token (isL2Eth true) so the liquifier mints eETH without ETH, which makes eETH holders the losers until real ETH arrives. The only bound on a forged message is per token, not per message: 20,000 eETH per 30-minute interval (timeBoundCap, and isDepositCapReached for 20,000 is false at the block) and 2,000,000 in all with 30,911.6 already deposited (Liquifier.sol:530 compares exactly those). The delegate 0x9f26d4c9 can change the DVN config, so MEDIUM."
  claims: "33acdc764f06a56ad41a55a1cd71023f22340972b2c3446a4289d900821a9ad9"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
- etherfioftadapterupgradeable-cd2eb13d-dvn-escrow
---

## What happens

This Ether.fi pool turns deposits on other chains into weETH before their ETH arrives. A delivered message names the amount; the pool mints that many dummy tokens, deposits them for eETH and sends weETH to the lockbox. A forged message from DVNs that check ECDSA keys mints unbacked weETH.

## Evidence

- [_lzReceive](https://etherscan.io/address/0x5d310451276d28a90cc6910449052d29a41e3abd#code) mints dummy tokens for the amount a message names and deposits them for eETH.
- The weETH goes to the [weETH lockbox](https://etherscan.io/address/0xcd2eb13d6831d4602d80e5db9230a57596cdca63), which backs weETH on other chains.

## Reviewer notes

### Mechanism

_lzReceive (L1BaseSyncPoolUpgradeable.sol lines 208-218) decodes tokenIn, amountIn and amountOut and calls _anticipatedDeposit (EtherfiL1SyncPoolETH.sol lines 206-235): it mints amountIn dummy tokens for the origin eid (line 224), deposits them with the liquifier (line 227), wraps the eETH (line 232), and _handleAnticipatedDeposit sends weETH to the lockbox. The ETH itself comes later over the native bridge and finalizes the deposit; until then the dummy tokens stand in for it. For eid 30111, its busiest source over the 90 days to the block, ReceiveUln302 requires DVNs 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433 and no optional ones; the endpoint delegate 0x9f26d4c9 can change that config.

### Checks

- eth_getCode at block 26,588,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x5d310451276d28a90cc6910449052d29a41e3abd
- EIP-1967 admin slot at block 26,588,000: 0xdbf6be120d4dc72f01534673a1223182d9f6261d
- Sourcify/Blockscout for 0xd789870bea40d056a4d26055d0befcc8755da146: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x5d310451276d28a90cc6910449052d29a41e3abd: verified, name EtherfiL1SyncPoolETH
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- The dummy token for eid 30111 is 0x6a26e889, registered in the liquifier as an L2-ETH token; its caps are 20,000 eETH per 30-minute interval and 2,000,000 eETH in all, with 30,911.6 deposited and room for 20,000 more at the block. Nothing caps a single message: a forged one mints up to the room, and the recipient named in its destination message is who gains it, against eETH holders until real ETH arrives.
- Found for issue #404 from XATU traces of lzReceive calls by EndpointV2, blocks 25,940,000 to 26,588,000.
- Lockbox 0xcd2eb13d has its own card (etherfioftadapterupgradeable-cd2eb13d-dvn-escrow).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #404; proposed MEDIUM.
- 2026-12-09: the caps read at the block (20,000 eETH per 30-minute interval, 2,000,000 in all, 30,911.6 deposited) and the dummy token registered as L2 ETH answer both questions; confirmed.
