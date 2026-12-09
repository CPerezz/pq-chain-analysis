---
id: sp1ics07tendermint-4bb8a05d-proof-signatures
format: 2
title: Cosmos Hub light client trusts validator votes a quantum computer could forge
status: candidate
severity: HIGH
justification: Forged Ed25519 votes give an honest proof of a false header; no fix exists until the Hub's validators change keys.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  name: "SP1ICS07Tendermint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 431680
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Plan how this route stops trusting Ed25519 validator votes, and tell escrow users what to do before quantum computers arrive.
evidence_level: source
checks:
- id: router-client
  call: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  fn: getClient(string)(address)
  args:
  - cosmoshub-0
  is: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  says: the IBC router uses this light client for the client id cosmoshub-0
  for:
  - what
  - evidence-3
- id: escrow
  call: '0xa348cfe719b63151f228e3c30eb424ba5a983012'
  fn: getEscrow(string)(address)
  args:
  - cosmoshub-0
  is: '0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89'
  says: the ICS20 transfer app escrows tokens sent over cosmoshub-0 at 0x0fa75c2c
  for:
  - what
  - evidence-3
  - notes
- id: program-key
  call: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: UPDATE_CLIENT_PROGRAM_VKEY()(bytes32)
  is: '0x00d38536f65ab10e7eff0895b1b9f7cf12f89691631742bb487fe090027e0e6d'
  says: the client pins one update program by its key
  for:
  - what
  - notes
- id: key-immutable
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 32
  has: 'bytes32 public immutable UPDATE_CLIENT_PROGRAM_VKEY;'
  says: the program key is fixed at deployment
  for:
  - upgradeable
  - justification
- id: verifier-immutable
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 40
  has: 'ISP1Verifier public immutable VERIFIER;'
  says: the proof verifier is fixed at deployment
  for:
  - upgradeable
  - notes
- id: key-match
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 121
  has: 'VerificationKeyMismatch(UPDATE_CLIENT_PROGRAM_VKEY, msgUpdateClient.sp1Proof.vKey)'
  says: updateClient refuses a proof of any other program
  for:
  - what
  - evidence-1
- id: verify-proof
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 524
  has: 'VERIFIER.verifyProof(proof.vKey, proof.publicValues, proof.proof);'
  says: the client accepts an update when the SP1 proof verifies
  for:
  - what
  - evidence-1
- id: program-verifier
  ref: 'https://github.com/lfdt-ibc/ibc-contracts/blob/04b976779b51360ceba9a6eb023ca33086ac30e4/packages/tendermint-light-client/update-client/src/lib.rs#L160'
  says: the update program, at the tag whose Solidity matches this client, checks the header with tendermint's ProdVerifier
  for:
  - evidence-2
  - what
- id: ed25519
  ref: 'https://github.com/cometbft/tendermint-rs/blob/d8c361ec5597e3f9a005d7211eec9c74eb9b04df/tendermint/src/crypto/default/signature.rs#L8-L20'
  says: tendermint-rs 0.40.4, the version the program's lock file pins, verifies each validator vote with Ed25519
  for:
  - evidence-2
  - what
  - justification
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This light client records Cosmos Hub headers when an SP1 proof shows that two thirds of the Hub's validators signed them. Their signatures are Ed25519, checked inside the proof; a quantum attacker who forges them gets a valid proof of a false header and can release this route's escrowed tokens.

## Evidence

- [updateClient](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) accepts a header when a proof of its pinned update program verifies.
- The [update program](https://github.com/lfdt-ibc/ibc-contracts/blob/04b976779b51360ceba9a6eb023ca33086ac30e4/packages/tendermint-light-client/update-client/src/lib.rs#L160) checks validator votes with tendermint's verifier, which uses [Ed25519](https://github.com/cometbft/tendermint-rs/blob/d8c361ec5597e3f9a005d7211eec9c74eb9b04df/tendermint/src/crypto/default/signature.rs#L8-L20).
- The [IBC router](https://etherscan.io/address/0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7#readProxyContract) uses this client for cosmoshub-0, whose transfer escrow is [0x0fa75c2c](https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89).

## Reviewer notes

### Mechanism

updateClient (line 111) checks that the proof is for UPDATE_CLIENT_PROGRAM_VKEY (line 121) and verifies it with the immutable VERIFIER (line 524). The program (lfdt-ibc/ibc-contracts tag solidity-v3.0.1, commit 04b97677, whose SP1ICS07Tendermint.sol matches this client's verified source) calls ibc-client-tendermint 0.57 verify_header, which calls tendermint-light-client-verifier 0.40.4 verify_update_header; its voting-power check verifies every vote with ed25519_consensus. Cosmos Hub validators' Ed25519 public keys are published by the Hub. With their private keys a forger signs a header carrying an app hash of its choosing; the program accepts it, the proof is honest, and the router then accepts membership proofs against that app hash, so packets that never happened release tokens from the cosmoshub-0 escrow. Moving VERIFIER to a post-quantum proof system would not stop it. The client's program key and verifier are immutable; the router's authority (an AccessManager) can register another client under the id, but a client that is safe needs the Hub's validators on post-quantum keys first.

### Checks

- eth_getCode at block 26,588,000: 12,029 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x4bb8a05d5b40df7a3b97770e1943461b681b62e9: verified, name SP1ICS07Tendermint
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- value: what this client gates is the cosmoshub-0 escrow 0x0fa75c2c, which tools/new_finding.py values at $431,680 at block 26,588,000 (11 priced tokens); the client itself holds nothing.
- The membership program (same tag) checks only ICS23 Merkle proofs against the app hash of a recorded consensus state; it verifies no signature.
- The other six clients of the router (ledger-mainnet-1 0xd8b2576b, client-0 to client-4) run the same or an older revision of this code; they are not filed here (task #266 lists them).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #266.

### Questions

- Rating: HIGH (pooled escrow; the fix needs the Cosmos Hub's validators, many independent parties outside Ethereum, to move to new keys) or MEDIUM (the router's authority can switch the route off or to another client)? Proposed HIGH.
- The program key is tied to the source by the Solidity tag the operators pin, not by rebuilding the program; a rebuild would confirm it.
- Which team runs it: the source is lfdt-ibc/ibc-contracts (Cosmos IBC Eureka); not confirmed from the chain.
