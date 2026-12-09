---
id: nrsadapter-d4423795-dvn-escrow
format: 2
title: 'AIN lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd4423795fd904d9b87554940a95fb7016f172773"
  name: "NRSAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4423795fd904d9b87554940a95fb7016f172773#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaa80e7d05f861968fe3235cabfbf5a9a695bf6ce"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- id: adapter
  call: '0xd4423795fd904d9b87554940a95fb7016f172773'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xd4423795fd904d9b87554940a95fb7016f172773'
  fn: token()(address)
  is: '0x3a810ff7211b40c4fa76205a14efe161615d0385'
  says: the adapter's token is AIN
  for:
  - what
  - evidence-1
- id: held
  call: '0x3a810ff7211b40c4fa76205a14efe161615d0385'
  fn: balanceOf(address)(uint256)
  args: ['0xd4423795fd904d9b87554940a95fb7016f172773']
  is: 24440303855220000000000000
  says: the adapter holds 24,440,304 AIN
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xd4423795fd904d9b87554940a95fb7016f172773', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000d4423795fd904d9b87554940a95fb7016f1727730000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008ddf05f9a5c488b4973897e278b58895bf87cb240000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18'
  says: the ULN config for BNB Chain needs 3 required DVNs plus 1 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xd4423795fd904d9b87554940a95fb7016f172773']
  is: '0xaa80e7d05f861968fe3235cabfbf5a9a695bf6ce'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-d56e4eab", "source": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "file": "contracts/uln/MultiSig.sol", "line": 65, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-d56e4eab", "source": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "file": "contracts/uln/VerifierNetwork.sol", "line": 140, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-d56e4eab", "call": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "zk-8ddf05f9", "source": "0xdff54e8d2b31a197dc5859739e7177aa31fc3390", "file": "contracts/oracle/ZkBridgeOracleV2.sol", "line": 179, "has": "IZkValidator.Receipt memory receipt = validator.verifyTx(_zkProof);", "says": "Optional DVN 0x8ddf05f9, a proxy to this zkBridge oracle, verifies a packet on a zk proof checked by an external validator.", "for": ["notes"]}
- {"id": "ecdsa-8fafae7d", "source": "0x8fafae7dd957044088b3d0f67359c327c6200d18", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-8fafae7d", "source": "0x8fafae7dd957044088b3d0f67359c327c6200d18", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-8fafae7d", "call": "0x8fafae7dd957044088b3d0f67359c327c6200d18", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xd4423795fd904d9b87554940a95fb7016f172773", "fn": "peers(uint32)(bytes32)", "args": [30102], "is": "0x000000000000000000000000d4423795fd904d9b87554940a95fb7016f172773", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: node: BNB ULN requires 589dedbd, a59ba433, d56e4eab (ECDSA) + 1 of 3 optional, of which 38027580 and 8fafae7d are ECDSA; holds 24.4M AIN"
  claims: "91b979483ee5732b6de17bb0d6405eaf6f5ae2eba63e35146dc622840b9f316f"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: adapter holds 24.4M AIN; ULN for eid 30102 decodes to 3 required ECDSA DVNs + 1-of-3 optional; delegate can reconfigure"
  claims: "63b14993c3545fb9148afc46057e2eeadc38fb96d1fb8d9174e55d181b1570a4"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-8fafae7d-dvn-ecdsa-signers
- zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt
---

## What happens

This LayerZero adapter holds 24,440,304 AIN and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 3 required DVNs plus 1 of 3 optional DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xd4423795fd904d9b87554940a95fb7016f172773#readContract) is an OFT adapter for AIN and holds 24,440,304 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs plus 1 of 3 optional DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0xa59ba433, 0xd56e4eab) and 1 of 3 optional DVNs (0x38027580, 0x8ddf05f9, 0x8fafae7d), 25 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xaa80e7d0 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xaa80e7d05f861968fe3235cabfbf5a9a695bf6ce
- Sourcify/Blockscout for 0xd4423795fd904d9b87554940a95fb7016f172773: verified, name NRSAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30102 only; owner() is 0xaa80e7d05f861968fe3235cabfbf5a9a695bf6ce.
- The optional DVN 0x8ddf05f9 has its own card: zkbridgeoraclev2-8ddf05f9-dvn-groth16-receipt.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum, including 0x8ddf05f9 (a zkBridge oracle verifying zk proofs, optional); other pathways are outside this claim.
