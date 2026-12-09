---
id: mocatokenadapter-2b11834e-dvn-escrow
format: 2
title: 'MOCA lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2b11834ed1feaed4b4b3a86a6f571315e25a884d"
  name: "MocaTokenAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b11834ed1feaed4b4b3a86a6f571315e25a884d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcc29169da9063f893d7958e8c021e788446e7229"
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
- {id: inbound-limit, call: '0x2b11834ed1feaed4b4b3a86a6f571315e25a884d', fn: 'inboundLimits(uint32)(uint256)', args: [30184], is: 16800000000000000000000000, says: 'The daily inbound limit is 16.8 million MOCA for recipients outside the whitelist.', for: [what, notes]}
- id: adapter
  call: '0x2b11834ed1feaed4b4b3a86a6f571315e25a884d'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x2b11834ed1feaed4b4b3a86a6f571315e25a884d'
  fn: token()(address)
  is: '0xf944e35f95e819e752f3ccb5faf40957d311e8c5'
  says: the adapter's token is MOCA
  for:
  - what
  - evidence-1
- id: held
  call: '0xf944e35f95e819e752f3ccb5faf40957d311e8c5'
  fn: balanceOf(address)(uint256)
  args: ['0x2b11834ed1feaed4b4b3a86a6f571315e25a884d']
  is: 109810352945007782210691000
  says: the adapter holds 109,810,353 MOCA
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x2b11834ed1feaed4b4b3a86a6f571315e25a884d', 30184]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Base
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000002b11834ed1feaed4b4b3a86a6f571315e25a884d00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000013b00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Base requires 4 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x2b11834ed1feaed4b4b3a86a6f571315e25a884d']
  is: '0xcc29169da9063f893d7958e8c021e788446e7229'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a4fe5a5b", "call": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-c9ca319f", "source": "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-c9ca319f", "source": "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-c9ca319f", "call": "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8", "fn": "quorum()(uint64)", "is": 3, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-d56e4eab", "source": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "file": "contracts/uln/MultiSig.sol", "line": 65, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-d56e4eab", "source": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "file": "contracts/uln/VerifierNetwork.sol", "line": 140, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-d56e4eab", "call": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x2b11834ed1feaed4b4b3a86a6f571315e25a884d", "fn": "peers(uint32)(bytes32)", "args": [30184], "is": "0x0000000000000000000000002b11834ed1feaed4b4b3a86a6f571315e25a884d", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks establish four ECDSA DVNs; their quorum-authorized admin paths enable packet verification, and OFT credit releases escrow subject to the adapter's daily inbound limit."
  claims: "5a86c454d2183549fc73e2d7a24406b36f36eae5fe0e05d175d1a4101849711f"
related:
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-c9ca319f-dvn-ecdsa-signers
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 109,810,353 MOCA. Its Base pathway requires four ECDSA-based DVNs. A quantum attacker could forge their quorums to release tokens to an attacker-chosen recipient. Recipients outside the whitelist share a daily inbound limit of 16.8 million MOCA on this pathway.

## Evidence

- The [adapter](https://etherscan.io/address/0x2b11834ed1feaed4b4b3a86a6f571315e25a884d#readContract) is an OFT adapter for MOCA and holds 109,810,353 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 4 DVNs for messages from Base.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30184 (Base), the library 0xc02ab410 (default: false) requires 4 DVNs (0xa4fe5a5b, 0xa59ba433, 0xc9ca319f, 0xd56e4eab), 0 optional, 315 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xcc29169d can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 13,074 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xcc29169da9063f893d7958e8c021e788446e7229
- Sourcify/Blockscout for 0x2b11834ed1feaed4b4b3a86a6f571315e25a884d: verified, name MocaTokenAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30184 only; owner() is 0xcc29169da9063f893d7958e8c021e788446e7229.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named pathway, DVNs, peer and daily inbound limit; other pathways are outside this claim.
