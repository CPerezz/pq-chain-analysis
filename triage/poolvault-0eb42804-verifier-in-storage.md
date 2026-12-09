---
id: poolvault-0eb42804-verifier-in-storage
format: 2
title: 'This privacy pool vault releases deposits on quantum-forgeable proofs'
status: candidate
severity: CRITICAL
justification: Forged proofs release pooled deposits; no fix can be counted on until the verification's controller is established.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0eb42804bf897662af851370eaeadcdbec1b97ed"
  name: "PoolVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eb42804bf897662af851370eaeadcdbec1b97ed#code
  proxy_of: "0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 106
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action:
evidence_level: source
checks:
- id: 'ragequit-getter'
  call: '0x0eb42804bf897662af851370eaeadcdbec1b97ed'
  fn: 'ragequitVerifier()(address)'
  is: '0x5a06582115953e2cabed8e6a0eeae35ba430118f'
  says: 'the vault keeps its ragequit verifier''s address in storage'
  for:
  - what
  - evidence-1
- id: 'ragequit-verify'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 216
  has: '$.ragequitVerifier.verifyProof({_pA: _proof.pA, _pB: _proof.pB, _pC: _proof.pC, _pubSignals: _proof.pubSignals}),'
  says: 'ragequit pays out once the stored verifier accepts the proof'
  for:
  - what
  - evidence-1
  - justification
- id: 'payout'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 234
  has: '_transferAsset(_asset, _value);'
  says: 'ragequit then transfers the asset'
  for:
  - what
- id: 'setter'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 273
  has: 'function setRagequitVerifier(RagequitGroth16Verifier _ragequitVerifier) external checkAccess(UPGRADER_ROLE) {'
  says: 'the upgrader role replaces the verifier'
  for:
  - justification
  - notes
- id: 'bn254-ragequit'
  bytecode: '0x5a06582115953e2cabed8e6a0eeae35ba430118f'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the ragequit verifier''s code embeds BN254''s base field modulus'
  for:
  - what
  - evidence-2
- id: 'bn254-transact'
  bytecode: '0x21347145497569b34efab7d73952208866520042'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the transact verifier''s code embeds BN254''s base field modulus'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks identify the BN254 ragequit verifier; PoolVault.sol:206-234 verifies attacker-chosen public signals and pays the caller via lines 401-406, establishing pooled-funds exposure."
  claims: "61f503d29e6ed663e8cddf65ba76e18ddda830523b31e8233573ff80f730b2f2"
related: []
---

## What happens

This vault holds a privacy pool's deposits and releases them on Groth16 proofs, checked by verifiers whose addresses it keeps in storage: a router for transfers and withdrawals, and one verifier for ragequit. Groth16 runs on BN254, so a quantum computer can forge a withdrawal of every deposit.

## Evidence

- [ragequit](https://etherscan.io/address/0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7#code) transfers the asset once the stored ragequit verifier accepts the proof.
- The stored [ragequit verifier](https://etherscan.io/address/0x5a06582115953e2cabed8e6a0eeae35ba430118f#code) is a Groth16 verifier whose code embeds BN254's field modulus.

## Reviewer notes

### Mechanism

transact (PoolVault.sol line 137) checks its proof through the TransactVerifierRouter, which reads the verifier for the circuit's shape from a storage mapping (TransactVerifierRouter.sol line 77 onwards) and then pays withdrawals (_transferAsset, line 186); ragequit (line 206) checks the stored ragequitVerifier (line 216) and transfers (line 234). setVerifier, setRagequitVerifier and setDepositVerifier (lines 273-285) are the UPGRADER_ROLE's.

### Checks

- eth_getCode at block 26,588,000: 141 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x0eb42804bf897662af851370eaeadcdbec1b97ed: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7: verified, name PoolVault
- value at block 26,588,000: 0.07 ETH + 1 priced token = $106
- Found from XATU traces: the proxy's implementation calls the transact verifier 0x21347145 in 1,003 transactions from block 25,890,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.
- 2026-12-09: LOW to CRITICAL under rubric step 4, as directed by the lead on #452: upgrade authority is not established. Remains a candidate pending that fact and a supported remedy.

### Questions

- Which team runs this pool? Not established from source.
- Who holds UPGRADER_ROLE?
- The ragequit interface fixes eight Groth16 proof words. Does replacing the proof scheme require an implementation upgrade rather than only a verifier-address change?
