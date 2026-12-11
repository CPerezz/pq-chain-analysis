---
id: contract-0895f267-rotate-signer-before-migrating
format: 2
title: Registry's signed entry may stop if its trusted signer takes code
status: candidate
severity: INFORMATIONAL
justification: A migration notice at most; whose key the signed entry trusts, and in which order it checks, is not yet decoded.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0895f267471ca654795cf2d341cda888538ae483"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0895f267471ca654795cf2d341cda888538ae483#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x14eb1b35cd2da4a1940bca21845a11f408357889"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x0895f267471ca654795cf2d341cda888538ae483"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout
  for: [what, evidence-1]
- id: issuer-setter
  selector: "0x0895f267471ca654795cf2d341cda888538ae483"
  fn: setTokenIssuer(address,address)
  says: the code has a role-gated setter that writes two contract-wide addresses (the token registry and one more), not a signer per token
  for: [notes]
- id: attest
  selector: "0x0895f267471ca654795cf2d341cda888538ae483"
  fn: attest(bytes32,uint8,uint64,bytes32,bytes32,string)
  says: the code has attest, which does not reach the ecrecover call; the signed entry is 0x513a5051
  for: [notes]
- id: signed-entry
  bytecode: "0x0895f267471ca654795cf2d341cda888538ae483"
  has: 63513a5051
  says: the code dispatches 0x513a5051(uint256,uint64,uint256,uint256,uint256,bytes), which reaches the ecrecover call
  for: [what, evidence-1]
- id: admin
  call: "0x0895f267471ca654795cf2d341cda888538ae483"
  fn: defaultAdmin()(address)
  is: "0x14eb1b35cd2da4a1940bca21845a11f408357889"
  says: the default admin (a Safe proxy, 123 bytes of code) at the block
  for: [what, evidence-2, justification]
- id: guard
  call: "0x0895f267471ca654795cf2d341cda888538ae483"
  data: "0x32121d2a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222"
  from: "0x000000000000000000000000000000000000c0de"
  reverts_with: "0xe2517d3f"
  says: a simulated setTokenIssuer from a non-role caller reverts with AccessControlUnauthorizedAccount
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L432
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified registry of entities, instruments and attestations recovers a signature with the ecrecover precompile in one state-changing function, 0x513a5051. Which address the recovered signer must match, and whether a signer with code is asked through ERC-1271 first, is not yet decoded.

## Evidence

- The [code](https://etherscan.io/address/0x0895f267471ca654795cf2d341cda888538ae483#code) carries `setTokenIssuer(address,address)`, `registerEntity`, `revokeEntity`, an ecrecover callsite and the signed entry 0x513a5051.
- `defaultAdmin()` reads 0x14eb1b35…7889, a Safe proxy, and a simulated setTokenIssuer from a non-role caller reverts with AccessControlUnauthorizedAccount at block 26,590,000 ([the account](https://etherscan.io/address/0x0895f267471ca654795cf2d341cda888538ae483)).

## Reviewer notes

### Mechanism

The contract is a legal/issuer registry for tokens: entities register (registerEntity, getEntity, entityStatus with revocation), instruments link to entities (LINK_INSTRUMENT_TYPEHASH, getInstrument), and attestations carry legal-opinion-style evidence (MissingEvidence, MissingLegalOpinion, InvalidLevel). AccessControl roles: DEFAULT_ADMIN_ROLE, PAUSER_ROLE, REVOKER_ROLE, VERIFIER_ROLE; OZ Ownable2Step-style default-admin delay setters beside them. setTokenIssuer(address,address) writes two contract-wide addresses (slot 18, read by tokenRegistry(), and slot 19), not a key per token. Read from bytecode: attest does not reach the ecrecover call. Only 0x513a5051(uint256,uint64,uint256,uint256,uint256,bytes) and the view 0x73ca3238(uint256,bytes,bytes,uint256) do; 0x513a5051 also writes per-user nonces (slot 6). An outgoing ERC-1271-shaped call (code offset 14424) sits on the same path.

### Checks

- eth_getCode at block 26,590,000: 18,748 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source
- tokenRegistry() reads 0x144d624a…a3ca; the admin Safe proxy's masterCopy matches the common Safe singleton
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: second reading on #1553: setTokenIssuer is not a per-token signer and attest does not recover; the signed entry is 0x513a5051; question narrowed.

### Questions

- In 0x513a5051, which address must the recovered signer equal: a stored role or issuer, or a user named in the call (then PQ-16, PQ-19 or PQ-21, not PQ-17)? And does the ERC-1271 call at code offset 14424 run before ECDSA for a signer with code (then not affected)?
