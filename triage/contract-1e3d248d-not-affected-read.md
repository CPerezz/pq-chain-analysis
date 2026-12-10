---
id: contract-1e3d248d-not-affected-read
format: 2
title: Fiat-token authorizations check code before ECDSA, so migration changes nothing
status: candidate
severity: LOW
justification: Not affected; the helper asks ERC-1271 whenever the signer has code, so a migrating user keeps the check.
category: quantum-exposure
pattern: PQ-13
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1e3d248ddef38daa90d93a398084b2cb1c983ae8"
  name: "fiattokenv2_2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d8b40fb66cb5ff5127f9003347a0f0e0eba4b86#code
  proxy_of:
  copies: 1
  family: "0x153e96de7151b3f0d79fa5e835bd29c9bf87298c9607ab44290418ce28381f2c"
  upgradeable:
  admin: "0x1de8c605ba0f8eb78477d19d5cb8a37b609bdec5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: source
checks:
- id: helper-src
  source: "0x1d8b40fb66cb5ff5127f9003347a0f0e0eba4b86"
  file: contracts/util/SignatureChecker.sol
  lines: [38, 47]
  has: "if (!isContract(signer)) {"
  says: the signature helper checks the signer's code first and only then recovers with ecrecover
  for: [what]
- id: auth-selectors
  bytecode: "0x1e3d248ddef38daa90d93a398084b2cb1c983ae8"
  has: "e3ee160e"
  says: the token dispatches transferWithAuthorization beside receiveWithAuthorization and cancelAuthorization
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-13
reviews: []
related: []
---

## What happens

This fiat-token instance checks its signed transfer authorizations through a helper that asks ERC-1271 whenever the signer's address has code and recovers with ecrecover only for a keyless signer. A user whose account takes real code moves to the ERC-1271 branch; nothing breaks.

## Evidence

- The [helper](https://etherscan.io/address/0x1d8b40fb66cb5ff5127f9003347a0f0e0eba4b86#code) checks isContract(signer) before recovering.
- The token's [bytecode](https://etherscan.io/address/0x1e3d248ddef38daa90d93a398084b2cb1c983ae8#code) carries the EIP-3009 authorization selectors.

## Reviewer notes

### Mechanism

The account is a standalone fiat-token-style deployment (transferWithAuthorization 0xe3ee160e, receiveWithAuthorization 0xef55bec6, cancelAuthorization 0xb7b72899, pause, blacklist) whose signature checks route through the SignatureChecker helper 0x1d8b40fb66cb5ff5127f9003347a0f0e0eba4b86 (its address is a constant in the token's code, which is how the scan grouped the row). The helper (source.sol lines 38-47) runs isContract(signer) first: a signer with code is asked through ERC-1271, and ecrecover runs only for a keyless signer, whose recovery EIP-8151 does not change. Under EIP-8151 the token's behaviour is unchanged; the direct transfer stays beside the signed one.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
