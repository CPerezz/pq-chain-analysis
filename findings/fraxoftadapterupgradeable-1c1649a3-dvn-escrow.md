---
id: fraxoftadapterupgradeable-1c1649a3-dvn-escrow
format: 2
title: 'frxETH lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6"
  name: "FraxOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6#code
  proxy_of: "0xa9d8c167bf89be571a8c5125ae49fe2c0b3e58d5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x223a681fc5c5522c85c96157c0efa18cd6c5405c"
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
- {id: inbound-capacity, call: '0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6', fn: 'inboundRateLimitAvailable(uint32)(uint256)', args: [30255], is: 115792089237316195423570985008687907853269984665640564039457584007913129639935, says: 'The sampled pathway reports unlimited inbound capacity.', for: [what, notes]}
- id: adapter
  call: '0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6'
  fn: token()(address)
  is: '0x5e8422345238f34275888049021821e8e08caa1f'
  says: the adapter's token is frxETH
  for:
  - what
  - evidence-1
- id: held
  call: '0x5e8422345238f34275888049021821e8e08caa1f'
  fn: balanceOf(address)(uint256)
  args: ['0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6']
  is: 303692824000000000000
  says: the adapter holds 304 frxETH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6', 30255]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Fraxtal
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000001c1649a38f4a3c5a0c4a24070f688c525ab7d6e6000000000000000000000000000000000000000000000000000000000000762f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Fraxtal requires 5 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6']
  is: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38654142", "source": "0x38654142f5e672ae86a1b21523aafc765e6a1e08", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38654142", "source": "0x38654142f5e672ae86a1b21523aafc765e6a1e08", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38654142", "call": "0x38654142f5e672ae86a1b21523aafc765e6a1e08", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a4fe5a5b", "call": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6", "fn": "peers(uint32)(bytes32)", "args": [30255], "is": "0x0000000000000000000000009abfe1f8a999b0011ecd6116649aee8d575f5604", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-d6de-71bd-88f6-036867beba43, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned config requires five ECDSA DVNs; their quorumChangeAdmin and execute paths can attest forged packets, and the adapter's _credit transfers escrow; the delegate can reconfigure DVNs."
  claims: "ff498f885c095f7997c5b025000522fcea2053b899f6d5a2e2f01cb678425f45"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-38654142-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 304 frxETH on Ethereum and releases them when a transfer from another chain is verified. Its Fraxtal pathway requires 5 DVNs; 5 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6#readContract) is an OFT adapter for frxETH and holds 304 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 5 DVNs for messages from Fraxtal.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30255 (Fraxtal), the library 0xc02ab410 (default: false) requires 5 DVNs (0x38027580, 0x38654142, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433), 0 optional, 5 confirmations. 5 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xb1748c79 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,945 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xa9d8c167bf89be571a8c5125ae49fe2c0b3e58d5
- EIP-1967 admin slot at block 26,588,000: 0x223a681fc5c5522c85c96157c0efa18cd6c5405c
- Sourcify/Blockscout for 0x1c1649a38f4a3c5a0c4a24070f688c525ab7d6e6: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xa9d8c167bf89be571a8c5125ae49fe2c0b3e58d5: verified, name FraxOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30255 only; owner() is 0xb1748c79709f4ba2dd82834b8c82d4a505003f27.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named pathway, DVNs, peer and inbound capacity; other pathways are outside this claim.
