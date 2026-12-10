---
id: simplexresolver-9bda37f1-record-signature
format: 2
title: Simplex ENS resolver tries a name owner's ECDSA signature before ERC-1271
status: confirmed
severity: LOW
justification: A forged owner key can rewrite or wipe a name's records, but no funds move through it; LOW.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9bda37f19b59cbc58ba75932b3c598947fd88b0a"
  name: "SimplexResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9bda37f19b59cbc58ba75932b3c598947fd88b0a#code
  proxy_of: "0xf5064ae06cf32de2b9ba8952c5873cd10983ee65"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4f76aab091079e1645fc3bb250feb89de09eb42c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Ask the owner's account through ERC-1271 before ECDSA in setTextWithSig and clearRecordsWithSig.
evidence_level: source
checks:
- id: checker
  source: '0xf5064ae06cf32de2b9ba8952c5873cd10983ee65'
  file: project/contracts/simplex/SimplexResolver.sol
  line: 169
  has: if (!SignatureChecker.isValidSignatureNow(owner, digest, sig))
  says: the owner's signature is checked with SignatureChecker
  for:
  - what
  - evidence-1
- id: ecdsa-first
  source: '0xf5064ae06cf32de2b9ba8952c5873cd10983ee65'
  file: SignatureChecker.sol
  lines:
  - 25
  - 28
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) || isValidERC1271SignatureNow(signer, hash, signature);
  says: this SignatureChecker tries ECDSA before ERC-1271
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes

- id: owner
  source: '0xf5064ae06cf32de2b9ba8952c5873cd10983ee65'
  file: project/contracts/simplex/SimplexResolver.sol
  line: 150
  has: owner = ens.owner(node);
  says: the signer is the name's owner in the ENS registry
  for:
  - what
- id: set-text
  source: '0xf5064ae06cf32de2b9ba8952c5873cd10983ee65'
  file: project/contracts/simplex/SimplexResolver.sol
  line: 119
  has: versionable_texts[recordVersions[node]][node][key] = value;
  says: setTextWithSig writes a text record
  for:
  - what
  - evidence-2
- id: clear
  source: '0xf5064ae06cf32de2b9ba8952c5873cd10983ee65'
  file: project/contracts/simplex/SimplexResolver.sol
  line: 142
  has: recordVersions[node] = version;
  says: clearRecordsWithSig retires every record of the name
  for:
  - what
  - evidence-2
  - justification
- id: sig-only
  source: '0xf5064ae06cf32de2b9ba8952c5873cd10983ee65'
  file: project/contracts/simplex/SimplexResolver.sol
  line: 12
  has: Authority comes from the signature and nothing else.
  says: the caller does not matter, only the signature
  for:
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setTextWithSig and clearRecordsWithSig consume the intent with ECDSA first and ask ERC-1271 only for an owner with code; no funds move through the resolver."
  claims: "3dce9ad32066b43409574527c055f1db6ca2cd9ec2c069101df9abed9e01dc86"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setTextWithSig and clearRecordsWithSig consume the intent with ECDSA first and ask ERC-1271 only for an owner with code; no funds move through the resolver."
  claims: "303f7b970f466eb6a52eebdaf9a3ded39d1be19db55f6842739855aa12ee23c8"
related: []
---

## What happens

This ENS resolver lets a relayer write a text record, or clear all records of a name, with the name owner's signature. It tries ECDSA before asking the owner's account through ERC-1271, so a quantum attacker with an owner's old key can rewrite or wipe its records, even after the owner moved on.

## Evidence

- [_consumeIntent](https://etherscan.io/address/0xf5064ae06cf32de2b9ba8952c5873cd10983ee65#code) checks the owner's signature with SignatureChecker 4.9.3, which tries ECDSA before ERC-1271.
- [setTextWithSig and clearRecordsWithSig](https://etherscan.io/address/0xf5064ae06cf32de2b9ba8952c5873cd10983ee65#code) take their authority from the signature alone, whoever sends the call.

## Reviewer notes

### Mechanism

setTextWithSig (line 95) and clearRecordsWithSig (line 126) call _consumeIntent (lines 156 to 174): the signer is relayedSigner(node), the registry owner or the NameWrapper holder (lines 149 to 153), with a per-owner nonce and a deadline. OpenZeppelin 4.9.3 isValidSignatureNow accepts the signature if ECDSA recovers the owner, and only otherwise asks ERC-1271. A text record is written (line 119), or the record version is raised so every record of the name, its address records included, reads empty (line 142). The owner's direct setters inherited from PublicResolver stay open. Nothing is held here. The proxy admin can upgrade the logic.

### Checks

- eth_getCode at block 26,590,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xf5064ae06cf32de2b9ba8952c5873cd10983ee65
- EIP-1967 admin slot at block 26,590,000: 0x4f76aab091079e1645fc3bb250feb89de09eb42c
- Sourcify/Blockscout for 0x9bda37f19b59cbc58ba75932b3c598947fd88b0a: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xf5064ae06cf32de2b9ba8952c5873cd10983ee65: verified, name SimplexResolver
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: an owner with code falls through to ERC-1271 and keeps the direct setters.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
