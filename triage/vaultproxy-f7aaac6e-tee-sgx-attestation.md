---
id: vaultproxy-f7aaac6e-tee-sgx-attestation
format: 2
title: "Diffuse lending vault trusts Intel SGX quotes signed with P-256"
status: candidate
severity: LOW
justification: "The quote only backs oracle and liquidator calls, and the curator timelock can replace the attestation contract. LOW"
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  name: "VaultProxy"
  project: diffuse
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937#code
  proxy_of:
  copies: 1
  family:
  upgradeable: config-only
  admin: "0x87555c010f5137141ca13b42855d90a108887005"
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the SGX attestation with a post-quantum check through setAttestationContract, or stop relying on it."
evidence_level: source
checks:
- id: facet
  bytecode: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  has: "e9393beb9dc21959be859e14fb7b4b1071fb94a1"
  says: 'The vault''s runtime code embeds the borrow facet it delegates borrower calls to.'
  for:
  - what
  - evidence-1
- id: liqfacet
  bytecode: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  has: "afb922cee2691d3697d86344f96b6a48b4cb2d24"
  says: 'The vault''s runtime code embeds the liquidation facet.'
  for:
  - what
  - evidence-2
- id: basefacet
  bytecode: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  has: "38866469197ff68854404a7be8c52e6acd63bee2"
  says: 'The vault''s runtime code embeds the base facet that holds its settings.'
  for:
  - upgradeable
  - notes
- id: activate
  source: "0xe9393beb9dc21959be859e14fb7b4b1071fb94a1"
  file: src/facets/BorrowFacet.sol
  line: 98
  has: 'external payable onlyOracle whenNotPaused nonReentrant'
  says: 'sgxActivateBorrowerPosition can only be called by the vault''s oracle.'
  for:
  - justification
  - notes
- id: attest
  source: "0xe9393beb9dc21959be859e14fb7b4b1071fb94a1"
  file: src/libs/BorrowLogicLib.sol
  line: 469
  has: 'BaseStorageLib.getAttestationContract().verifyAndAttestOnChain{value: msg.value}(proof);'
  says: 'validateProof passes the SGX quote to the vault''s attestation contract.'
  for:
  - what
  - evidence-1
- id: enclave
  source: "0xe9393beb9dc21959be859e14fb7b4b1071fb94a1"
  file: src/libs/BorrowLogicLib.sol
  line: 486
  has: 'if (mrEnclaveExpected != mrEnclave) {'
  says: 'The quote must come from the enclave measurement the vault expects.'
  for:
  - what
  - notes
- id: payload
  source: "0xe9393beb9dc21959be859e14fb7b4b1071fb94a1"
  file: src/libs/BorrowLogicLib.sol
  line: 342
  has: 'hashPayload == hashCalculatedPayload'
  says: 'The quoted payload must equal the hash of the liquidation price the oracle submits.'
  for:
  - what
- id: liquidate
  source: "0xafb922cee2691d3697d86344f96b6a48b4cb2d24"
  file: src/facets/LiquidationFacet.sol
  line: 117
  has: 'BorrowLogicLib.validateLiquidation(blocks, positionData, proof);'
  says: 'liquidate checks the same kind of SGX quote over the positions it liquidates.'
  for:
  - evidence-2
  - what
- id: liquidator
  source: "0xafb922cee2691d3697d86344f96b6a48b4cb2d24"
  file: src/facets/LiquidationFacet.sol
  line: 108
  has: 'onlyLiquidator'
  says: 'liquidate can only be called by the vault''s liquidator.'
  for:
  - justification
  - notes
- id: attaddr
  call: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  fn: getAttestationContract()(address)
  is: "0x95175096a9b74165be0ac84260cc14fc1c0ef5ff"
  says: 'The vault checks quotes with Automata''s DCAP attestation contract.'
  for:
  - evidence-1
  - what
- id: p256
  source: "0x816ada3b63f3c643fb04152ea32b58db89aadd89"
  file: contracts/bases/QuoteVerifierBase.sol
  line: 115
  has: 'P256Verifier.ecdsaVerify(sha256(signedAttestationData), attestationSignature, attestationKey);'
  says: 'Automata''s quote verifier accepts a quote on a P-256 ECDSA signature.'
  for:
  - evidence-3
  - what
- id: setter
  source: "0x38866469197ff68854404a7be8c52e6acd63bee2"
  file: src/facets/BaseFacet.sol
  line: 229
  has: 'function setAttestationContract(IAutomataDcapAttestationFee attestationContract) external onlyCuratorTimelock {'
  says: 'The curator timelock can replace the attestation contract.'
  for:
  - action
  - justification
  - upgradeable
  - admin
- id: timelock
  call: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  fn: getCuratorTimelock()(address)
  is: "0x87555c010f5137141ca13b42855d90a108887005"
  says: 'The vault''s curator timelock.'
  for:
  - admin
  - action
- id: project
  source: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  file: src/Common.sol
  line: 1
  has: 'Copyright 2025 Diffuse.'
  says: 'The vault''s verified source is Diffuse''s.'
  for:
  - project
- id: asset
  call: "0xf7aaac6e2554c1bb2e5f825c7adf86d5c0529937"
  fn: asset()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: 'The vault is an ERC-4626 vault of lenders'' USDC.'
  for:
  - whose
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Diffuse vault lends depositors' USDC. Its oracle opens a borrow, and its liquidator liquidates, only with an Intel SGX quote vouching for the price and positions. The quote is signed with P-256, so a quantum attacker who also holds the oracle's or liquidator's key could pass forged figures.

## Evidence

- [validateProof](https://eth.blockscout.com/address/0xe9393beb9dc21959be859e14fb7b4b1071fb94a1?tab=contract) sends the quote to Automata's attestation contract and requires the expected enclave.
- [liquidate](https://eth.blockscout.com/address/0xafb922cee2691d3697d86344f96b6a48b4cb2d24?tab=contract) checks the same kind of quote over the positions it liquidates.
- [QuoteVerifierBase](https://eth.blockscout.com/address/0x816ada3b63f3c643fb04152ea32b58db89aadd89?tab=contract) accepts a quote when its P-256 ECDSA signature verifies.

## Reviewer notes

### Mechanism

The vault (TEST LP Diffuse Prime Mid Risk v1) is a proxy with fixed facets: its runtime code embeds the borrow, liquidation and base facets. BorrowFacet.sgxActivateBorrowerPosition (onlyOracle) calls BorrowLogicLib.sgxActivateBorrowerPosition, which activates the position and then validateProof: verifyAndAttestOnChain on the vault's attestation contract (Automata's AutomataDcapAttestationFee), the expected MRENCLAVE, and the quoted hashes of recent block hashes and of the liquidation price (lines 336-343). The submitted price must also stay within liquidationPriceDiff of the borrower's request. LiquidationFacet.liquidate (onlyLiquidator) runs validateLiquidation over the position list; each position must already be marked by the curator. Automata's verifier checks the quote's attestation key, the QE report and Intel's certificate chain with P-256 ECDSA. The quote is a second check beside the oracle and liquidator keys, both ordinary accounts.

### Checks

- Header facts from tools/new_finding.py at block 26,598,000; the facets, the attestation contract and the curator timelock read at the same block.
- The facets are fixed in the vault's code; the curator timelock can change only settings (attestation contract, MRENCLAVE), hence config-only.
- Found by a trace scan of callers of Automata's DCAP contracts (task #1224).

### Questions

- Does the 2% bound on the liquidation price (liquidationPriceDiff) limit what a forged quote can change, so that nothing beyond a small mispricing can be taken?

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
