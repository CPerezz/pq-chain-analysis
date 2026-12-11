---
id: dlnsource-ef4fb24a-validator-signatures
format: 2
title: deBridge DLN releases order deposits on forgeable validator signatures
status: candidate
severity: MEDIUM
justification: A forged validator quorum claims every open order's deposit; the fix is a new gate verifier the admin can set.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  name: "DlnSource"
  project: debridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0xef4fb24ad0916217251f553c0596f8edc630eb66#code
  proxy_of: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa7b88a746fa457578d5abd6234471f07d895f46b"
value:
  usd: 479470
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point DeBridgeGate at a post-quantum signature verifier, or upgrade this source contract to check claims itself.
evidence_level: source
checks:
- id: claim
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 456
  has: "function claimUnlock(bytes32 _orderId, address _beneficiary)"
  says: a solver claims an order's deposit with claimUnlock
  for: [what, evidence-1]
- id: callproxy
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 788
  has: "ICallProxy callProxy = ICallProxy(deBridgeGate.callProxy());"
  says: a claim must come through DeBridgeGate's call proxy
  for: [what, evidence-1, justification]
- id: pay
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 693
  has: "_safeTransferEthOrToken(giveTokenAddress, _beneficiary, amountToPay);"
  says: a claim transfers the order's deposit to the beneficiary
  for: [what, evidence-1, justification, whose]
- id: gate
  source: "0x797161bcc625155d2302251404ccb93c2632658e"
  file: contracts/transfers/DeBridgeGate.sol
  line: 581
  has: "ISignatureVerifier(signatureVerifier).submit("
  says: the gate confirms a claim with the submission's validator signatures
  for: [what, evidence-2]
- id: ecdsa
  source: "0xfe7de3c1e1bd252c67667b56347cabfc6df08df4"
  file: contracts/transfers/SignatureVerifier.sol
  line: 75
  has: "address oracle = ecrecover(_submissionId.getUnsignedMsg(), v, r, s);"
  says: each validator signature is recovered with ECDSA
  for: [what, evidence-2, justification]
- id: quorum
  call: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  fn: minConfirmations()(uint8)
  is: 8
  says: a claim needs at least eight validator confirmations
  for: [what, evidence-2]
- id: live
  call: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  fn: paused()(bool)
  is: false
  says: the source contract is not paused, so the claim path is live
  for: [what]
- id: gateaddr
  call: "0xef4fb24ad0916217251f553c0596f8edc630eb66"
  fn: deBridgeGate()(address)
  is: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  says: the source contract's gate is DeBridgeGate
  for: [what, evidence-2]
- id: callproxyaddr
  call: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  fn: callProxy()(address)
  is: "0x8a0c79f5532f3b2a16ad1e4282a5daf81928a824"
  says: the gate's call proxy is 0x8a0c79f5, the only caller claimUnlock accepts
  for: [what, evidence-1]
- id: verifier
  call: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  fn: signatureVerifier()(address)
  is: "0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c"
  says: the gate's signature verifier is 0x949b3b3c
  for: [what, evidence-2]
- id: setter
  source: "0x797161bcc625155d2302251404ccb93c2632658e"
  file: contracts/transfers/DeBridgeGate.sol
  line: 476
  has: "function setSignatureVerifier(address _verifier) external onlyAdmin {"
  says: the gate's admin can point it at another verifier
  for: [action, justification, evidence-3]
- id: project
  source: "0x2b426a0ac391490e88d15b304436e7a84df78611"
  file: contracts/DLN/DlnSource.sol
  line: 5
  has: "@debridge-finance/debridge-contracts-v1"
  says: the verified source imports deBridge's own contracts package
  for: [project]
sources:
- who: "skylenet:T-01a264d9-1e30-73d0-84a1-31f282f0f959"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

DlnSource holds makers' deposits for open cross-chain orders. A solver claims a deposit through DeBridgeGate's call proxy, and the gate pays only after at least eight deBridge validator signatures. A quantum computer that forges eight validator keys can claim every open order's deposit.

## Evidence

- [DlnSource](https://etherscan.io/address/0xef4fb24ad0916217251f553c0596f8edc630eb66#code) pays an order's deposit to the beneficiary in `claimUnlock`, only from DeBridgeGate's call proxy.
- [DeBridgeGate](https://etherscan.io/address/0x43de2d77bf8027e25dbd179b491e8d64f38398aa#code) confirms the claim with eight validator signatures, each recovered with ECDSA.
- The [gate](https://etherscan.io/address/0x43de2d77bf8027e25dbd179b491e8d64f38398aa#code)'s admin can point it at another verifier with `setSignatureVerifier`.

## Reviewer notes

### Mechanism

`claimUnlock` (line 456) calls `_onlyDlnDestinationAddress`, which requires the caller to be DeBridgeGate's call proxy and the native sender to be the destination contract (lines 788-795). `_claimUnlock` marks the order claimed and transfers the give token to the beneficiary (line 693). The gate's `claim` calls `_checkConfirmations`, which passes the submission's signatures to the verifier (line 581); the verifier recovers each with `ecrecover` (line 75) and requires eight confirmations. A forged set of eight validator keys therefore claims any open order to a chosen beneficiary.

### Checks

- Read at block 26,590,000: DlnSource is a proxy (impl 0x2b42…), not paused, value 8.77 ETH + 7 priced tokens ($479,470); gate impl 0x797161…, verifier 0x949b3b…, call proxy 0x8a0c79…, `minConfirmations` 8.
- The gate's card `debridgegate-43de2d77-oracle-signatures` covers the verifier; this card covers the deposits it releases.
- Value counts only ETH and priced tokens; order deposits in other tokens are not counted.

### History

- 2026-12-11: filed from the discover task #1883.
