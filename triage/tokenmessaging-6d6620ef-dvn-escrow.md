---
id: tokenmessaging-6d6620ef-dvn-escrow
format: 2
title: 'Stargate token messaging releases pool tokens on forgeable DVN signatures'
status: candidate
severity: MEDIUM
justification: 'Forged DVN signatures release the pools'' tokens; the owner can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d6620efa72948c5f68a3c8646d58c00d3f4a980"
  name: "TokenMessaging"
  project: stargate
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x6d6620efa72948c5f68a3c8646d58c00d3f4a980
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbe634b030feaab661300667eaf82510a3a025413"
value:
  usd: 45096928
  whose: users
  basis: escrow
activity:
  txs_90d: 1698
  last: 2026-10-01
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- id: stargate-usdc
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [1]
  is: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  says: the messaging contract routes asset 1 to the USDC pool
  for:
  - what
  - evidence-2
- id: stargate-usdt
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [2]
  is: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  says: asset 2 is the USDT pool
  for:
  - evidence-2
  - notes
- id: stargate-native
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [13]
  is: '0x77b2043768d28e9c9ab44e1abfc95944bce57931'
  says: asset 13 is the native ETH pool
  for:
  - evidence-2
  - notes
- id: stargate-meth
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [22]
  is: '0x268ca24daeff1fac2ed883c598200ccbb79e931d'
  says: asset 22 is the mETH pool
  for:
  - evidence-2
  - notes
- id: stargate-eurc
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args: [23]
  is: '0x783129e4d7ba0af0c896c239e57c06df379aae8c'
  says: asset 23 is the EURC pool
  for:
  - evidence-2
  - notes
- id: max-asset
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: maxAssetId()(uint16)
  is: 23
  says: 23 is the highest wired asset id, so these five pools are all of them
  for:
  - evidence-2
  - notes
- id: receive-path
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: src/messaging/TokenMessaging.sol
  line: 266
  has: 'ITokenMessagingHandler(stargate).receiveTokenBus(_origin, _guid, seatNumber, receiver, passenger.amountSD);'
  says: a delivered message hands each passenger to the pool its asset id maps to
  for:
  - what
  - evidence-2
  - notes
- id: pool-guard
  source: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  file: src/StargateBase.sol
  line: 327
  has: onlyCaller(tokenMessaging)
  says: the pool pays out only to calls from the messaging contract
  for:
  - what
  - notes
- id: pool-outflow
  source: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  file: src/StargatePool.sol
  line: 270
  has: 'success = Transfer.transferToken(token, _to, _amountLD);'
  says: the pool's payout is a plain token transfer from its balance, capped only by the balance
  for:
  - what
  - evidence-2
  - notes
- id: usdc-token
  call: '0xc026395860db2d07ee33e05fe50ed7bd583189c7'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the asset-1 pool holds USDC
  for:
  - what
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xc026395860db2d07ee33e05fe50ed7bd583189c7']
  is: 38185533537150
  says: the USDC pool holds 38,185,533.5 USDC
  for:
  - evidence-2
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x933597a323eb81cae705c5bc29985172fd5a3973']
  is: 2370761094297
  says: the USDT pool holds 2,370,761.09 USDT
  for:
  - evidence-2
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x77b2043768d28e9c9ab44e1abfc95944bce57931']
  is: 3215554505000000000000
  says: the native pool holds 3,215.55 ETH
  for:
  - evidence-2
  - whose
- id: meth-balance
  call: '0xd5f7838f5c461feff7fe49ea5ebaf7728bb0adfa'
  fn: balanceOf(address)(uint256)
  args: ['0x268ca24daeff1fac2ed883c598200ccbb79e931d']
  is: 3403757000000000000
  says: the mETH pool holds 3.40376 mETH
  for:
  - evidence-2
  - whose
- id: eurc-balance
  call: '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  fn: balanceOf(address)(uint256)
  args: ['0x783129e4d7ba0af0c896c239e57c06df379aae8c']
  is: 4086389178657
  says: the EURC pool holds 4,086,389.18 EURC, which the value excludes because no feed prices it
  for:
  - evidence-2
  - notes
- id: config-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a9800000000000000000000000000000000000000000000000000000000000007596'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the app's raw BSC config requires 3 DVNs, 0x589dedbd, 0xa59ba433 and 0xf9d2c091
  for:
  - what
  - evidence-1
  - justification
- id: config-30110
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000000000000000000000000000000000000000759e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the OP Mainnet pathway requires the same 3 DVNs
  for:
  - what
  - evidence-1
- id: config-30111
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f9380000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the Base pathway requires the same 3 DVNs
  for:
  - what
  - evidence-1
- id: default-30102
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x39e3f93800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the layer default for the same pathway requires 4 DVNs, so the 3-of-3 set is the app's choice
  for:
  - justification
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x6d6620efa72948c5f68a3c8646d58c00d3f4a980', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for the BSC pathway
  for:
  - evidence-1
  - notes
