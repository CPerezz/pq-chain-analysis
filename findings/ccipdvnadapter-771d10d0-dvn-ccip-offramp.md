---
id: ccipdvnadapter-771d10d0-dvn-ccip-offramp
format: 2
title: 'LayerZero CCIP DVN adapter verifies packets CCIP committees approve with ECDSA'
status: confirmed
severity: MEDIUM
justification: 'Forged CCIP committee signatures verify fake packets. MEDIUM: the adapter admin or CCIP can switch, no protocol change'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf"
  name: "CCIPDVNAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 354
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Verify packets through a post-quantum DVN, or point this adapter at a CCIP route whose verifiers are post-quantum.'
evidence_level: source
checks:
- id: router-gate
  source: '0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf'
  file: contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol
  line: 96
  has: 'if (msg.sender != address(router)) revert CCIPDVNAdapter_InvalidRouter(msg.sender);'
  says: ccipReceive accepts only the CCIP router
  for:
  - what
  - evidence-1
- id: peer
  source: '0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf'
  file: contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol
  line: 98
  has: '_assertPeer(_message.sourceChainSelector, _message.sender);'
  says: the message must come from the adapter's peer on the source chain
  for:
  - what
- id: verify
  source: '0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf'
  file: contracts/uln/dvn/adapters/DVNAdapterBase.sol
  line: 86
  has: 'IReceiveUln(receiveLib).verify(packetHeader, payloadHash, MAX_CONFIRMATIONS);'
  says: the delivered message is passed on as this DVN's verification
  for:
  - what
  - evidence-1
- id: router
  call: '0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf'
  fn: router()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the adapter trusts the CCIP Router 0x80226fc0
  for:
  - what
  - notes
- id: set-router
  source: '0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf'
  file: contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol
  line: 55
  has: 'function setRouter(address _router) external onlyRole(ADMIN_ROLE) {'
  says: an admin can point the adapter at another router
  for:
  - justification
  - action
- id: live
  tx: '0xa25d37ed4cbe77ed159c211e01d01b9fe563437d17aa4ff14f46fd84bbb0cbf8'
  to: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  ok: true
  says: a CCIP OffRamp execution that delivered a message to this adapter succeeded
  for:
  - evidence-2
  - notes
- id: verifier-ecrecover
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/components/SignatureQuorumValidator.sol
  line: 88
  has: 'address signer = ecrecover('
  says: the CommitteeVerifier that approved that message recovers each committee signer with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: verifier-version
  source: '0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'
  file: contracts/ccvs/CommitteeVerifier.sol
  line: 42
  has: 'string public constant override typeAndVersion = "CommitteeVerifier 2.0.0";'
  says: the verifier is CCIP's CommitteeVerifier 2.0.0
  for:
  - evidence-2
  - notes
