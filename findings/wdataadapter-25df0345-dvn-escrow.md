---
id: wdataadapter-25df0345-dvn-escrow
format: 2
title: 'NVDAon lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x25df0345d524c982d68f99187ab79cfc9fdef225"
  name: "WDATAAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25df0345d524c982d68f99187ab79cfc9fdef225#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8893335cb1d4638020c66a88c08726373f119169"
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
  call: '0x25df0345d524c982d68f99187ab79cfc9fdef225'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x25df0345d524c982d68f99187ab79cfc9fdef225'
  fn: token()(address)
  is: '0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee'
  says: the adapter's token is NVDAon
  for:
  - what
  - evidence-1
- id: held
  call: '0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee'
  fn: balanceOf(address)(uint256)
  args: ['0x25df0345d524c982d68f99187ab79cfc9fdef225']
  is: 1601184924000000000000
  says: the adapter holds 1,601 NVDAon
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x25df0345d524c982d68f99187ab79cfc9fdef225', 30465]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30465
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000025df0345d524c982d68f99187ab79cfc9fdef2250000000000000000000000000000000000000000000000000000000000007701'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4'
  says: the ULN config for endpoint 30465 needs 2 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x25df0345d524c982d68f99187ab79cfc9fdef225']
  is: '0x8893335cb1d4638020c66a88c08726373f119169'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-3a4636e9", "source": "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-3a4636e9", "source": "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-3a4636e9", "call": "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-58249a2e", "source": "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-58249a2e", "source": "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-58249a2e", "call": "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x25df0345d524c982d68f99187ab79cfc9fdef225", "fn": "peers(uint32)(bytes32)", "args": [30465], "is": "0x000000000000000000000000cc1b7bc3ddec73986c63e878c7c81e614d030a5d", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: node checks confirm the token escrow, receive lib 0xc02ab410 and the eid 30465 DVN set; each DVN recovers signers via ECDSA.tryRecover (MultiSig.sol)"
  claims: "637ed186a00f9edd86083ba47f850c8640bb39c1eaa576a1243d2adc0ea061e0"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,601 NVDAon and releases them on a verified cross-chain transfer. Its endpoint 30465 pathway needs 2 required DVNs plus 1 of 2 optional DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x25df0345d524c982d68f99187ab79cfc9fdef225#readContract) is an OFT adapter for NVDAon and holds 1,601 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 1 of 2 optional DVNs for messages from endpoint 30465.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30465 (endpoint 30465), the library 0xc02ab410 (default: false) requires 2 DVNs (0x38027580, 0x589dedbd) and 1 of 2 optional DVNs (0x3a4636e9, 0x58249a2e), 5 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x8893335c can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x8893335cb1d4638020c66a88c08726373f119169
- Sourcify/Blockscout for 0x25df0345d524c982d68f99187ab79cfc9fdef225: verified, name WDATAAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30465 only; owner() is 0x8893335cb1d4638020c66a88c08726373f119169.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
