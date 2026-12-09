---
id: superverseoftadapter-7217711a-dvn-escrow
format: 2
title: 'SUPER lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7217711a84b12d95c5bab6ab981d266456fbef56"
  name: "SuperVerseOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7217711a84b12d95c5bab6ab981d266456fbef56#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6"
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
  call: '0x7217711a84b12d95c5bab6ab981d266456fbef56'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x7217711a84b12d95c5bab6ab981d266456fbef56'
  fn: token()(address)
  is: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  says: the adapter's token is SUPER
  for:
  - what
  - evidence-1
- id: held
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args: ['0x7217711a84b12d95c5bab6ab981d266456fbef56']
  is: 4987316298056000000000000
  says: the adapter holds 4,987,316 SUPER
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x7217711a84b12d95c5bab6ab981d266456fbef56', 30106]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Avalanche
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000007217711a84b12d95c5bab6ab981d266456fbef56000000000000000000000000000000000000000000000000000000000000759a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Avalanche needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x7217711a84b12d95c5bab6ab981d266456fbef56']
  is: '0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ccip-771d10d0", "source": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "file": "contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol", "line": 96, "has": "if (msg.sender != address(router)) revert CCIPDVNAdapter_InvalidRouter(msg.sender);", "says": "The DVN is a CCIP adapter: it verifies a packet when the CCIP router delivers its peer's message, so it has no signer quorum of its own.", "for": ["what", "notes"]}
