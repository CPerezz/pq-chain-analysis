---
id: oadapterupgradeable-aef027f9-dvn-escrow
format: 2
title: 'USDT lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xaef027f94008430bf4fc27ffabb49ea6f1dd3414"
  name: "OAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaef027f94008430bf4fc27ffabb49ea6f1dd3414#code
  proxy_of: "0x1ab288f49e18884b3a5358f4079ca0f40b891d99"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa7d54c767364fff0e31199dd65f0a4243054ae52"
value:
  usd: 1490670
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
  call: '0xaef027f94008430bf4fc27ffabb49ea6f1dd3414'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xaef027f94008430bf4fc27ffabb49ea6f1dd3414'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the adapter's token is USDT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0xaef027f94008430bf4fc27ffabb49ea6f1dd3414']
  is: 1491573381984
  says: the adapter holds 1,491,573 USDT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xaef027f94008430bf4fc27ffabb49ea6f1dd3414', 30423]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30423
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000aef027f94008430bf4fc27ffabb49ea6f1dd341400000000000000000000000000000000000000000000000000000000000076d7'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005dc00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30423 requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xaef027f94008430bf4fc27ffabb49ea6f1dd3414']
  is: '0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-3b0531eb", "source": "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-3b0531eb", "source": "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-3b0531eb", "call": "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-f9d2c091", "source": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-f9d2c091", "source": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-f9d2c091", "call": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xaef027f94008430bf4fc27ffabb49ea6f1dd3414", "fn": "peers(uint32)(bytes32)", "args": [30423], "is": "0xe6a11eb6a514b5510d731e5ed9d8e9294bcaad3b4696fa5d45406d11560b5902", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks establish USDT escrow and three required DVNs; their ECDSA quorum/admin execution paths authorize packets whose recipient receives escrow through OFTAdapter._credit."
  claims: "65e954a1953069f6dc70b3230821eab5d9e67141d8375d6784d65ba70018eea6"
related:
- dvn-3b0531eb-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-f9d2c091-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 1,491,573 USDT on Ethereum. Its endpoint 30423 pathway requires three ECDSA-based DVNs. A quantum attacker could forge the signer quorum of each required DVN to approve a packet releasing escrow to an attacker-chosen recipient.

## Evidence

- The [adapter](https://etherscan.io/address/0xaef027f94008430bf4fc27ffabb49ea6f1dd3414#readContract) is an OFT adapter for USDT and holds 1,491,573 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from endpoint 30423.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30423 (endpoint 30423), the library 0xc02ab410 (default: false) requires 3 DVNs (0x3b0531eb, 0x589dedbd, 0xf9d2c091), 0 optional, 1500 confirmations. All three verify ECDSA signer quorums; forging each required quorum permits quorumChangeAdmin and signed execution to verify an attacker-chosen packet. The endpoint delegate 0x4dff9b5b can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x1ab288f49e18884b3a5358f4079ca0f40b891d99
- EIP-1967 admin slot at block 26,588,000: 0xa7d54c767364fff0e31199dd65f0a4243054ae52
- Sourcify/Blockscout for 0xaef027f94008430bf4fc27ffabb49ea6f1dd3414: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x1ab288f49e18884b3a5358f4079ca0f40b891d99: verified, name OAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 1 priced token = $1,490,670
- Config read for eid 30423 only; owner() is 0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum, including 0xf9d2c091; other pathways are outside this claim.
