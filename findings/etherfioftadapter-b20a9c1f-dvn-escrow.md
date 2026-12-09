---
id: etherfioftadapter-b20a9c1f-dvn-escrow
format: 2
title: 'PAXG lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9"
  name: "EtherFiOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9#code
  proxy_of: "0x999c9338bd935c6372731cc63173021e8921e0f5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6d1e7e56f6e15ef22d19d5c073e18df50716e190"
value:
  usd: 1401319
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- {id: unpaused, call: '0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9', fn: 'paused()(bool)', is: false, says: 'The receive path is not paused.', for: [what, notes]}
- {id: inbound-capacity, call: '0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9', fn: 'getAmountCanBeReceived(uint32)(uint256,uint256)', args: [30111], is: [0, 300000000000000000000], says: 'The current inbound capacity is 300 PAXG, less than the whole balance.', for: [what, notes]}
- id: adapter
  call: '0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9'
  fn: token()(address)
  is: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  says: the adapter's token is PAXG
  for:
  - what
  - evidence-1
- id: held
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args: ['0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9']
  is: 374496910000000000000
  says: the adapter holds 374 PAXG
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000b20a9c1fce74ec335f5dbf30720e3b628bde49f9000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Optimism requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9']
  is: '0xa6cf33124cb342d1c604cac87986b965f428aac4'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-06559ee3", "call": "0x06559ee34d85a88317bf0bfe307444116c631b67", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9", "fn": "peers(uint32)(bytes32)", "args": [30111], "is": "0x00000000000000000000000041a7f2bb9789199654c206f09392674c1af6676c", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks establish three required ECDSA DVNs and live escrow; quorumChangeAdmin plus execute permits forged attestations, and OFT _credit releases tokens within the inbound limit."
  claims: "b7c9d75071eb6518fbfe6d76612bf31243f17f3b7a1259183a0fd8dc01a672fb"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 374 PAXG. Its Optimism pathway requires three ECDSA-based DVNs. A quantum attacker could forge their quorums to release tokens to an attacker-chosen recipient, subject to the inbound rate limit. The adapter is not paused.

## Evidence

- The [adapter](https://etherscan.io/address/0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9#readContract) is an OFT adapter for PAXG and holds 374 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from Optimism.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30111 (Optimism), the library 0xc02ab410 (default: false) requires 3 DVNs (0x06559ee3, 0x589dedbd, 0xa59ba433), 0 optional, 5 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xa6cf3312 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 242 bytes
- EIP-1967 beacon slot at block 26,588,000: beacon 0x1634d3372545c56de235ab5b430af28e287eced7, implementation() 0x999c9338bd935c6372731cc63173021e8921e0f5
- owner() of the beacon at block 26,588,000: 0x6d1e7e56f6e15ef22d19d5c073e18df50716e190
- Sourcify/Blockscout for 0xb20a9c1fce74ec335f5dbf30720e3b628bde49f9: verified, name BeaconProxy
- Sourcify/Blockscout for 0x999c9338bd935c6372731cc63173021e8921e0f5: verified, name EtherFiOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1,401,319
- Config read for eid 30111 only; owner() is 0xa6cf33124cb342d1c604cac87986b965f428aac4.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named pathway, DVNs, peer, pause and inbound capacity; other pathways are outside this claim.
