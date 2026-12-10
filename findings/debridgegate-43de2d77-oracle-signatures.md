---
id: debridgegate-43de2d77-oracle-signatures
format: 2
title: deBridge's gate pays out on oracle keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged oracle signatures release the gate's tokens; the fix is a new verifier the admin points the gate at.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x43de2d77bf8027e25dbd179b491e8d64f38398aa"
  name: "DeBridgeGate"
  project: debridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0x43de2d77bf8027e25dbd179b491e8d64f38398aa#code
  proxy_of: "0x797161bcc625155d2302251404ccb93c2632658e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe4427af3555cd9303d728c491364fadfdd7494fe"
value:
  usd: 129841
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a signature verifier for post-quantum oracle keys and have the admin point the gate at it.
evidence_level: source
checks:
- id: verifier
  call: '0x43de2d77bf8027e25dbd179b491e8d64f38398aa'
  fn: signatureVerifier()(address)
  is: '0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c'
  says: the gate checks claims with the signature verifier at 0x949b3b3c
  for:
  - what
  - evidence-1
- id: submit
  source: '0x797161bcc625155d2302251404ccb93c2632658e'
  file: DeBridgeGate.sol
  line: 358
  has: ISignatureVerifier(signatureVerifier).submit(deployId, _signatures, excessConfirmations);
  says: claim passes the oracles' signatures to the verifier
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0xfe7de3c1e1bd252c67667b56347cabfc6df08df4'
  file: contracts/transfers/SignatureVerifier.sol
  line: 75
  has: address oracle = ecrecover(_submissionId.getUnsignedMsg(), v, r, s);
  says: the verifier recovers each oracle signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: minconf
  call: '0x949b3b3c098348b879c9e4f15cecc8046d9c8a8c'
  fn: minConfirmations()(uint8)
  is: '8'
  says: a claim needs at least 8 oracle confirmations
  for:
  - what
- id: pay
  source: '0x797161bcc625155d2302251404ccb93c2632658e'
  file: DeBridgeGate.sol
  line: 952
  has: IERC20Upgradeable(_token).safeTransfer(_receiver, _amount);
  says: a claim of a token native to Ethereum transfers it to the receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: setter
  source: '0x797161bcc625155d2302251404ccb93c2632658e'
  file: DeBridgeGate.sol
  line: 476
  has: function setSignatureVerifier(address _verifier) external onlyAdmin {
  says: the admin can point the gate at another verifier
  for:
  - action
  - justification
  - evidence-3
- id: admin
  call: '0x43de2d77bf8027e25dbd179b491e8d64f38398aa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6bec1faf33183e1bc316984202ecc09d46ac92d5'
  is: 'true'
  says: 0x6bec1faf holds the admin role
  for:
  - evidence-3
  - notes
- id: sdk
  ref: https://github.com/debridge-finance/desdk/blob/ab7d59d45fb001696d7918e0928bb440c37d5b13/src/evm/context.ts
  says: deBridge's own SDK names this address as the default deBridge gate
  for:
  - project
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier, submit, ecdsa and minconf show claims pass on 8 ECDSA oracle confirmations; pay shows the transfer; setter and admin back the fix"
  claims: "7ba75c66cc543625857c54da426f91051489098ef9d1e233f5bfcf149648f2fb"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: claim passes oracle signatures to the verifier, which recovers each with ECDSA and needs 8 confirmations, the gate pays the receiver, and its admin can repoint the verifier; no other card covers this issue."
  claims: "fe340a92a69cbe255c9b707f5552e071507ae9d58f2fe7da5c3b76f92b11d91c"
related:
- signatureverifier-949b3b3c-oracle-signers
- debridgegate-43de2d77-sender-gas-limits
---

## What happens

deBridge's gate on Ethereum holds tokens locked for other chains and pays a claim once enough of deBridge's oracles have signed it with ECDSA. A quantum attacker who derives the keys of enough oracles can sign claims that pay out what the gate holds.

## Evidence

- claim hands the oracle signatures to the [verifier](https://etherscan.io/address/0xfe7de3c1e1bd252c67667b56347cabfc6df08df4#code), which recovers each with ECDSA and needs at least 8 confirmations.
- The [gate](https://etherscan.io/address/0x797161bcc625155d2302251404ccb93c2632658e#code) then transfers the claimed token to the receiver.
- The [admin](https://etherscan.io/address/0x6bec1faf33183e1bc316984202ecc09d46ac92d5) can point the gate at another verifier; the gate is also an upgradeable proxy.

## Reviewer notes

### Mechanism

claim(debridgeId, amount, chainIdFrom, receiver, nonce, signatures, autoParams) computes the submission id and calls _checkConfirmations, which calls SignatureVerifier.submit (proxy 0x949b3b3c): each 65-byte signature is recovered with ecrecover over the submission id, counted if the signer is a valid oracle, and the count must reach minConfirmations (8 at the block) or excessConfirmations for large amounts. _claim then mints deBridge tokens or, for a token native to Ethereum, transfers it to the receiver (_mintOrTransfer), or unwraps WETH. The oracle set is managed by the verifier's admin. The gate's admin role can replace signatureVerifier, and its ProxyAdmin can upgrade it.

### Checks

- eth_getCode at block 26,598,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x797161bcc625155d2302251404ccb93c2632658e
- EIP-1967 admin slot at block 26,598,000: 0xe4427af3555cd9303d728c491364fadfdd7494fe
- Sourcify/Blockscout for 0x43de2d77bf8027e25dbd179b491e8d64f38398aa: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x797161bcc625155d2302251404ccb93c2632658e: verified, name DeBridgeGate
- value at block 26,598,000: 1.44 ETH + 16 priced tokens = $129,841
- The verifier has its own card (oracle signers, same pattern); this card covers what the gate pays out on it. The PQ-18 card on this address is a separate issue.
- Value: the header's $129,841 counts ETH and priced tokens; deBridge tokens minted on other chains against it are not counted.
- Rated MEDIUM, not LOW: repointing the verifier needs a post-quantum verifier and oracle keys that do not exist yet (new code and several parties).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
