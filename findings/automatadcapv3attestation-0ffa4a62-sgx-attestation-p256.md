---
id: automatadcapv3attestation-0ffa4a62-sgx-attestation-p256
format: 2
title: Taiko's SGX attestation trusts Intel P-256 keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: A forged quote adds an SGX prover only through Taiko's registrar, and each proof also needs a ZK proof
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0ffa4a625ed9db32b70f99180fd00759fc3e9261"
  name: "AutomataDcapV3Attestation"
  project: taiko
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0ffa4a625ed9db32b70f99180fd00759fc3e9261#code
  proxy_of: "0x5e46443bd131eb6d4c6fb4849bad29af9596dd72"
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
  source: "0x5e46443bd131eb6d4c6fb4849bad29af9596dd72"
  file: contracts/layer1/automata-attestation/AutomataDcapV3Attestation.sol
  lines: [309, 311]
  has: verified = sigVerifyLib.verifyES256Signature( certs[i].tbsCertificate, certs[i].signature, issuer.pubKey );
  says: each certificate of the quote's chain is checked with an ES256 (P-256) signature by its issuer's key
  for: [what, evidence-1]
- id: root
  source: "0x5e46443bd131eb6d4c6fb4849bad29af9596dd72"
  file: contracts/layer1/automata-attestation/AutomataDcapV3Attestation.sol
  line: 318
  has: if (issuerPubKeyHash == ROOTCA_PUBKEY_HASH) {
  says: the chain is trusted once an issuer key equals the pinned Intel root CA key
  for: [what, evidence-1]
- id: quote-sigs
  source: "0x5e46443bd131eb6d4c6fb4849bad29af9596dd72"
  file: contracts/layer1/automata-attestation/AutomataDcapV3Attestation.sol
  lines: [346, 351]
  has: bool qeSigVerified = sigVerifyLib.verifyES256Signature( pckSignedQeReportBytes, authDataV3.qeReportSignature, pckCertPubKey ); bool quoteSigVerified = sigVerifyLib.verifyES256Signature( signedQuoteData, authDataV3.ecdsa256BitSignature, authDataV3.ecdsaAttestationKey );
  says: the enclave report is signed by the PCK key and the quote by the attestation key, both ES256
  for: [what, notes]
- id: siglib
  call: "0x0ffa4a625ed9db32b70f99180fd00759fc3e9261"
  fn: sigVerifyLib()(address)
  is: "0x47bb416ee947fe4a4b655011af7d6e3a1b80e6e9"
  says: the signature library this attestation calls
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
  call: "0x0ffa4a625ed9db32b70f99180fd00759fc3e9261"
  fn: checkLocalEnclaveReport()(bool)
  is: true
  says: the enclave measurement allowlist is on, so a quote must claim an enclave the owner trusts
  for: [notes]
- id: set-enclave
  source: "0x5e46443bd131eb6d4c6fb4849bad29af9596dd72"
  file: contracts/layer1/automata-attestation/AutomataDcapV3Attestation.sol
  line: 83
  has: function setMrEnclave(bytes32 _mrEnclave, bool _trusted) external onlyOwner {
  says: the owner sets which enclave measurements are trusted
  for: [action, notes]
- id: taiko
  source: "0x5e46443bd131eb6d4c6fb4849bad29af9596dd72"
  file: contracts/layer1/automata-attestation/AutomataDcapV3Attestation.sol
  line: 18
  has: "@custom:security-contact security@taiko.xyz"
  says: the verified source names Taiko's security contact
  for: [notes, project]
- id: shasta-uses
  call: "0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee"
  fn: automataDcapAttestation()(address)
  is: "0x0ffa4a625ed9db32b70f99180fd00759fc3e9261"
  says: Taiko's SGX (geth) verifier of the current inbox checks quotes with this contract
  for: [what, evidence-3]
- id: shasta-register
  source: "0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee"
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines: [142, 145]
  has: require(registrar == address(0) || msg.sender == registrar, SGX_NOT_REGISTRAR()); (bool verified, bytes memory retData) = IAttestation(automataDcapAttestation).verifyParsedQuote(_attestation);
  says: registerInstance accepts a quote only from the registrar, and only once this contract verifies it
  for: [justification, evidence-3]
- id: shasta-key
  source: "0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee"
  file: contracts/layer1/verifiers/SgxVerifier.sol
  line: 161
  has: addresses[0] = address(bytes20(_attestation.localEnclaveReport.reportData));
  says: the registered prover key is the address carried in the attested report data
  for: [what, evidence-3]
- id: registrar
  call: "0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee"
  fn: registrar()(address)
  is: "0x9cbee534b5d8a6280e01a14844ee8af350399c7f"
  says: registration is restricted to this address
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
  says: the current inbox checks every proof with ZkRequiredVerifier (0x7284aac0) and reports to the signal service 0x9e0a2496
  for: [justification, notes]
- id: zk-required
  source: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  lines: [44, 50]
  has: if (_verifiers[0] == sgxGethVerifier || _verifiers[0] == sgxRethVerifier) { return _verifiers[1] == risc0RethVerifier || _verifiers[1] == sp1RethVerifier; } else if (_verifiers[0] == risc0RethVerifier) { return _verifiers[1] == sp1RethVerifier; } return false;
  says: an SGX proof counts only paired with a RISC Zero or SP1 proof; two SGX proofs never suffice
  for: [justification, action]
- id: zk-sgx-geth
  call: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  fn: sgxGethVerifier()(address)
  is: "0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee"
  says: ZkRequiredVerifier's SGX (geth) leg is the verifier that uses this contract
  for: [justification]
- id: signal-syncer
  source: "0x1a06832992785766a105838c95c1e13a0045ac85"
  file: contracts/shared/signal/SignalService.sol
  line: 175
  has: if (msg.sender != _authorizedSyncer) revert SS_UNAUTHORIZED();
  says: the signal service saves checkpoints only from its authorized syncer
  for: [notes]
- id: signal-impl
  storage: "0x9e0a24964e5397b566c1ed39258e21ab5e35c77c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x1a06832992785766a105838c95c1e13a0045ac85"
  says: the signal service runs that implementation
  for: [notes]
- id: signal-syncer-is-inbox
  bytecode: "0x1a06832992785766a105838c95c1e13a0045ac85"
  has: "7f0000000000000000000000006f21c543a4af5189ebdb0723827577e1ef57ef1f"
  says: the implementation's immutables include the current inbox's address, its authorized syncer
  for: [notes]
- id: pacaya-uses
  call: "0x7e6409e9b6c5e2064064a6cc994f9a2e95680782"
  fn: automataDcapAttestation()(address)
  is: "0x0ffa4a625ed9db32b70f99180fd00759fc3e9261"
  says: the old (Pacaya) SGX geth verifier also checks quotes with this contract
  for: [notes]
- id: pacaya-register
  source: "0xdb7aee4fa967c2ab0ec28f63c8675224e59340a5"
  file: contracts/layer1/verifiers/SgxVerifier.sol
  lines: [134, 139]
  has: function registerInstance(V3Struct.ParsedV3QuoteStruct calldata _attestation) external returns (uint256) { (bool verified,) = IAttestation(automataDcapAttestation).verifyParsedQuote(_attestation);
  says: the old verifier lets anyone register a key with a quote this contract accepts
  for: [notes]
- id: pacaya-impl
  storage: "0x7e6409e9b6c5e2064064a6cc994f9a2e95680782"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xdb7aee4fa967c2ab0ec28f63c8675224e59340a5"
  says: the old verifier runs that implementation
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
- id: pacaya-inbox-impl
  storage: "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187"
  says: the old inbox runs that implementation
  for: [notes]
- id: pacaya-stats
  call: "0x06a9ab27c7e2255df1815e6cc0168d7755feb19a"
  fn: getStats2()((uint64,uint64,bool,uint56,uint64))
  is: [1363318, 1363317, false, 24792119, 1716571955]
  says: every batch of the old inbox is verified, and its last batch was proposed at block 24,792,119
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: P-256 chain to Intel root (AutomataDcapV3Attestation.sol:309-318,346-351); SgxVerifier.sol:142 limits registration to the registrar; ZkRequiredVerifier.sol:44-50 needs a ZK leg"
  claims: "311d0228167c32ab211f90ac8418f1878b3c2b229d6e50cb4a0afd9f67eb32eb"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: P-256 chain to Intel root (AutomataDcapV3Attestation.sol:309-318,346-351); SgxVerifier.sol:142 limits registration to the registrar; ZkRequiredVerifier.sol:44-50 needs a ZK leg"
  claims: "75b32fe7d637f78895c94d3244d4d0bb8b283724d1cdafae7f84a34cfb775f6a"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 18 of AutomataDcapV3Attestation.sol in the verified source reads \"@custom:security-contact security@taiko"
  claims: "e7a812df06c100e4b4be8dce47208c96ceacbb9d74ec1f1d28a4f8be799f651d"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the implementation's source names Taiko's security contact (line 18), and Taiko's own verifier and registrar calls read this address; the other checks re-run at the block."
  claims: "c2dadfc922bc7ed0dabc8129061fd6b7b1b4ecbc8854c9f2e8fbb3b96cbdb617"
related:
- automatadcapv3attestation-8d7c9549-sgx-attestation-p256
---

## What happens

This contract checks Intel SGX quotes for Taiko's SGX provers. It trusts a quote when P-256 signatures chain it to Intel's root key. A quantum attacker who recovers an Intel key can attest a prover key of their choosing. Taiko's registrar must still submit it, and proofs also need a ZK proof.

## Evidence

- [_verifyCertChain](https://etherscan.io/address/0x5e46443bd131eb6d4c6fb4849bad29af9596dd72#code) checks each certificate's P-256 signature and trusts the chain once it reaches Intel's root key.
- [SigVerifyLib](https://etherscan.io/address/0x47bb416ee947fe4a4b655011af7d6e3a1b80e6e9#code) hashes the signed data with SHA-256 and passes it to a P-256 (secp256r1) verifier.
- [registerInstance](https://etherscan.io/address/0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee#code) of Taiko's SGX verifier adds the key named in a quote this contract accepts.

## Reviewer notes

### Mechanism

verifyParsedQuote checks the enclave measurement allowlist (on), the QE identity and TCB level the owner configured, then the PCK chain: each certificate's ES256 signature by its issuer, until an issuer key equals the pinned Intel root (lines 309-318). The PCK key signs the QE report and the attestation key signs the quote (346-351), all through SigVerifyLib and the Solidity P256Verifier at 0x11a9eba1. Every one of those keys is P-256, and Intel publishes the root and PCK certificates, so a quantum attacker can sign a quote for an allowlisted measurement carrying their own address. Consumers: SecureSgxVerifier 0x41e79eb4 (SGX geth leg of the current inbox) registers that address only when its registrar, a 4-of-6 Safe, submits the quote; ZkRequiredVerifier, the inbox's proof verifier, accepts an SGX proof only beside a RISC Zero or SP1 proof, and RISC Zero plus SP1 alone also suffices. The old SgxVerifier 0x7e6409e9 lets anyone register, and its MainnetVerifier accepted two SGX proofs, but the old inbox stopped syncing state roots at the Shasta fork. So a forged quote alone finalizes nothing; the owner (Taiko DAO controller) can untrust every measurement with setMrEnclave. The instance keys themselves are carded under PQ-4 on 0x41e79eb4 and 0x9d3c595b (rows of review/).

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x5e46443bd131eb6d4c6fb4849bad29af9596dd72
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0x75ba76403b13b26ad1bec70d6ee937314eeacd0a
- Sourcify/Blockscout for 0x0ffa4a625ed9db32b70f99180fd00759fc3e9261: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5e46443bd131eb6d4c6fb4849bad29af9596dd72: verified, name AutomataDcapV3Attestation
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proof composition read from the current inbox's getConfig and ZkRequiredVerifier's source; the signal service's syncer from its implementation's immutables.
- Ruled out: the old (Pacaya) path as a route to funds: no state-root sync after the fork, and no batch proposed since block 24,792,119.
- Team: line 18 of AutomataDcapV3Attestation.sol in the verified source reads "@custom:security-contact security@taiko.xyz".

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written from verified source and reads at block 26,588,000.
- 2026-12-09: team name checked for #582.
