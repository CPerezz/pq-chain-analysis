---
id: contract-00000000-dvn-escrow
format: 2
title: 'GT lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0000000002e313605f10587d463115dd963d48f6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0000000002e313605f10587d463115dd963d48f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb3d63d9f54e89854bf7cb1aafe7c315ee36d414c"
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
  call: '0x0000000002e313605f10587d463115dd963d48f6'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x0000000002e313605f10587d463115dd963d48f6'
  fn: token()(address)
  is: '0xe66747a101bff2dba3697199dcce5b743b454759'
  says: the adapter's token is GT
  for:
  - what
  - evidence-1
- id: held
  call: '0xe66747a101bff2dba3697199dcce5b743b454759'
  fn: balanceOf(address)(uint256)
  args: ['0x0000000002e313605f10587d463115dd963d48f6']
  is: 94750160039000000000000
  says: the adapter holds 94,750 GT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x0000000002e313605f10587d463115dd963d48f6', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000000000000002e313605f10587d463115dd963d48f600000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4'
  says: the ULN config for Solana needs 1 required DVN plus 3 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x0000000002e313605f10587d463115dd963d48f6']
  is: '0xb3d63d9f54e89854bf7cb1aafe7c315ee36d414c'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-3a4636e9", "source": "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-3a4636e9", "source": "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-3a4636e9", "call": "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-58249a2e", "source": "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-58249a2e", "source": "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-58249a2e", "call": "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "lzreceive-fn", "selector": "0x0000000002e313605f10587d463115dd963d48f6", "fn": "lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)", "says": "The runtime code has the OApp lzReceive entry point the endpoint calls.", "for": ["what", "notes"]}
- {"id": "token-fn", "selector": "0x0000000002e313605f10587d463115dd963d48f6", "fn": "token()", "says": "The runtime code has the OFT token() getter.", "for": ["what", "evidence-1"]}
- {"id": "received", "logs": "0x0000000002e313605f10587d463115dd963d48f6", "topic": "0xefed6d3500546b29533b128a29e3a94d70788727f0507505ac12eaf2e578fd9c", "from": 26580001, "to": 26582000, "min": 1, "says": "The adapter emitted OFTReceived in blocks 26,580,001 to 26,582,000, so it paid out on inbound packets.", "for": ["what", "evidence-1", "notes"]}
- {"id": "receive-tx", "tx": "0x6776b74ef04d9f0c6725fc231242698e91a5e0c1aa1e02e48647aac4528e64dc", "ok": true, "says": "One of those receives succeeded.", "for": ["notes"]}
- {"id": "peer", "call": "0x0000000002e313605f10587d463115dd963d48f6", "fn": "peers(uint32)(bytes32)", "args": [30168], "is": "0xa58f73cc1514bdf824743f27abb697ff2461497bea6e56676873c5ee0910b9c4", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  claims: "e6bb3449181d8137e5ee2f0b536f0a7bd21117e4a89cb2cf13fd4545fc447ac7"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 94,750 GT and releases them on a verified cross-chain transfer. Its Solana pathway needs 1 required DVN plus 3 of 3 optional DVNs; 1 of the required ones checks ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x0000000002e313605f10587d463115dd963d48f6#readContract) is an OFT adapter for GT and holds 94,750 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 3 of 3 optional DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 3 of 3 optional DVNs (0x38027580, 0x3a4636e9, 0x58249a2e), 12 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xb3d63d9f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,172 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xb3d63d9f54e89854bf7cb1aafe7c315ee36d414c
- Sourcify/Blockscout for 0x0000000002e313605f10587d463115dd963d48f6: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30168 only; owner() is 0xb3d63d9f54e89854bf7cb1aafe7c315ee36d414c.
- The code is not verified: its runtime code has the lzReceive and token() selectors, and it emitted OFTReceived 2 times in blocks 26,580,001 to 26,582,000 (e.g. 0x6776b74e), so it releases tokens on inbound packets.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
