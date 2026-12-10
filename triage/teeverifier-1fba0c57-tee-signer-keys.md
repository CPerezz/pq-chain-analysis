---
id: teeverifier-1fba0c57-tee-signer-keys
format: 2
title: Base's TEE proofs rest on enclave ECDSA keys a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One forged signer key settles a withdrawal game after five days; a live Safe can switch the verifier.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  name: "TEEVerifier"
  project: base
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1fba0c57b07af804a9717e51dec9cc27fbc12228#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move game type 621 to a verifier whose TEE proofs use a post-quantum signature, through the factory owner's Safe.
evidence_level: source
checks:
- id: "tee-recover"
  source: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  file: "lib/contracts/src/multiproof/tee/TEEVerifier.sol"
  line: 75
  has: "(address signer, ECDSA.RecoverError err) = ECDSA.tryRecover(journal, signature);"
  says: "a TEE proof is accepted on an ECDSA (secp256k1) signature over the proof's journal"
  for: [what, evidence-1]
- id: "tee-registered"
  source: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  file: "lib/contracts/src/multiproof/tee/TEEVerifier.sol"
  line: 86
  has: "if (!TEE_PROVER_REGISTRY.isRegisteredSigner(signer)) {"
  says: "the recovered signer only has to be registered in the TEE prover registry"
  for: [what, evidence-1]
- id: "tee-proposer"
  source: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  file: "lib/contracts/src/multiproof/tee/TEEVerifier.sol"
  line: 81
  has: "if (!TEE_PROVER_REGISTRY.isValidProposer(proposer)) {"
  says: "the game's creator must also be one of the registry's proposers"
  for: [notes]
- id: "verifier-registry"
  call: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  fn: "TEE_PROVER_REGISTRY()(address)"
  is: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  says: "this verifier reads its signers from the TEE prover registry"
  for: [what, notes]
- id: "signer-1"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "isRegisteredSigner(address)(bool)"
  args: ["0x14e5a75e4964f329c1d0dae5b95d0d3fc889f22c"]
  is: true
  says: "0x14e5a75e is a registered TEE signer at the block"
  for: [evidence-2, notes]
- id: "signer-2"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "isRegisteredSigner(address)(bool)"
  args: ["0xb50d2734da8ad888e3108cc4073d7f45e17e6bba"]
  is: true
  says: "0xb50d2734 is a registered TEE signer at the block"
  for: [notes]
- id: "signer-1-tx"
  tx: "0x955d14e2ad971aaeda8753fbbd87ef2a22a39c2b1f844f67615172aba9540154"
  to: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  ok: true
  says: "0x14e5a75e was registered by this transaction, whose calldata carries its full public key"
  for: [evidence-2, notes]
- id: "proposer"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "isValidProposer(address)(bool)"
  args: ["0xc1366fabe614d42d367a1ece61821238a1d31cf5"]
  is: true
  says: "0xc1366fab is a valid proposer at the block"
  for: [notes]
- id: "proposer-code"
  code: "0xc1366fabe614d42d367a1ece61821238a1d31cf5"
  is: "empty"
  says: "the proposer is an account with no code, so its own key is ECDSA too"
  for: [notes]
- id: "game-impl"
  call: "0x43edb88c4b80fdd2adff2412a7bebf9df42cb40e"
  fn: "gameImpls(uint32)(address)"
  args: [621]
  is: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  says: "game type 621 of Base's dispute game factory runs this AggregateVerifier"
  for: [what, evidence-3]
- id: "av-tee"
  call: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  fn: "TEE_VERIFIER()(address)"
  is: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  says: "that AggregateVerifier checks TEE proofs with this verifier"
  for: [what, evidence-3]
- id: "threshold"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 87
  has: "uint256 public constant PROOF_THRESHOLD = 1;"
  says: "one proof is enough to resolve a game"
  for: [what, justification, evidence-3]
- id: "delay"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 70
  has: "uint64 public constant SLOW_FINALIZATION_DELAY = 5 days;"
  says: "a game with one proof resolves five days after it"
  for: [what, evidence-3]
- id: "challenge"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 580
  has: "function challenge("
  says: "anyone can challenge a TEE proof with a ZK proof before the game resolves"
  for: [what, notes]
- id: "respected"
  call: "0x49048044d57e1c92a77f79988d21fa8faf74e97e"
  fn: "respectedGameType()(uint32)"
  is: 621
  says: "Base's portal accepts withdrawals proven against game type 621"
  for: [what, justification]
- id: "project"
  source: "0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46"
  file: "src/L1/proofs/AggregateVerifier.sol"
  line: 94
  has: "Base mainnet"
  says: "the AggregateVerifier's verified source names Base mainnet"
  for: [project]
- id: "not-nullified"
  call: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  fn: "nullified()(bool)"
  is: false
  says: "the verifier has not been nullified, so it accepts proofs at the block"
  for: [notes]
- id: "immutable-registry"
  source: "0x1fba0c57b07af804a9717e51dec9cc27fbc12228"
  file: "lib/contracts/src/multiproof/tee/TEEVerifier.sol"
  line: 23
  has: "TEEProverRegistry public immutable TEE_PROVER_REGISTRY;"
  says: "the verifier names its registry as an immutable, set at deployment"
  for: [notes, action]
