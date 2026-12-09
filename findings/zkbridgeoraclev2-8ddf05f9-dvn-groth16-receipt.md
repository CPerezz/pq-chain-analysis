---
id: zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt
format: 2
title: 'zkBridge DVN verifies packets in BSC blocks a forged Groth16 proof could import'
status: confirmed
severity: MEDIUM
justification: 'A forged BN254 proof imports a fake block that verifies fake packets. MEDIUM: the owner can repoint updaters or upgrade'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  name: "ZkBridgeOracleV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8ddf05f9a5c488b4973897e278b58895bf87cb24#code
  proxy_of: "0xdff54e8d2b31a197dc5859739e7177aa31fc3390"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe16d201ca134345601631d327a971a3741646b0d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Import source blocks with post-quantum proofs and set the new updaters on this oracle.'
evidence_level: source
checks:
- id: by-tx
  source: '0xdff54e8d2b31a197dc5859739e7177aa31fc3390'
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 192
  has: 'function verifyByTx(bytes32 _blockHash, uint32 _srcEid, bytes calldata _txData) external lock {'
  says: anyone may submit a transaction receipt proof
  for:
  - what
  - evidence-1
- id: block-check
  source: '0xdff54e8d2b31a197dc5859739e7177aa31fc3390'
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 223
  has: '(bool exist, uint256 blockConfirmation) = blockUpdater.checkBlockConfirmation(_blockHash, _receiptHash);'
  says: the receipt must belong to a block the source chain's updater accepted
  for:
  - what
  - evidence-1
- id: uln-verify
  source: '0xdff54e8d2b31a197dc5859739e7177aa31fc3390'
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 233
  has: 'IReceiveUlnE2(receiverLib).verify(_packetHeader, _payloadHash, uint64(blockConfirmation));'
  says: the packet is then marked verified on the receive library
  for:
  - what
  - evidence-1
- id: zk-path
  source: '0xdff54e8d2b31a197dc5859739e7177aa31fc3390'
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 179
  has: 'IZkValidator.Receipt memory receipt = validator.verifyTx(_zkProof);'
  says: the other path, verify, checks the receipt with a zero-knowledge validator and then the same updater
  for:
  - notes
- id: set-updater
  source: '0xdff54e8d2b31a197dc5859739e7177aa31fc3390'
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 407
  has: 'function setBlockUpdater(uint32 _srcEid, address _newBlockUpdater) external onlyOwner {'
  says: the owner can replace a chain's block updater
  for:
  - justification
  - action
- id: bsc-updater
  call: '0x8ddf05f9a5c488b4973897e278b58895bf87cb24'
  fn: blockUpdaters(uint32)(address)
  args:
  - 30102
  is: '0x11732663d735db99569bd9fd19dc853fbea48696'
  says: BSC packets are checked against updater 0x11732663
  for:
  - what
  - evidence-2
  - notes
- id: base-updater
  call: '0x8ddf05f9a5c488b4973897e278b58895bf87cb24'
  fn: blockUpdaters(uint32)(address)
  args:
  - 30184
  is: '0xb5a6da0c0334a83fee0f8cbf8b0dd1d0dfe95099'
  says: Base packets are checked against updater 0xb5a6da0c
  for:
  - notes
- id: updater-impl
  storage: '0x11732663d735db99569bd9fd19dc853fbea48696'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000be0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  says: the BSC updater runs BscBlockUpdaterNo 0xbe0b942d
  for:
  - evidence-2
  - notes
- id: import-open
  source: '0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  file: contracts/block/bsc/BscBlockUpdaterNo.sol
  line: 84
  has: 'function importBlock(bytes calldata _proof) external {'
  says: anyone may import a BSC block with a proof
  for:
  - what
  - evidence-2
- id: import-groth16
  source: '0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  file: contracts/block/bsc/BscBlockUpdaterNo.sol
  line: 99
  has: 'require(circuitVerifier.verifyProof(proofData.a, proofData.b, proofData.c, compressInput), "invalid proof");'
  says: a block is imported when its Groth16 proof (a, b, c) verifies
  for:
  - what
  - evidence-2
  - justification
