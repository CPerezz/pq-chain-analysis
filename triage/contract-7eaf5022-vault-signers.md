---
id: contract-7eaf5022-vault-signers
format: 2
title: Vault's stored signers need ERC-1271 once their accounts have code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a stored signer moves its account to real code and its code does not answer ERC-1271.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d#code
  proxy_of: "0x722475130509a730206658210e2d5b43ed97a676"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: order
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: 5b5f6001600160a01b03851661222757505f610dc1565b846001600160a01b031661223c858585613906565b6001600160a01b03160361225257506001610dc1565b610dbe8585858561398156
  says: the signature routine recovers with ECDSA first and only on a mismatch goes on to the second check
  for:
  - what
  - evidence-1
  - justification
- id: codecheck
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: 853b613a1157
  says: the second check asks whether the signer has code and then calls it
  for:
  - what
  - evidence-1
- id: erc1271
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: 631626ba7e
  says: the vault calls isValidSignature on a signer with code
  for:
  - what
  - evidence-1
sources:
- who: "parithosh:01a257b2-5531 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault accepts signed calls only from signers stored in its records, checked with ECDSA before any code check. If a signer's account takes real code, its signature counts only if that code answers ERC-1271; an EIP-7702 delegation keeps working.

## Evidence

- The [vault logic](https://etherscan.io/address/0x722475130509a730206658210e2d5b43ed97a676#code) recovers with ECDSA first and asks a signer with code through ERC-1271 only after a mismatch.

## Reviewer notes

### Mechanism

The proxy runs unverified logic 0x72247513 (heimdall 0.9.2 disassembly). Every signed path (calls at pc 0xb4a, 0xb96, 0x1472, 0x22db, 0x3492) goes through one routine (pc 0x2211): it recovers with ECDSA (pc 0x3968) and, if the result is not the signer, checks the signer's code and calls isValidSignature (pc 0x3981 to 0x3a12), Solady isValidSignatureNowCalldata order. The signers come from fields 0, 3 and 6 of a stored record, the three signer roles. Today a signer whose account has code still passes by ECDSA; under EIP-8151 it must answer ERC-1271.

### Checks

- eth_getCode at block 26,590,000: 127 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x722475130509a730206658210e2d5b43ed97a676
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d: not verified
- Sourcify/Blockscout for 0x722475130509a730206658210e2d5b43ed97a676: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: not affected. LESSONS.md (2026-12-09, reader-27): an ECDSA-first checker changes behavior for accounts with code under EIP-8151.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #1042), replacing a not-affected line that missed the ECDSA-first order.

### Questions

- Who are the stored signers, and who can replace them? The functions are unverified and not decoded.
- What do the signed calls move? The vault holds nothing at the block.
