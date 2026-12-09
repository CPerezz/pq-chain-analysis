---
id: usdclockreleaseoft-f43a70b2-dvn-escrow
format: 2
title: 'USDC lockbox trusts forgeable DVN signatures plus an operator attestation'
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf43a70b250a86003a952af7a7986ccc243b89d81"
  name: "USDCLockReleaseOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf43a70b250a86003a952af7a7986ccc243b89d81#code
  proxy_of: "0x2cbe85ff1f200dd204a45048e990f0f1fef33037"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa5b55bcbd44c4e67047cd4600865fb5d4cb110be"
value:
  usd: 7136564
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
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the adapter's token is USDC
  for:
  - what
  - evidence-1
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81']
  is: 7137540860652
  says: the adapter holds 7,137,541 USDC
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81', 30401]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30401
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000f43a70b250a86003a952af7a7986ccc243b89d8100000000000000000000000000000000000000000000000000000000000076c1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30401 needs 1 required DVN plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81']
  is: '0x43c42e363a5fc9ba71c5633ee455f232c718f084'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- id: interceptor
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: getInterceptor()(address)
  is: '0x1e926b33ac4e64ec8e91730434d04336fa32d889'
  says: a receive interceptor is configured
  for:
  - notes
- id: consume
  source: '0x2cbe85ff1f200dd204a45048e990f0f1fef33037'
  file: src/ofts/LockReleaseOFT.sol
  line: 134
  has: '_consumeReceiveProof('
  says: lzReceive asks the interceptor before crediting the transfer
  for:
  - notes
- id: attest
  source: '0x8d9c59e1148e52b4730deea1d46120ad4081e4d9'
  file: src/interceptors/OperatorReceiveProofInterceptor.sol
  line: 45
  has: 'function attestReceiveProof(bytes32 proofId) external onlyBridgeOperator {'
  says: a bridge operator attests each message's receive proof
  for:
  - notes
- id: proof-required
  source: '0x8d9c59e1148e52b4730deea1d46120ad4081e4d9'
  file: src/interceptors/OperatorReceiveProofInterceptor.sol
  line: 58
  has: 'require(s_attestedProofs.get(uint256(proofId)), MissingReceiveProof(proofId));'
  says: a transfer without an attested proof reverts
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #401 second-reading follow-ups (lockbox-token value, optional-DVN threshold, operator gate): every check re-read passes and each changed claim is backed."
  claims: "715493fd3e510ce0431fb1955b651b297d65b0a3cea3bcfdf95d1a7e478c4ed7"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 7,137,541 USDC and releases them on a verified cross-chain transfer. Its endpoint 30401 pathway needs 1 required DVN plus 1 of 2 optional DVNs; 1 of the required ones checks ECDSA signer keys. A bridge operator must also attest each transfer before it is paid.

## Evidence

- The [adapter](https://etherscan.io/address/0xf43a70b250a86003a952af7a7986ccc243b89d81#readContract) is an OFT adapter for USDC and holds 7,137,541 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 1 of 2 optional DVNs for messages from endpoint 30401.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30401 (endpoint 30401), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 1 DVNs (0x589dedbd) and 1 of 2 optional DVNs (0x38027580, 0xa59ba433), 20 confirmations. 1 of them have cards showing ECDSA signer quorums; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x43c42e36 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM. A second gate stands in the way: lzReceive (LockReleaseOFT.sol 120-147) calls _consumeReceiveProof (134), and the configured interceptor 0x1e926b33 (implementation 0x8d9c59e1) reverts unless a bridge operator has attested a proof for that exact message (attestReceiveProof, line 45; the check at line 58). So forged DVN signatures alone release nothing here, and the rating is held open.

### Checks

- eth_getCode at block 26,588,000: 752 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x2cbe85ff1f200dd204a45048e990f0f1fef33037
- EIP-1967 admin slot at block 26,588,000: 0xa5b55bcbd44c4e67047cd4600865fb5d4cb110be
- Sourcify/Blockscout for 0xf43a70b250a86003a952af7a7986ccc243b89d81: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x2cbe85ff1f200dd204a45048e990f0f1fef33037: verified, name USDCLockReleaseOFT
- value at block 26,588,000: 0.00 ETH + 1 priced token = $7,136,564
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDC.transfer in 2450 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30401 only; owner() is 0x43c42e363a5fc9ba71c5633ee455f232c718f084.
- Interceptor: getInterceptor() is 0x1e926b33, whose implementation slot holds 0x8d9c59e1 (OperatorReceiveProofInterceptor).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: rating withdrawn pending the operator gate, after a second reading on #401.

### Questions

- Other pathways (eids) may require other DVNs; only eid 30401 was read.
- Rating held: the bridge operator's per-message attestation (OperatorReceiveProofInterceptor) is a second gate. Who holds the bridge operator role, how it signs, and whether forging it is part of the same attack decide the rating; MEDIUM is not established.