- id: verifier-8
  call: '0x11732663d735db99569bd9fd19dc853fbea48696'
  fn: blockVerifier(uint256)(address)
  args:
  - 8
  is: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  says: the circuit verifier for 8-block proofs is 0xec90dba0
  for:
  - evidence-3
  - notes
- id: bn254
  bytecode: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: that verifier's code embeds BN254's base field modulus
  for:
  - what
  - evidence-3
  - justification
- id: verifier-1
  call: '0x11732663d735db99569bd9fd19dc853fbea48696'
  fn: blockVerifier(uint256)(address)
  args:
  - 1
  is: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  says: the circuit verifier for 1-block proofs is 0xbf9720de, which has its own card
  for:
  - notes
- id: live-import
  tx: '0x8a55d35c3f8bb423dc3c37854269ce3893bdfdee594abd244249278f28eea4cf'
  to: '0x11732663d735db99569bd9fd19dc853fbea48696'
  ok: true
  says: an importBlock call to the BSC updater succeeded
  for:
  - notes
- id: live-verify
  tx: '0x3e39a32835f54b15756a07faa66f35c8427effc382897472b51834a334116a13'
  to: '0x8ddf05f9a5c488b4973897e278b58895bf87cb24'
  ok: true
  says: a verifyByTx call to this oracle succeeded
  for:
  - notes
- id: owner
  call: '0x8ddf05f9a5c488b4973897e278b58895bf87cb24'
  fn: owner()(address)
  is: '0xa926f089e07a9fd7a1a9438b1bb801963807a6d7'
  says: the oracle has a set owner
  for:
  - justification
  - notes
