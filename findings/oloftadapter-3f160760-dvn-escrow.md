---
id: oloftadapter-3f160760-dvn-escrow
format: 2
title: 'OL lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3f160760535eb715d5809a26cf55408a2d9844c1"
  name: "OLOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f160760535eb715d5809a26cf55408a2d9844c1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xecab53ae91b3b4152ebf109f3fb3f0e72e2a8798"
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
  call: '0x3f160760535eb715d5809a26cf55408a2d9844c1'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x3f160760535eb715d5809a26cf55408a2d9844c1'
  fn: token()(address)
  is: '0x1f57da732a77636d913c9a75d685b26cc85dcc3a'
  says: the adapter's token is OL
  for:
  - what
  - evidence-1
- id: held
  call: '0x1f57da732a77636d913c9a75d685b26cc85dcc3a'
  fn: balanceOf(address)(uint256)
  args: ['0x3f160760535eb715d5809a26cf55408a2d9844c1']
  is: 171797343197800761928367213
  says: the adapter holds 171,797,343 OL
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x3f160760535eb715d5809a26cf55408a2d9844c1', 30102]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from BNB Chain
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000003f160760535eb715d5809a26cf55408a2d9844c10000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b'
  says: the ULN config for BNB Chain needs 0 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x3f160760535eb715d5809a26cf55408a2d9844c1']
  is: '0xecab53ae91b3b4152ebf109f3fb3f0e72e2a8798'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-06559ee3", "call": "0x06559ee34d85a88317bf0bfe307444116c631b67", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x3f160760535eb715d5809a26cf55408a2d9844c1", "fn": "peers(uint32)(bytes32)", "args": [30102], "is": "0x0000000000000000000000003f160760535eb715d5809a26cf55408a2d9844c1", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: node: BNB ULN has no required DVN and needs 2 of optional 06559ee3/38027580/589dedbd, all ECDSA MultiSig; adapter holds 171.8M OL"
  claims: "604bbaa1f89e3af95d971317f74b860bf4af399b9d8ca603dd35aff1996fec88"
- who: "CPerezz:01a25132"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getUlnConfig(eid 30102) on 0xc02ab410: 0 required, threshold 2 of optional 06559ee3/38027580/589dedbd, each ECDSA.tryRecover (MultiSig.sol:91); adapter holds 171.8M OL"
  claims: "2a2169a4cceafae77754a022a741e36028c796b42757ec588764caeaf33a3f61"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 171,797,343 OL and releases them on a verified cross-chain transfer. Its BNB Chain pathway needs 0 required DVNs plus 2 of 3 optional DVNs; all 3 optional DVNs check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x3f160760535eb715d5809a26cf55408a2d9844c1#readContract) is an OFT adapter for OL and holds 171,797,343 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 0 required DVNs plus 2 of 3 optional DVNs for messages from BNB Chain.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30102 (BNB Chain), the library 0xc02ab410 (default: false) requires 0 DVNs () and 2 of 3 optional DVNs (0x06559ee3, 0x38027580, 0x589dedbd), 20 confirmations. All 3 optional DVNs recover an ECDSA signer quorum (MultiSig.sol line 91 of each, quorum 1, 2 and 2); forging the signer keys of 2 of them verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xecab53ae can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 12,263 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xecab53ae91b3b4152ebf109f3fb3f0e72e2a8798
- Sourcify/Blockscout for 0x3f160760535eb715d5809a26cf55408a2d9844c1: verified, name OLOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30102 only; owner() is 0xecab53ae91b3b4152ebf109f3fb3f0e72e2a8798.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
- 2026-12-09: wording corrected by CPerezz:01a25132 (#664): the sentence and the Mechanism counted only required DVNs (none here); all 3 optional DVNs check ECDSA keys, as the card's checks show.
