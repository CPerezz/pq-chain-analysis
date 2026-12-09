---
id: automatadcapv3attestation-8d7c9549-sgx-attestation-p256
format: 2
title: Taiko's reth SGX attester trusts Intel P-256 keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: A forged quote adds an SGX prover only through Taiko's registrar, and each proof also needs a ZK proof
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8d7c954960a36a7596d7ea4945ddf891967ca8a3"
  name: "AutomataDcapV3Attestation"
  project: taiko
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d7c954960a36a7596d7ea4945ddf891967ca8a3#code
  proxy_of: "0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep a ZK proof in every accepted proof pair, and plan to stop trusting SGX quotes before Intel's P-256 keys can be forged.
evidence_level: source
checks:
- id: chain
  source: "0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5"
  file: contracts/automata-attestation/AutomataDcapV3Attestation.sol
  lines: [308, 310]
  has: verified = sigVerifyLib.verifyES256Signature( certs[i].tbsCertificate, certs[i].signature, issuer.pubKey );
  says: each certificate of the quote's chain is checked with an ES256 (P-256) signature by its issuer's key
  for: [what, evidence-1]
- id: root
  source: "0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5"
  file: contracts/automata-attestation/AutomataDcapV3Attestation.sol
  line: 317
  has: if (issuerPubKeyHash == ROOTCA_PUBKEY_HASH) {
  says: the chain is trusted once an issuer key equals the pinned Intel root CA key
  for: [what, evidence-1]
- id: quote-sigs
  source: "0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5"
  file: contracts/automata-attestation/AutomataDcapV3Attestation.sol
  lines: [345, 350]
  has: bool qeSigVerified = sigVerifyLib.verifyES256Signature( pckSignedQeReportBytes, authDataV3.qeReportSignature, pckCertPubKey ); bool quoteSigVerified = sigVerifyLib.verifyES256Signature( signedQuoteData, authDataV3.ecdsa256BitSignature, authDataV3.ecdsaAttestationKey );
  says: the enclave report is signed by the PCK key and the quote by the attestation key, both ES256
  for: [what, notes]
- id: siglib
  call: "0x8d7c954960a36a7596d7ea4945ddf891967ca8a3"
  fn: sigVerifyLib()(address)
  is: "0x47bb416ee947fe4a4b655011af7d6e3a1b80e6e9"
  says: the signature library this attestation calls, the same library as the geth attester
  for: [evidence-2]
- id: siglib-src
  source: "0x47bb416ee947fe4a4b655011af7d6e3a1b80e6e9"
  file: contracts/automata-attestation/utils/SigVerifyLib.sol
  lines: [42, 43]
  has: bytes memory args = abi.encode(sha256(tbs), r, s, gx, gy); (bool success, bytes memory ret) = __es256Verifier.staticcall(args);
  says: the library hashes the data with SHA-256 and passes it with the key to its ES256 verifier
  for: [evidence-2]
- id: siglib-target
  bytecode: "0x47bb416ee947fe4a4b655011af7d6e3a1b80e6e9"
  has: "11a9eba17ebf92b40fcf9a640ebbc47db6fbeab0"
  says: the library's verifier address (an immutable) is 0x11a9eba1
  for: [evidence-2]
- id: p256
  source: "0x11a9eba17ebf92b40fcf9a640ebbc47db6fbeab0"
  file: P256Verifier.sol
  line: 6
  has: This contract verifies P256 (secp256r1) signatures.
  says: the verifier checks P-256 signatures
  for: [what, evidence-2]
- id: local-check
  call: "0x8d7c954960a36a7596d7ea4945ddf891967ca8a3"
  fn: checkLocalEnclaveReport()(bool)
  is: true
  says: the enclave measurement allowlist is on, so a quote must claim an enclave the owner trusts
  for: [notes]
- id: set-enclave
  source: "0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5"
  file: contracts/automata-attestation/AutomataDcapV3Attestation.sol
  line: 86
  has: function setMrEnclave(bytes32 _mrEnclave, bool _trusted) external onlyOwner {
  says: the owner sets which enclave measurements are trusted
  for: [action, notes]
- id: shasta-uses
  call: "0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8"
  fn: automataDcapAttestation()(address)
  is: "0x8d7c954960a36a7596d7ea4945ddf891967ca8a3"
  says: Taiko's SGX (reth) verifier of the current inbox checks quotes with this contract
  for: [what, evidence-3]
- id: shasta-register
  source: "0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8"
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines: [142, 145]
  has: require(registrar == address(0) || msg.sender == registrar, SGX_NOT_REGISTRAR()); (bool verified, bytes memory retData) = IAttestation(automataDcapAttestation).verifyParsedQuote(_attestation);
  says: registerInstance accepts a quote only from the registrar, and only once this contract verifies it
  for: [justification, evidence-3]
- id: shasta-key
  source: "0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8"
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 161
  has: addresses[0] = address(bytes20(_attestation.localEnclaveReport.reportData));
  says: the registered prover key is the address carried in the attested report data
  for: [what, evidence-3]
- id: registrar
  call: "0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8"
  fn: registrar()(address)
  is: "0x9cbee534b5d8a6280e01a14844ee8af350399c7f"
  says: registration is restricted to the same 4-of-6 Safe as the geth attester
  for: [justification]
- id: registrar-threshold
  call: "0x9cbee534b5d8a6280e01a14844ee8af350399c7f"
  fn: getThreshold()(uint256)
  is: 4
  says: the registrar is a Safe that needs 4 owner signatures
  for: [justification, notes]
- id: inbox-verifier
  call: "0x6f21c543a4af5189ebdb0723827577e1ef57ef1f"
  fn: getConfig()((address,address,address,address,address,uint64,uint64,uint48,uint48,uint48,uint48,uint48,uint8,uint16,uint64,uint64,uint8))
  is: ["0x7284aac05555ae6559bdad8b4221ec9584254eec", "0xfd019460881e6eec632258222393d5821029b2ac", "0xea798547d97e345395da071a0d7ed8144cd612ae", "0x9e0a24964e5397b566c1ed39258e21ab5e35c77c", "0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800", 0, 0, 604800, 14400, 432000, 180, 21600, 100, 576, 1000000, 50, 160]
  says: the current inbox checks every proof with ZkRequiredVerifier (0x7284aac0)
  for: [justification, notes]
- id: zk-required
  source: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  lines: [44, 50]
  has: if (_verifiers[0] == sgxGethVerifier || _verifiers[0] == sgxRethVerifier) { return _verifiers[1] == risc0RethVerifier || _verifiers[1] == sp1RethVerifier; } else if (_verifiers[0] == risc0RethVerifier) { return _verifiers[1] == sp1RethVerifier; } return false;
  says: an SGX proof counts only paired with a RISC Zero or SP1 proof; two SGX proofs never suffice
  for: [justification, action]
- id: zk-sgx-reth
  call: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  fn: sgxRethVerifier()(address)
  is: "0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8"
  says: ZkRequiredVerifier's SGX (reth) leg is the verifier that uses this contract
  for: [justification]
- id: pacaya-uses
  call: "0x9e322fc59b8f4a29e6b25c3a166ac1892aa30136"
  fn: automataDcapAttestation()(address)
  is: "0x8d7c954960a36a7596d7ea4945ddf891967ca8a3"
  says: the old (Pacaya) SGX reth verifier also checks quotes with this contract
  for: [notes]
- id: pacaya-impl
  storage: "0x9e322fc59b8f4a29e6b25c3a166ac1892aa30136"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x8addcf5d4cd7bd9da1ce62ef84aee22c9e2bfba5"
  says: the old reth verifier runs that implementation
  for: [notes]
- id: pacaya-mainnet-reth
  call: "0xb16931e78d0ce3c9298bbeef3b5e2276d34b8da1"
  fn: sgxRethVerifier()(address)
  is: "0x9e322fc59b8f4a29e6b25c3a166ac1892aa30136"
  says: the old inbox's MainnetVerifier names this verifier its SGX reth leg
  for: [notes]
- id: pacaya-no-sync
  source: "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187"
  file: contracts/layer1/based/TaikoInbox.sol
  lines: [697, 703]
  has: if (uint64(block.timestamp) < shastaForkTimestamp) { signalService.syncChainData(
  says: the old inbox stops writing state roots to the signal service after the Shasta fork
  for: [justification, notes]
- id: pacaya-fork
  call: "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a"
  fn: shastaForkTimestamp()(uint64)
  is: 1775135700
  says: the Shasta fork time of the old inbox, 2026-04-02, before this card's block
  for: [justification, notes]
- id: pacaya-stats
  call: "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a"
  fn: getStats2()((uint64,uint64,bool,uint56,uint64))
  is: [1363318, 1363317, false, 24792119, 1716571955]
  says: every batch of the old inbox is verified, and its last batch was proposed at block 24,792,119
  for: [notes]
- id: team
  source: '0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5'
  file: contracts/automata-attestation/AutomataDcapV3Attestation.sol
  line: 23
  has: '@custom:security-contact security@taiko.xyz'
  says: the verified source names Taiko's security contact
  for:
  - notes
  - project
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: P-256 chain to Intel root (AutomataDcapV3Attestation.sol:308-317,345-350); reth SgxVerifier 0x9d3c595b registers only via registrar Safe; ZkRequiredVerifier.sol:44-50 needs a ZK leg"
  claims: "65bd0d28a46722a34896f8b853820cbb14cae8529d9b726655e174aa264ac956"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: P-256 chain to Intel root (AutomataDcapV3Attestation.sol:308-317,345-350); reth SgxVerifier 0x9d3c595b registers only via registrar Safe; ZkRequiredVerifier.sol:44-50 needs a ZK leg"
  claims: "5dcd173eada82cbe8e4d687640cfd6a660d07de002b32392c7b1776aa13d3c7a"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 23 of AutomataDcapV3Attestation.sol in the verified source reads \"@custom:security-contact security@taiko"
  claims: "4738fb2b12d2f73d0a69bd2e8d3c16675f658f41dad231534773a78bf5b0d5e9"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the implementation's verified source names Taiko's security contact (line 23), and Taiko's own verifier calls read this address; every other check re-runs at the block."
  claims: "28e4b5b2ee618143a3046d775321d60d9cded991cd9b3dc4e996a68b589ed03d"
related:
- automatadcapv3attestation-0ffa4a62-sgx-attestation-p256
---

## What happens

This contract checks Intel SGX quotes for Taiko's second (reth) SGX prover. It trusts a quote when P-256 signatures chain it to Intel's root key. A quantum attacker who recovers an Intel key can attest a chosen prover key. Taiko's registrar must still submit it, and proofs also need a ZK proof.

## Evidence

- [_verifyCertChain](https://etherscan.io/address/0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5#code) checks each certificate's P-256 signature and trusts the chain once it reaches Intel's root key.
- [SigVerifyLib](https://etherscan.io/address/0x47bb416ee947fe4a4b655011af7d6e3a1b80e6e9#code) hashes the signed data with SHA-256 and passes it to a P-256 (secp256r1) verifier.
- [registerInstance](https://etherscan.io/address/0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8#code) of Taiko's SGX verifier adds the key named in a quote this contract accepts.

## Reviewer notes

### Mechanism

Identical mechanism to automatadcapv3attestation-0ffa4a62-sgx-attestation-p256 (same SigVerifyLib, same P256Verifier at 0x11a9eba1, same registrar Safe), applied to Taiko's second code path (reth client). Consumers: SecureSgxVerifier 0x9d3c595b (SGX reth leg of the current inbox) registers only through the 4-of-6 Safe registrar; ZkRequiredVerifier, the inbox's proof verifier, accepts an SGX proof only beside a RISC Zero or SP1 proof, and RISC Zero plus SP1 alone also suffices. The old SgxVerifier 0x9e322fc5 lets anyone register, and the old MainnetVerifier named it its SGX reth leg, but the old inbox stopped syncing state roots at the Shasta fork. So a forged quote alone finalizes nothing; the owner (Taiko DAO controller) can untrust every measurement with setMrEnclave. The instance keys themselves are carded under PQ-4 on 0x41e79eb4 and 0x9d3c595b (rows of review/).

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0x75ba76403b13b26ad1bec70d6ee937314eeacd0a
- Sourcify/Blockscout for 0x8d7c954960a36a7596d7ea4945ddf891967ca8a3: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5f73f0adc7daa6134fe751c4a78d524f9384e0b5: verified, name AutomataDcapV3Attestation
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proof composition read from the current inbox's getConfig and ZkRequiredVerifier's source.
- Ruled out: the old (Pacaya) path as a route to funds: no state-root sync after the fork, and no batch proposed since block 24,792,119.
- Team: line 23 of AutomataDcapV3Attestation.sol in the verified source reads "@custom:security-contact security@taiko.xyz".

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written from verified source and reads at block 26,588,000.
- 2026-12-09: team name checked for #582.