- {"id": "peer-771d10d0", "call": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "fn": "peers(uint64)(bytes)", "args": [6433500567565415381], "is": "0x000000000000000000000000d46270746acbca85dab8de1ce1d71c46c2f2994c", "says": "The CCIP adapter trusts a peer on Avalanche.", "for": ["what", "notes"]}
- {"id": "offramp-771d10d0", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [6433500567565415381, "0xd98e80c79a15e4dbaf4c40b6ccdf690fe619bfbb"], "is": true, "says": "The adapter's CCIP router accepts the EVM2EVMOffRamp 1.5.0 for Avalanche, which executes only messages its CommitStore 0xa9f9bf2b verifies.", "for": ["what", "notes"]}
- {"id": "ecdsa-771d10d0", "source": "0xa9f9bf2b643348c0884f2eba4f712e833da9a2b8", "file": "src/v0.8/ccip/ocr/OCR2Base.sol", "line": 256, "has": "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);", "says": "The CommitStore behind that off-ramp accepts commit reports signed by its OCR signers, checked with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "offramp12-771d10d0", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [6433500567565415381, "0x569940e02d4425eac61a7601632ec00d69f75c17"], "is": true, "says": "The router also accepts the EVM2EVMOffRamp 1.2.0 for Avalanche, which executes only messages its CommitStore 1.2.0 0x2aa101bf verifies.", "for": ["what", "notes"]}
- {"id": "ecdsa12-771d10d0", "source": "0x2aa101bf99caef7fc1355d4c493a1fe187a007ce", "file": "src/v0.8/ccip/ocr/OCR2Base.sol", "line": 253, "has": "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);", "says": "The 1.2.0 CommitStore accepts commit reports signed by its OCR signers, checked with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "offramp20-771d10d0", "call": "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "fn": "isOffRamp(uint64,address)(bool)", "args": [6433500567565415381, "0x408428bca0e24a25ac8baac1b70f64af257717c3"], "is": true, "says": "The router also accepts the OffRamp 2.0.0 for Avalanche, which executes a message once its CCVs verify it.", "for": ["what", "notes"]}
- {"id": "ccv20-771d10d0", "call": "0x408428bca0e24a25ac8baac1b70f64af257717c3", "data": "0xe9d68a8e000000000000000000000000000000000000000000000000594862ae1802b3d5", "is": "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a556c22b7f73a15963813a9a0fdba50f44fe5cf900000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000", "says": "For Avalanche the 2.0.0 off-ramp has one default CCV, resolver 0x2caafd3b, and no lane-mandated CCV; a v1 receiver gets the default.", "for": ["what", "notes"]}
- {"id": "resolver20-771d10d0", "call": "0x2caafd3b4cf606220580c885bd2b448fb93dc03b", "fn": "getInboundImplementation(bytes)(address)", "args": ["0xe9a05a20"], "is": "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f", "says": "The resolver's one inbound version maps to CommitteeVerifier 2.0.0 0x7bce1a32.", "for": ["what", "notes"]}
- {"id": "ecdsa20-771d10d0", "source": "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f", "file": "contracts/ccvs/components/SignatureQuorumValidator.sol", "line": 88, "has": "address signer = ecrecover(", "says": "The CommitteeVerifier checks its signer threshold with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "quorum20-771d10d0", "call": "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f", "data": "0x3a3d72b5000000000000000000000000000000000000000000000000594862ae1802b3d5", "is": "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec00000000000000000000000097e88b72e5d2bbe9bcf72deefa24376953b40eed000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac", "says": "For Avalanche the CommitteeVerifier needs 9 of 15 signers.", "for": ["what", "notes"]}
- {"id": "v1only-771d10d0", "source": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "file": "contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol", "line": 126, "has": "return interfaceId == type(IAny2EVMMessageReceiver).interfaceId || super.supportsInterface(interfaceId);", "says": "The adapter declares only the v1 CCIP receiver interface, so the 2.0.0 off-ramp applies its default CCVs to it.", "for": ["what", "notes"]}
- {"id": "admin-771d10d0", "source": "0x771d10d0c86e26ea8d3b778ad4d31b30533b9cbf", "file": "contracts/uln/dvn/adapters/CCIP/CCIPDVNAdapter.sol", "line": 55, "has": "function setRouter(address _router) external onlyRole(ADMIN_ROLE) {", "says": "An admin role can change the router the adapter trusts.", "for": ["what", "notes"]}
- {"id": "ecdsa-d56e4eab", "source": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "file": "contracts/uln/MultiSig.sol", "line": 65, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-d56e4eab", "source": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "file": "contracts/uln/VerifierNetwork.sol", "line": 140, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-d56e4eab", "call": "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x7217711a84b12d95c5bab6ab981d266456fbef56", "fn": "peers(uint32)(bytes32)", "args": [30106], "is": "0x00000000000000000000000009fa58228bb791ea355c90da1e4783452b9bd8c3", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: Node: adapter holds 4.99M SUPER; Avalanche needs 3 required DVNs: two ECDSA MultiSigs and a CCIP adapter whose CommitStore takes ECDSA OCR reports; no other card."
  claims: "8a5d2d1ac3a7b28783eff7f1ccb252c1f6332ca2ded2c4fe932ba96fa0d225b7"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: adapter holds 4.99M SUPER; ULN for eid 30106 decodes to 3 required DVNs (no optional); 0x589dedbd and 0xd56e4eab check ECDSA; delegate can reconfigure"
  claims: "7cf0d029ad77c06d84e13d65d31fac28a2ebbd31c88fca1d3cf04d62d77ad4a9"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- verifiernetwork-d56e4eab-dvn-ecdsa-signers
- ccipdvnadapter-771d10d0-dvn-ccip-offramp
---

## What happens

This LayerZero adapter holds 4,987,316 SUPER and releases them on a verified cross-chain transfer. Its Avalanche pathway needs 3 required DVNs; 2 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x7217711a84b12d95c5bab6ab981d266456fbef56#readContract) is an OFT adapter for SUPER and holds 4,987,316 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from Avalanche.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30106 (Avalanche), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x589dedbd, 0x771d10d0, 0xd56e4eab), 15 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x5ab3dc65 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 17,743 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6
- Sourcify/Blockscout for 0x7217711a84b12d95c5bab6ab981d266456fbef56: verified, name SuperVerseOFTAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the endpoint called lzReceive on it, and it called SUPER.transfer in 113 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30106 only; owner() is 0x5ab3dc65a9c5a3c478912da08b5f89a2f3f98dc6.
- The required DVN 0x771d10d0 has its own card: ccipdvnadapter-771d10d0-dvn-ccip-offramp.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum, including 0x771d10d0 (a CCIP adapter: all three off-ramps its router accepts for Avalanche rest on ECDSA signers); other pathways are outside this claim.