- {"id": "route-gate", "source": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "file": "src/v0.8/ccip/Router.sol", "line": 161, "has": "if (!isOffRamp(message.sourceChainSelector, msg.sender)) revert OnlyOffRamp();", "says": "the router delivers only messages from OffRamps registered for the source chain", "for": ["what", "notes"]}
- {"id": "peer-avax", "call": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "fn": "peers(uint64)(bytes)", "args": [6433500567565415381], "is": "0x000000000000000000000000d46270746acbca85dab8de1ce1d71c46c2f2994c", "says": "the adapter has a peer on chain selector 6433500567565415381 (Avalanche)", "for": ["notes"]}
- {"id": "peer-bsc", "call": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "fn": "peers(uint64)(bytes)", "args": [11344663589394136015], "is": "0x00000000000000000000000053561bcfe6b3f23bc72e5b9919c12322729942e8", "says": "the adapter has a peer on chain selector 11344663589394136015 (BNB Chain)", "for": ["notes"]}
- {"id": "ramp-v2-avax", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [6433500567565415381, "0x408428bca0e24a25ac8baac1b70f64af257717c3"], "is": true, "says": "OffRamp 2.0.0 0x408428bc is registered for Avalanche", "for": ["notes"]}
- {"id": "ramp-v2-bsc", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [11344663589394136015, "0x408428bca0e24a25ac8baac1b70f64af257717c3"], "is": true, "says": "OffRamp 2.0.0 0x408428bc is registered for BNB Chain", "for": ["notes"]}
- {"id": "ramp-569940e0", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [6433500567565415381, "0x569940e02d4425eac61a7601632ec00d69f75c17"], "is": true, "says": "EVM2EVMOffRamp 569940e0 is also registered for chain selector 6433500567565415381", "for": ["what", "notes"]}
- {"id": "store-569940e0", "call": "0x569940e02d4425eac61a7601632ec00d69f75c17", "fn": "getStaticConfig()(address)", "is": "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce", "says": "it executes messages committed to CommitStore 2aa101bf", "for": ["what", "notes"]}
- {"id": "ocr-2aa101bf", "source": "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce", "file": "src/v0.8/ccip/ocr/OCR2Base.sol", "line": 253, "has": "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);", "says": "CommitStore 2aa101bf recovers its commit signers with ecrecover", "for": ["what", "justification", "notes"]}
- {"id": "ramp-d98e80c7", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [6433500567565415381, "0xd98e80c79a15e4dbaf4c40b6ccdf690fe619bfbb"], "is": true, "says": "EVM2EVMOffRamp d98e80c7 is also registered for chain selector 6433500567565415381", "for": ["what", "notes"]}
- {"id": "store-d98e80c7", "call": "0xd98e80c79a15e4dbaf4c40b6ccdf690fe619bfbb", "fn": "getStaticConfig()(address)", "is": "0xa9f9bf2b643348c0884f2eba4f712e833da9a2b8", "says": "it executes messages committed to CommitStore a9f9bf2b", "for": ["what", "notes"]}
- {"id": "ocr-a9f9bf2b", "source": "0xa9f9bf2b643348c0884f2eba4f712e833da9a2b8", "file": "src/v0.8/ccip/ocr/OCR2Base.sol", "line": 256, "has": "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);", "says": "CommitStore a9f9bf2b recovers its commit signers with ecrecover", "for": ["what", "justification", "notes"]}
- {"id": "ramp-7afe7088", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [11344663589394136015, "0x7afe7088aff57173565f4b034167643aa8b9171c"], "is": true, "says": "EVM2EVMOffRamp 7afe7088 is also registered for chain selector 11344663589394136015", "for": ["what", "notes"]}
- {"id": "store-7afe7088", "call": "0x7afe7088aff57173565f4b034167643aa8b9171c", "fn": "getStaticConfig()(address)", "is": "0x87c55d48df6ef7b08153ab079e76bfecbb793d75", "says": "it executes messages committed to CommitStore 87c55d48", "for": ["what", "notes"]}
- {"id": "ocr-87c55d48", "source": "0x87c55d48df6ef7b08153ab079e76bfecbb793d75", "file": "src/v0.8/ccip/ocr/OCR2Base.sol", "line": 253, "has": "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);", "says": "CommitStore 87c55d48 recovers its commit signers with ecrecover", "for": ["what", "justification", "notes"]}
- {"id": "ramp-66d84fed", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [11344663589394136015, "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12"], "is": true, "says": "EVM2EVMOffRamp 66d84fed is also registered for chain selector 11344663589394136015", "for": ["what", "notes"]}
- {"id": "store-66d84fed", "call": "0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12", "fn": "getStaticConfig()(address)", "is": "0x9b9ec8e26955c034828bbd78e22ab258d983dcdb", "says": "it executes messages committed to CommitStore 9b9ec8e2", "for": ["what", "notes"]}
- {"id": "ocr-9b9ec8e2", "source": "0x9b9ec8e26955c034828bbd78e22ab258d983dcdb", "file": "src/v0.8/ccip/ocr/OCR2Base.sol", "line": 256, "has": "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);", "says": "CommitStore 9b9ec8e2 recovers its commit signers with ecrecover", "for": ["what", "justification", "notes"]}
- {"id": "router-owner", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "owner()(address)", "is": "0x44835bbba9d40deda9b64858095ecfb2693c9449", "says": "the CCIP Router has an owner", "for": ["justification", "notes"]}
- {"id": "ramp-updates", "source": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "file": "src/v0.8/ccip/Router.sol", "lines": [237, 241], "has": "  ) external onlyOwner {", "says": "only the router owner adds or removes OffRamps", "for": ["justification", "notes"]}
- {"id": "adapter-admin", "call": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x9f403140bc0574d7d36ea472b82daa1bbd4ef327"], "is": true, "says": "the deployer 0x9f403140 holds ADMIN_ROLE", "for": ["justification", "notes"]}
- {"id": "receive-lib-avax", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x7217711a84b12d95c5bab6ab981d266456fbef56", 30106], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "the receive library for that OApp and eid is ReceiveUln302 0xc02ab410", "for": ["what", "notes"]}
- {"id": "uln-avax", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa90000000000000000000000007217711a84b12d95c5bab6ab981d266456fbef56000000000000000000000000000000000000000000000000000000000000759a", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000", "says": "ReceiveUln302 getUlnConfig for 0x7217711a and eid 30106 requires this adapter with 0x589dedbd and 0xd56e4eab", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: ccipReceive accepts only the router (CCIPDVNAdapter.sol:96) and calls ReceiveUln302.verify (DVNAdapterBase.sol:86); the OffRamps registered for its routes check signers with ecrecover"
  claims: "af19696afabe510ed552dc44b5dc8d823b1663f1ca24c46fdf1ddb821b037e3c"
related:
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This LayerZero DVN takes its verdict from Chainlink CCIP: a message the CCIP router delivers from its peer marks the packet verified. Each OffRamp the router accepts uses CCIP committee signatures checked by ecrecover, so a quantum attacker with enough committee keys can verify fabricated packets.

## Evidence

- [ccipReceive](https://etherscan.io/address/0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf#code) accepts only the router and passes the message to ReceiveUln302.verify.
- In [this delivery](https://etherscan.io/tx/0xa25d37ed4cbe77ed159c211e01d01b9fe563437d17aa4ff14f46fd84bbb0cbf8) the [CommitteeVerifier](https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code) approved the message with ecrecover.

## Reviewer notes

### Mechanism

ccipReceive (CCIPDVNAdapter.sol lines 95-101) requires msg.sender == router (0x80226fc0, the CCIP Router), checks the source chain's peer, and calls _decodeAndVerify (DVNAdapterBase.sol lines 83-87), which calls ReceiveUln302.verify with the packet header and payload hash. So whatever the router delivers counts as this DVN's verification. In tx 0xa25d37ed (block 26,585,963) the OffRamp 0x408428bc asked CommitteeVerifier 0x7bce1a32 (verifyMessage) before routing the message through the Router to this adapter, which called ReceiveUln 0xc02ab410. The verifier's SignatureQuorumValidator recovers each committee signature with ecrecover (line 88). An admin can repoint the router (setRouter, line 55), and CCIP's owners can change verifiers, so the fix needs no protocol change: MEDIUM, like the OffRamp card.

### Checks

- eth_getCode at block 26,588,000: 16,168 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf: verified, name CCIPDVNAdapter
- value at block 26,588,000: 0.25 ETH + 0 priced tokens = $354
- Found from the receive configs of the OFT adapters filed for issue #402: required by 0x7217711a (eid 30106); one of four optional DVNs, two needed, for 0xb3e01f50 (eid 30102) and one of three, two needed, for 0xb1f0cc7a (eid 30102).
- Call path of tx 0xa25d37ed read from XATU traces: OffRamp 0x408428bc -> CommitteeVerifier 0x7bce1a32 (0x89e364c7) -> Router 0x80226fc0 (0x3cf97983) -> this adapter (0x85572ffb) -> ReceiveUln 0xc02ab410 (0x0223536e).
- The $354 held is fee ETH for the operator; the funds at risk sit in the OApps that use this DVN.

- Second reading: the Router also lists EVM2EVMOffRamp 1.2.0 and 1.5.0 for both peer chains; each executes roots from a CommitStore whose OCR report signers are recovered with ecrecover, so every delivery path rests on ECDSA committees. Adding or removing OffRamps is the Router owner's (0x44835bbb). ADMIN_ROLE is held by the deployer 0x9f403140, an account without code; the team stays not established. 0x7217711a (eid 30106) requires this adapter.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: corrected which adapters require this DVN and which list it as optional.
- 2026-12-09: second reading: ccipReceive router gate and peer check, the verify call, every OffRamp the Router registers for both peer chains (OffRamp 2.0.0 with CommitteeVerifier ECDSA quorums, EVM2EVMOffRamp 1.2/1.5 with OCR2 ECDSA CommitStores), the admin and the config of 0x7217711a; rated MEDIUM at step 3 (CCIP must deploy post-quantum verification or OApps move to another DVN).
