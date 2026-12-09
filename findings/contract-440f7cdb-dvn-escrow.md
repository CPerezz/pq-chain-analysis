---
id: contract-440f7cdb-dvn-escrow
format: 2
title: 'SHIB lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x440f7cdb5ea24c4eda4e509803219705ce02513d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x440f7cdb5ea24c4eda4e509803219705ce02513d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf"
value:
  usd: 87726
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
  call: '0x440f7cdb5ea24c4eda4e509803219705ce02513d'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x440f7cdb5ea24c4eda4e509803219705ce02513d'
  fn: token()(address)
  is: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  says: the adapter's token is SHIB
  for:
  - what
  - evidence-1
- id: held
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args: ['0x440f7cdb5ea24c4eda4e509803219705ce02513d']
  is: 26487173875964200000000000000
  says: the adapter holds 26,487,173,876 SHIB
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x440f7cdb5ea24c4eda4e509803219705ce02513d', 30168]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Solana
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000440f7cdb5ea24c4eda4e509803219705ce02513d00000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Solana needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x440f7cdb5ea24c4eda4e509803219705ce02513d']
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a4fe5a5b", "call": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "lzreceive-fn", "selector": "0x440f7cdb5ea24c4eda4e509803219705ce02513d", "fn": "lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)", "says": "The runtime code has the OApp lzReceive entry point the endpoint calls.", "for": ["what", "notes"]}
- {"id": "token-fn", "selector": "0x440f7cdb5ea24c4eda4e509803219705ce02513d", "fn": "token()", "says": "The runtime code has the OFT token() getter.", "for": ["what", "evidence-1"]}
- {"id": "received", "logs": "0x440f7cdb5ea24c4eda4e509803219705ce02513d", "topic": "0xefed6d3500546b29533b128a29e3a94d70788727f0507505ac12eaf2e578fd9c", "from": 26580001, "to": 26582000, "min": 1, "says": "The adapter emitted OFTReceived in blocks 26,580,001 to 26,582,000, so it paid out on inbound packets.", "for": ["what", "evidence-1", "notes"]}
- {"id": "receive-tx", "tx": "0x8051b29cba1a275c9c9e7655a3dd353d7a6cfefa23ab570d776fc1b9e83e9351", "ok": true, "says": "One of those receives succeeded.", "for": ["notes"]}
- {"id": "peer", "call": "0x440f7cdb5ea24c4eda4e509803219705ce02513d", "fn": "peers(uint32)(bytes32)", "args": [30168], "is": "0x063f1c87f60535cd496ade2641b6c8851ef3da282054048f7597c02339497061", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  claims: "2e31091edf6329d3c12121de034e4599bb16827eda3d899d5ba1e275067b11f4"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 26,487,173,876 SHIB and releases them on a verified cross-chain transfer. Its Solana pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x440f7cdb5ea24c4eda4e509803219705ce02513d#readContract) is an OFT adapter for SHIB and holds 26,487,173,876 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Solana.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30168 (Solana), the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 32 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x23fea551 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf
- Sourcify/Blockscout for 0x440f7cdb5ea24c4eda4e509803219705ce02513d: not verified
- value at block 26,588,000: 0.00 ETH + 1 priced token = $87,726
- Config read for eid 30168 only; owner() is 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf.
- The code is not verified: its runtime code has the lzReceive and token() selectors, and it emitted OFTReceived 3 times in blocks 26,580,001 to 26,582,000 (e.g. 0x8051b29c), so it releases tokens on inbound packets.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
