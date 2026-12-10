---
id: contract-034e1443-oracle-signers
format: 2
title: Oracle's certified calls refuse signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a bound signer moves its account to real code; who can replace signers is not established.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x034e144322baace2d4461f420e88d07e4d03c6ff"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x034e144322baace2d4461f420e88d07e4d03c6ff#code
  proxy_of:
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
- id: lib-slot
  storage: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  slot: '0x2'
  is: '0x00000000000000000000000049238826361cc369e23619c513cfc240a5d8cbd2'
  says: the oracle's storage slot 2 names the shared library 0x49238826
  for:
  - what
  - evidence-2
- id: dcall-sel
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: 63216f28a560e11b
  says: the oracle builds the library selector 0x42de514a for its delegatecall
  for:
  - what
  - evidence-2
- id: dcall-err
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: '536861726564206c6962726172792063616c6c206661696c65642e'
  says: the oracle's code reverts with 'Shared library call failed.' when the library call fails
  for:
  - evidence-2
  - notes
- id: lib-sel
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 6342de514a
  says: the library has the function 0x42de514a the oracle calls
  for:
  - what
  - evidence-1
- id: lib-ecrecover
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the library calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
  - evidence-1
  - justification
- id: lib-mismatch
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: '5369676e65722061646472657373206d69736d617463682e'
  says: the library rejects a recovered address that is not the bound one
  for:
  - what
  - evidence-1
  - justification
- id: lib-binding
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: '4d697373696e67207369676e65722062696e64696e672e'
  says: the library looks the signer up in a binding and rejects a signer with none
  for:
  - what
  - notes
- id: lib-no1271
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: lib-no1271-shift
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 0b135d3f
  absent: true
  says: the library does not build the isValidSignature selector by shifting either
  for:
  - what
  - evidence-1
- id: oracle-no1271
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: 1626ba7e
  absent: true
  says: the oracle's own code holds no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- who: "parithosh:01a257b2-5531 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified Lyquor oracle runs its certified calls through a shared library that recovers each signer with ECDSA and compares it with a bound address, with no ERC-1271 path. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [shared library](https://etherscan.io/address/0x49238826361cc369e23619c513cfc240a5d8cbd2#code) calls ecrecover and reverts with "Signer address mismatch."; it has no isValidSignature call.
- The [oracle](https://etherscan.io/address/0x034e144322baace2d4461f420e88d07e4d03c6ff#code) keeps that library in storage slot 2 and delegatecalls its function 0x42de514a.

## Reviewer notes

### Mechanism

The oracle (15,486 bytes, unverified; heimdall 0.9.2 disassembly) handles a certified call in the function behind selector 0xbe713fd2: it loads the library address from slot 2 (pc 0x1309), checks it has code ("Missing shared library.", "Shared library is not deployed."), and delegatecalls it with selector 0x42de514a (pc 0x1f15). In the library 0x49238826 (9,913 bytes, unverified) that function reads a signer binding (a staticcall with selector 0xf37dfab5, pc 0x1a5a; "Missing signer binding."), recovers a secp256k1 address with ecrecover (pc 0x1b7f, all remaining gas) and requires it to equal the bound address ("Signer address mismatch."). Neither contract calls isValidSignature, so under EIP-8151 a bound signer whose account has real code is not recovered and the certified call reverts. Row 158, 0x45cc82ca1d2fae6021b29bba4046586cb3983df2, runs the same runtime code and names the same library in slot 2.

### Checks

- eth_getCode at block 26,590,000: 15,486 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x034e144322baace2d4461f420e88d07e4d03c6ff: not verified; Etherscan lists no source for it or the library
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The library is the only code on this path that recovers a signature: the oracle has no ecrecover call of its own (no call to address 1 in its disassembly).
- The reader's reading of XATU's traces through block 26,590,000 (not re-run by a check): the oracle and row 158 were created by 0x82144e00 and called only directly, by 0x82144e00 and 0xf28f8a9a, with selectors 0x80bdb911, 0x7d6626c9, 0x6bfbbe60, 0x06b2c419 and 0xeddfc069; none delegatecalled the library, so no certified call (0xbe713fd2) has run yet.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #1042, rows 157 and 158).

### Questions

- Who are the bound signers, and who can change the committee or the signer bindings? The code holds strings for committee changes and a creator-only guard ("Only creator can call this method."), but the functions are unverified and not decoded; until that is known the card names no action.
- What does a certified call move or gate? The oracle holds nothing at the block.
