---
id: ccipdvnadapter-771d10d0-dvn-ccip-offramp
format: 2
title: 'LayerZero CCIP DVN adapter verifies packets CCIP committees approve with ECDSA'
status: candidate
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
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This LayerZero DVN takes its verdict from Chainlink CCIP: when the CCIP router delivers a message from its peer, it marks the packet verified. CCIP approves that message with committee signatures checked by ecrecover, so a quantum attacker with enough committee keys can verify fabricated packets.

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

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #403; proposed MEDIUM.
- 2026-12-09: corrected which adapters require this DVN and which list it as optional.

### Questions

- Can an OffRamp other than 0x408428bc, or another CCV, deliver to this adapter through the Router? The card names only the path seen in one delivery.
- Who holds the adapter's ADMIN_ROLE, and who operates it? contract.project is empty.