- {"id": "tx-validator", "call": "0x8ddf05f9a5c488b4973897e278b58895bf87cb24", "fn": "getTxValidator(uint32)(address)", "args": [30102], "is": "0x38c967856d17e900042af447b3346bff26c8ed4b", "says": "verifyByTx for BSC uses the MPT validator 0x38c96785", "for": ["notes"]}
- {"id": "zk-validator", "call": "0x8ddf05f9a5c488b4973897e278b58895bf87cb24", "fn": "getZkValidator(uint32)(address)", "args": [30102], "is": "0x276816f1931afac123bdaea54aff02be6fd73e14", "says": "verify for BSC uses the receipt validator 0x276816f1", "for": ["notes"]}
- {"id": "bn254-1", "bytecode": "0xbf9720de605b7c3886bc151976a5140b1ae8a3e0", "has": "30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47", "says": "the 1-block verifier also embeds BN254's base field modulus", "for": ["notes"]}
- {"id": "no-old-updater", "call": "0x11732663d735db99569bd9fd19dc853fbea48696", "fn": "oldBlockUpdater()(address)", "is": "0x0000000000000000000000000000000000000000", "says": "the BSC updater has no fallback updater, so only imported blocks count", "for": ["what", "notes"]}
- {"id": "updater-owner", "call": "0x11732663d735db99569bd9fd19dc853fbea48696", "fn": "owner()(address)", "is": "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7", "says": "the BSC updater has the same owner as the oracle", "for": ["justification", "notes"]}
- {"id": "owner-safe", "call": "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7", "fn": "getThreshold()(uint256)", "is": 3, "says": "the owner is a Safe with threshold 3", "for": ["justification", "notes"]}
- {"id": "receive-lib-nrs", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0xd4423795fd904d9b87554940a95fb7016f172773", 30102], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "the receive library for that OApp and eid is ReceiveUln302 0xc02ab410", "for": ["what", "notes"]}
- {"id": "uln-nrs", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa9000000000000000000000000d4423795fd904d9b87554940a95fb7016f1727730000000000000000000000000000000000000000000000000000000000007596", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18", "says": "ReceiveUln302 getUlnConfig for 0xd4423795 and eid 30102 lists this oracle among 3 optional DVNs with threshold 1, beside 3 required DVNs", "for": ["what", "notes"]}
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyByTx/verify need blockUpdater confirmation (line 223) then ULN verify (233); BSC updater importBlock is open and gated only by a BN254 Groth16 proof (line 99)"
  claims: "66f06006eee13454e714aa0b786b6760ee0d8fdac56dd272a8dcf01c4fc04648"
related:
- bscverifier1-bf9720de-zkbridge-groth16
- evmzkmptvalidator-276816f1-proof-verifier
---

## What happens

This zkBridge DVN marks a LayerZero packet verified when its receipt is in a source block an updater accepted. The BSC updater accepts any block whose Groth16 proof over BN254 verifies, so whoever breaks BN254, classically or with a quantum computer, can import a fake block and verify fake packets.

## Evidence

- [verifyByTx](https://etherscan.io/address/0xdff54e8d2b31a197dc5859739e7177aa31fc3390#code) checks the receipt against a block the updater accepted, then calls the receive library's verify.
- The BSC updater's [importBlock](https://etherscan.io/address/0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6#code) is open to anyone and imports blocks on a Groth16 proof.
- Its [8-block verifier](https://etherscan.io/address/0xec90dba094b6523c0e37bd559d3c7cf91e701310#code) embeds BN254's field modulus.

## Reviewer notes

### Mechanism

verifyByTx (ZkBridgeOracleV2.sol line 192) proves a receipt with the MPT validator 0x38c96785 and verify (line 175) with the Groth16 receipt validator 0x276816f1 (line 179); both end in _verify (lines 213-234), which needs blockUpdaters[srcEid].checkBlockConfirmation (line 223) and then calls ReceiveUln302.verify (line 233). For BSC (eid 30102) the updater is proxy 0x11732663 running BscBlockUpdaterNo 0xbe0b942d, whose importBlock (line 84) is open to anyone and stores a block's receipt root once circuitVerifier.verifyProof passes (line 99). Its verifiers are 0xbf9720de (1 block, carded) and 0xec90dba0 (8 blocks), both BN254. So a forged proof imports a fake receipt root and a matching MPT proof verifies any packet. The owner can set updaters and validators (lines 407-442) and the proxy can be upgraded: MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,206 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xdff54e8d2b31a197dc5859739e7177aa31fc3390
- EIP-1967 admin slot at block 26,588,000: 0xe16d201ca134345601631d327a971a3741646b0d
- Sourcify/Blockscout for 0x8ddf05f9a5c488b4973897e278b58895bf87cb24: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xdff54e8d2b31a197dc5859739e7177aa31fc3390: verified, name ZkBridgeOracleV2
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from the receive configs of the OFT adapters filed for issue #402: optional DVN for 0xd4423795 (eid 30102) and 0xa07d8cc4 (eid 30184).
- Live: XATU traces show verifyByTx up to block 26,259,865 (tx 0x3e39a328: MPT validator, updater 0x11732663, ReceiveUln 0xc02ab410) and BSC importBlock up to block 25,498,494 (tx 0x8a55d35c, verifier 0xec90dba0).
- Owner of the oracle and of the BSC updater is 0xa926f089; the proxy admin is 0xe16d201c.

- Second reading: oldBlockUpdater of 0x11732663 is zero, so checkBlockConfirmation accepts only blocks importBlock stored. For NRSAdapter 0xd4423795 (eid 30102) this oracle is one of three optional DVNs with threshold 1, beside three required DVNs. The owner of both is a Safe with threshold 3. The Base path (eid 30184) runs through an optimistic updater and is outside this card.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: second reading: verifyByTx/verify into _verify and ReceiveUln302.verify, the BSC updater (no fallback updater, open importBlock gated by a Groth16 verifyProof, BN254 verifiers for 1 and 8 blocks), the owner Safe and the config of 0xd4423795; rated MEDIUM at step 3 (the owner must deploy a post-quantum updater and repoint).
