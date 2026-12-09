---
id: injectiveoftadapter-b3e01f50-dvn-escrow
format: 2
title: 'ZENT lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb3e01f50c16a08658f8008f1711b5b8e7bc72301"
  name: "InjectiveOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3e01f50c16a08658f8008f1711b5b8e7bc72301#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc50948686d863a7e66dfdb0dd740ff12d2d5cc1b"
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
  call: '0xb3e01f50c16a08658f8008f1711b5b8e7bc72301'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xb3e01f50c16a08658f8008f1711b5b8e7bc72301'
  fn: token()(address)
  is: '0xdbb7a34bf10169d6d2d0d02a6cbb436cf4381bfa'
  says: the adapter's token is ZENT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdbb7a34bf10169d6d2d0d02a6cbb436cf4381bfa'
  fn: balanceOf(address)(uint256)
  args: ['0xb3e01f50c16a08658f8008f1711b5b8e7bc72301']
  is: 263188216369506000000000000
  says: the adapter holds 263,188,216 ZENT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xb3e01f50c16a08658f8008f1711b5b8e7bc72301', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000b3e01f50c16a08658f8008f1711b5b8e7bc723010000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for BNB Chain needs 1 required DVN plus 2 of 4 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xb3e01f50c16a08658f8008f1711b5b8e7bc72301']
  is: '0xc50948686d863a7e66dfdb0dd740ff12d2d5cc1b'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-06559ee3", "call": "0x06559ee34d85a88317bf0bfe307444116c631b67", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ccip-771d10d0", "source": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "file": "contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol", "line": 96, "has": "if (msg.sender != address(router)) revert CCIPDVNAdapter_InvalidRouter(msg.sender);", "says": "This optional DVN signs nothing itself: it verifies what the Chainlink CCIP router delivers.", "for": ["notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xb3e01f50c16a08658f8008f1711b5b8e7bc72301", "fn": "peers(uint32)(bytes32)", "args": [30102], "is": "0x0000000000000000000000008c321c2e323bc26c01df0dc62311482a1256fdf5", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: brief.md checks all hold: token escrow held, ULN config's required DVNs (and optional threshold) are ECDSA MultiSig DVNs, endpoint delegate can reconfigure; no other card."
  claims: "129216606e7d5ce420199c8a5fe5e30220cd144e13d62c02aa4395d00fd42520"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: adapter holds 263M ZENT; ULN for eid 30102 decodes to 1 required (0x589dedbd, ECDSA MultiSig.sol:91) + 2-of-4 optional DVNs; delegate can reconfigure"
  claims: "07cab53a3de457cee8da9ec359539725251b718eafa01a55655ef885736928c7"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
- ccipdvnadapter-771d10d0-dvn-ccip-offramp
---

## What happens

This LayerZero adapter holds 263,188,216 ZENT and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 1 required DVN plus 2 of 4 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xb3e01f50c16a08658f8008f1711b5b8e7bc72301#readContract) is an OFT adapter for ZENT and holds 263,188,216 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 2 of 4 optional DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 2 of 4 optional DVNs (0x06559ee3, 0x38027580, 0x771d10d0, 0xa59ba433), 20 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xc5094868 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,094 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xc50948686d863a7e66dfdb0dd740ff12d2d5cc1b
- Sourcify/Blockscout for 0xb3e01f50c16a08658f8008f1711b5b8e7bc72301: verified, name InjectiveOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30102 only; owner() is 0xc50948686d863a7e66dfdb0dd740ff12d2d5cc1b.
- The optional DVN 0x771d10d0 has its own card: ccipdvnadapter-771d10d0-dvn-ccip-offramp.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum, including 0x771d10d0 (a CCIP adapter, optional); other pathways are outside this claim.
