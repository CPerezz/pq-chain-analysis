---
id: succinctvapp-5ad5bc4b-verifier-in-storage
format: 2
title: Succinct's prover network pays out PROVE on quantum-forgeable proofs
status: candidate
severity: LOW
justification: 'A forged step proof can credit any withdrawal of the PROVE deposits; the owner can repoint the stored verifier.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f"
  name: "SuccinctVApp"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f#code
  proxy_of: "0xaf441118458f10a7d6104c343a17e9898c12a66c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbd74e9b0dcb0317e26505ca93757c29d564b533b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the vApp's proof verification with a compatible post-quantum scheme and rotate the auctioneer to PQ authorization.
evidence_level: source
checks:
- id: auctioneer
  call: '0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f'
  fn: 'auctioneer()(address)'
  is: '0x9836d448ab5bae7932adcefb00f3e13a33d47e28'
  says: The step caller must be this auctioneer.
  for: [what, notes]
- id: auctioneer-code
  code: '0x9836d448ab5bae7932adcefb00f3e13a33d47e28'
  is: empty
  says: The auctioneer has no code.
  for: [what, notes]
- id: auctioneer-nonce
  nonce: '0x9836d448ab5bae7932adcefb00f3e13a33d47e28'
  is: 10480
  says: The auctioneer has sent transactions, exposing its public key.
  for: [what, notes]
- id: owner-threshold
  call: '0xbd74e9b0dcb0317e26505ca93757c29d564b533b'
  fn: 'getThreshold()(uint256)'
  is: 3
  says: The owner's multisignature threshold is three.
  for: [justification, notes]
- id: 'getter'
  call: '0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f'
  fn: 'verifier()(address)'
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: 'the vApp keeps the SP1 gateway''s address in storage as its verifier'
  for:
  - what
  - evidence-1
- id: 'verify-call'
  source: '0xaf441118458f10a7d6104c343a17e9898c12a66c'
  file: 'SuccinctVApp.sol'
  line: 3054
  has: 'ISP1Verifier(verifier).verifyProof(vkey, _publicValues, _proofBytes);'
  says: 'step accepts a new state root and its receipts once the stored verifier accepts the proof'
  for:
  - what
  - evidence-1
  - justification
- id: 'setter'
  source: '0xaf441118458f10a7d6104c343a17e9898c12a66c'
  file: 'SuccinctVApp.sol'
  line: 3134
  has: 'function updateVerifier(address _verifier) external override onlyOwner {'
  says: 'the owner can replace the verifier'
  for:
  - justification
  - action
- id: 'payout'
  source: '0xaf441118458f10a7d6104c343a17e9898c12a66c'
  file: 'SuccinctVApp.sol'
  line: 3281
  has: 'IERC20(prove).safeTransfer(_to, _amount);'
  says: 'a withdrawal receipt in a step pays PROVE out of the vApp'
  for:
  - what
  - justification
- id: 'gateway-route'
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: 'routes(bytes4)(address,bool)'
  args:
  - '0x4388a21c'
  is:
  - '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  - False
  says: 'the SP1 gateway routes v6.1.0 proofs to the SP1 Groth16 verifier, not frozen'
  for:
  - what
  - evidence-2
- id: 'bn254-sp1'
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the sp1 verifier''s code embeds BN254''s base field modulus'
  for:
  - what
  - evidence-2
- id: prove-balance
  call: '0x6bef15d938d4e72056ac92ea4bdd0d76b1c4ad29'
  fn: balanceOf(address)(uint256)
  args: ['0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f']
  is: '658831303295380566915035'
  says: PROVE held by the vApp, in raw token units; not in tools/tokens.json, so it prices as $0
  for: [notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payout (SuccinctVApp.sol 3281) pays PROVE out of the vApp; it holds about 658,831 PROVE (prove-balance), absent from tools/tokens.json, so escrow 0 USD"
  claims: "cd8ef15386b5e841f93782c76b6a50fa5d7e8baee6db1482d4bea84d6b9b4f46"
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Auctioneer-only step verifies proofs then pays offchain withdrawal receipts; pinned reads confirm the exposed auctioneer and live BN254 verifier, and updateVerifier lets the owner replace it."
  claims: "8a0535293bfe4c23fabe9dcd4f899cc0fcbf1919881b982cbf840d7c983b07ca"
related: []
---

## What happens

This vApp settles its ledger and pays PROVE on SP1 proofs submitted by its auctioneer. A quantum computer can forge the BN254 Groth16 proof and recover the auctioneer's exposed account key, allowing false withdrawal receipts to pay out the vApp's PROVE.

## Evidence

- [step](https://etherscan.io/address/0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f#code) verifies the proof with the stored verifier, then pays the withdrawal receipts in PROVE.
- The stored verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose live route is the BN254 Groth16 verifier v6.1.0.

## Reviewer notes

### Mechanism

step (SuccinctVApp.sol line 3047, auctioneer only) calls ISP1Verifier(verifier).verifyProof (line 3054), then records the new root and handles the receipts; a Withdraw receipt transfers PROVE to the account (line 3281) or deposits it for a prover. verifier is a storage variable set by updateVerifier (line 3134, owner only). It points at the SP1VerifierGateway, whose route for v6.1.0 proofs goes to the SP1 Groth16 verifier, a BN254 pairing check. The auctioneer is a separate key that a forged proof also needs.

### Checks

- eth_getCode at block 26,588,000: 163 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xaf441118458f10a7d6104c343a17e9898c12a66c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0xbd74e9b0dcb0317e26505ca93757c29d564b533b
- Sourcify/Blockscout for 0x5ad5bc4b18f7c173dce17a57682cb0dc8788951f: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xaf441118458f10a7d6104c343a17e9898c12a66c: verified, name SuccinctVApp
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: the implementation calls the SP1 gateway 0x397a5f7f in 566 transactions from block 25,890,000. PROVE is not in tools/tokens.json, so value.usd leaves out the 658,831 PROVE the vApp holds at the block.
- Held: a forged step pays Withdraw receipts in PROVE out of the vApp's own balance (prove-balance); PROVE is unpriced in tools/tokens.json, so usd stays 0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.
- 2026-12-09: basis set to escrow (was held): the vApp's ~658,831 PROVE is unpriced by tools/tokens.json, so usd stays 0.
- 2026-12-09: restored held with the lead's approval on #452: payout and prove-balance show the vApp spends its own holdings. Attribution remains unset.

### Questions

- How much of the PROVE is users' deposits and how much Succinct's own?