- id: "deregister"
  source: "0x1d8728cabc8bc022005dd08d02a749b8a32af440"
  file: "src/L1/proofs/tee/TEEProverRegistry.sol"
  line: 197
  has: "function deregisterSigner(address signer) external onlyOwnerOrManager {"
  says: "the registry's owner or manager can deregister a signer"
  for: [notes]
- id: "reg-owner"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "owner()(address)"
  is: "0x9855054731540a48b28990b63dcf4f33d8ae46a1"
  says: "the registry's owner at the block"
  for: [notes]
- id: "reg-manager"
  call: "0x1af2a7e537de2ee795de5b8bfbb1ad0dd513a5aa"
  fn: "manager()(address)"
  is: "0xd87488dbb5b6f47cc6c15dd95bb60c83d3031b04"
  says: "the registry's manager at the block"
  for: [notes]
- id: "factory-owner"
  call: "0x43edb88c4b80fdd2adff2412a7bebf9df42cb40e"
  fn: "owner()(address)"
  is: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  says: "the factory's owner can set a new game type 621 implementation with another verifier"
  for: [justification, action]
- id: "safe-threshold"
  call: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the factory's owner is a 2-of-n Safe"
  for: [notes]
- id: "safe-live"
  call: "0x7bb41c3008b3f03fe483b28b8db90e19cf07595c"
  fn: "nonce()(uint256)"
  is: 24
  says: "that Safe has executed 24 transactions, so it is live"
  for: [justification]
sources:
- who: "casparschwa:T-01a25f50-1b78-7271-be26-94dccc8332eb"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: [teeproverregistry-1af2a7e5-tee-prover-nitro-attestation]
---

## What happens

This verifier accepts a TEE proof for Base's withdrawal games when a registered enclave key signs it with ECDSA. Each key's full public key is in its registration calldata, so a quantum attacker derives one, signs a false output root, and it resolves after five days unless a ZK challenge wins.

## Evidence

- [verify](https://etherscan.io/address/0x1fba0c57b07af804a9717e51dec9cc27fbc12228#code) recovers an ECDSA signer from the proof and requires only that it is a registered TEE signer.
- Signer 0x14e5a75e is registered at the block, and its [registration](https://etherscan.io/tx/0x955d14e2ad971aaeda8753fbbd87ef2a22a39c2b1f844f67615172aba9540154) calldata carries its full secp256k1 public key.
- Game type 621's [AggregateVerifier](https://etherscan.io/address/0x25bc6cc6b8731d038d87c5ca1cb707f16f927f46#code) uses this verifier and resolves a game on one proof after a five-day delay.

## Reviewer notes

### Mechanism

AggregateVerifier.initializeWithInitData (game type 621) verifies the creator's TEE proof by hashing the proposer, roots, config and TEE image hash into a journal for TEEVerifier.verify. verify recovers an ECDSA signer from the 65-byte signature over that journal (TEEVerifier.sol:75), requires the proposer to be a valid proposer (:81), the signer to be registered (:86) and its registered image hash to match (:94). PROOF_THRESHOLD is 1, so one TEE proof resolves the game after SLOW_FINALIZATION_DELAY (5 days) unless anyone posts a ZK proof through challenge() first, and Base's portal accepts withdrawals against game type 621. A TEE signer is a secp256k1 key generated in an AWS Nitro enclave; registerSigner stores the address of the public key carried in the attestation, which is in the transaction's calldata, so a quantum computer derives the private key without forging any attestation and signs proofs for false roots. The creator must also be a valid proposer, whose key is another ECDSA account.

### Checks

- eth_getCode at block 26,598,000: 2,490 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0x1fba0c57b07af804a9717e51dec9cc27fbc12228: verified, name TEEVerifier
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0

- Two signers are registered at the block: 0x14e5a75e (registered at block 26,596,920, tx 0x955d14e2, public key at byte 4,489 of the calldata) and 0xb50d2734 (block 26,594,690, tx 0x3a0baf10, byte 4,488). The registry's owner or manager rotates them often: XATU shows 90 SignerRegistered and 90 SignerDeregistered events since block 26,000,000; both live signers were registered by transactions from the manager (0xd87488db).
- The only proposer seen creating games in the last 8,000 blocks is 0xc1366fab (XATU, 80 transactions to the factory); it is a valid proposer and an account with no code. Game type 621 had 11,020 games between blocks 25,500,000 and 26,598,000.
- Who can fix it: the verifier and its registry address are immutable (immutable-registry), so the fix is a new game type 621 implementation set by the factory's owner, the live 2-of-n Safe 0x7bb41c30. The registry's owner or manager can deregister signers, but that only removes the TEE path, leaving the ZK path, itself pre-quantum (registry card, in related). Rated MEDIUM by the quantum-exposure table: funds can be taken; the fix is a new deployment set by a live Safe.
- This address is also a row of review/ for two EIP-8151 issues (rotate-signer-before-migrating, sender-gas-limits); this entry is a different issue, the quantum exposure of the signer keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1285.