- id: ecdsa-589dedbd
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: the first configured DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: the second configured DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: ecdsa-f9d2c091
  source: '0xf9d2c0915cac4c75b7ae359089333c8ac258e12c'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: '(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);'
  says: the third configured DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x6d6620efa72948c5f68a3c8646d58c00d3f4a980']
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the endpoint delegate that can change the config
  for:
  - justification
  - action
- id: onesig-recover
  source: '0xbe634b030feaab661300667eaf82510a3a025413'
  file: contracts/MultiSig.sol
  line: 180
  has: 'address currentSigner = ECDSA.recover(_digest, signature);'
  says: the owner multisig recovers its signers with ECDSA
  for:
  - justification
  - notes
- id: onesig-threshold
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: threshold()(uint256)
  is: 5
  says: the owner multisig needs 5 signers to act
  for:
  - justification
  - notes
- id: project
  ref: 'https://github.com/stargate-protocol/stargate-v2/blob/e435c0113893430051af4bda39dfee8be4f03b3a/packages/stg-evm-v2/src/messaging/TokenMessaging.sol'
  says: the contract is Stargate's TokenMessaging
  for:
  - project
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-f9d2c091-dvn-ecdsa-signers
---

## What happens

This LayerZero messaging contract routes verified messages to the Stargate pools, which pay tokens from their own balances to the receiver the message names. Its BSC, OP Mainnet and Base pathways require three DVNs of its own choosing, all keyed to ECDSA; forged keys release the pools' $45 million.

## Evidence

- Its [BSC pathway](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs of its own; the layer default for the same pathway requires 4.
- A message it verifies makes the [USDC pool](https://etherscan.io/address/0xc026395860db2d07ee33e05fe50ed7bd583189c7#readContract) transfer tokens from its balance, with no other cap.
- Its owner and endpoint [delegate](https://sourcify.dev/#/lookup/0xbe634b030feaab661300667eaf82510a3a025413) is a multisig whose signers recover with ECDSA.

## Reviewer notes

### Mechanism

TokenMessaging is Stargate V2's LayerZero messaging OApp on Ethereum: it delivers the pools' inbound messages. The endpoint calls `_lzReceive` once the receive library commits a packet; `_lzReceiveBus` and `_lzReceiveTaxi` decode each passenger and call `stargateImpls[assetId].receiveTokenBus/receiveTokenTaxi` (TokenMessaging.sol 266). The pool pays only the messaging contract (StargateBase.sol 327) and `_outflow` transfers the token from its balance with no other cap (StargatePool.sol 270). Five pools are wired, asset ids 1, 2, 13, 22 and 23 (maxAssetId is 23): USDC, USDT, native ETH, mETH and EURC, holding $45,096,928 of ETH and repo-priced tokens at block 26,590,000 (EURC has no feed and is excluded). The money is LP liquidity and in-flight user funds.

For eid 30102 (BSC) the app's raw config on ReceiveUln302 requires 3 DVNs (0x589dedbd, 0xa59ba433, 0xf9d2c091), 0 optional, while the default config (app 0x0) requires 4 (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433): the choice is the app's. The same 3-of-3 set applies to 29 of the 45 configured eids, including OP Mainnet (30110) and Base (30111); 12 eids sit on a single DVN, 0x747c7414, whose verified code has no `verify`, so those pathways are closed (the delegate can reopen them); 3 require 2 of 2 (0x8fafae7d, 0xa59ba433); one requires 0x589dedbd with a 2-of-4 optional set; eid 30101 (Arbitrum) sits on the layer default set. A computer that forges the three DVNs' signer keys verifies packets the endpoint commits, and the pools pay them out.

The owner (which sets the pool wiring) and the endpoint delegate (which sets the config) are the same OneSig multisig, 0xbe634b03, whose signer set recovers ECDSA signatures (its MultiSig.sol 180) at threshold 5. The fix — moving the receive config to DVNs that verify post-quantum signatures — needs the DVN operators to ship them and the multisig to switch: several parties, MEDIUM.

### Checks

- Raw `getAppUlnConfig` for eids 30102, 30110, 30111 and the 0x0 default, plus a 45-call Multicall3 read of every eid in the contract's UlnConfigSet events on ReceiveUln302, all at the block; they gave the four sets and the per-eid list.
- `stargateImpls` scanned over asset ids 0-31 and `maxAssetId` = 23 bounds the pool enumeration; pool balances read directly at the block.
- Value computed with the repo's valuer (Value.usd per pool, Chainlink feeds at the block), summed: 38,181,333 + 2,369,325 + 4,540,964 + 5,306 = 45,096,928. The address itself holds nothing; the value is what a forged message releases, hence basis escrow.
- Sourcify exact match for the messaging contract, the USDC pool and the OneSig owner; the DVN source lines are the ones their own cards cite.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judgment written for issue #1891; proposed MEDIUM.
- 2026-12-11: code_url points at Sourcify; the scaffold's Etherscan link was not confirmed to show source.
