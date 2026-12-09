---
id: w3ak5auc3-f30925b5-bls-bounty
format: 2
title: "NFT puzzle pays its prize to a BN254 BLS signature a quantum computer forges"
status: candidate
severity: CRITICAL
justification: "A forged signature from a listed key takes the whole balance; the contract has no owner and cannot change."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  name: "W3ak5auc3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf30925b5a884db6cc4124a264aaceba7d697035e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop funding this puzzle; its prize goes to any valid signature from a listed key, and the code cannot change."
evidence_level: source
checks:
- id: listed
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 40
  has: "require(isValidPubK(_proof, _pubK), \"Not a valid public key\");"
  says: "the key must be in the puzzle's Merkle list"
  for: [what, evidence-1]
- id: verify
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 41
  has: "require(verify(_sig, _pubK), \"Invalid signature\");"
  says: "and its signature must verify"
  for: [what, evidence-1]
- id: pay
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 42
  has: "(bool sent, ) = payable(msg.sender).call{value: address(this).balance}(\"\");"
  says: "then the caller gets the whole balance"
  for: [what, evidence-1, justification]
- id: bls
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 62
  has: "return CryptoLibrary.Verify(_nMsg, _sig, _pubK);"
  says: "the signature is checked with CryptoLibrary's BLS verify"
  for: [what, evidence-1]
- id: pairing
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "CryptoLibrary.sol"
  line: 208
  has: "success := staticcall(not(0), 0x08, input, 384, result, 32)"
  says: "which ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: solve
  tx: "0x86c74d0a0a155d284e10a1eb51fb004ec44c45f76f5930082f53f8bfadb170f2"
  to: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  ok: true
  says: "a solve succeeded, with a listed public key in its calldata"
  for: [what, evidence-2]
- id: still-open
  call: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: "soulved()(bool)"
  is: false
  says: "the solved flag was never set, so minting stays open"
  for: [evidence-2, action]
- id: no-proxy
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [justification]
- id: no-owner
  call: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner function"
  for: [justification, action]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFT puzzle pays its whole balance to a holder who signs a message with a BLS key from a hidden list, checked by a BN254 pairing. Each listed public key shown on chain, as a solver's was, lets a quantum computer recover its secret and take any later prize.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf30925b5a884db6cc4124a264aaceba7d697035e#code), soulve checks a listed key and its BLS signature (pairing precompile 0x08), then sends the caller the contract's whole balance.
- A [solve](https://etherscan.io/tx/0x86c74d0a0a155d284e10a1eb51fb004ec44c45f76f5930082f53f8bfadb170f2) published a listed public key in its calldata; minting stays open afterwards.

## Reviewer notes

### Mechanism

soulve (39-44) requires a Merkle proof that the hashed public key is under groupsRoot (45-49) and a BLS signature, over the key and a message built from the caller's two puzzle NFTs (50-72), checked by CryptoLibrary.Verify (MadBase, pairing at 208); it then sends the caller the whole balance. The puzzle was funded with 0.5 ETH and solved at block 14,270,533; the solve put a listed G2 key in calldata. soulve never sets soulved, so mint and fundPuzzle stay open. A quantum computer recovers the secret of a public listed key and takes any later balance. No owner, no proxy: CRITICAL; it holds nothing at the block, which does not change the rating.

### Checks

- eth_getCode at block 26,588,000: 22,989 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xf30925b5a884db6cc4124a264aaceba7d697035e: verified, name W3ak5auc3
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines from the verified source; the solve transaction, soulved, slot and owner reads at block 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.

### Questions

- Whether anyone would fund this puzzle again: it holds nothing at the block.
