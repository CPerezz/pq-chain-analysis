---
id: contract-9a5a36fb-rotate-signer-before-migrating
format: 2
title: Claim distributor's signed claims stop if its signer's account moves to code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the same key owns and can rotate the signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before replacing the signer account's delegation with real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639"
  has: 60015afa
  says: the code calls the ecrecover precompile, and the recovered value is compared with the address read from slot 2
  for: [what, evidence-1]
- id: signer
  call: "0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639"
  fn: signer()(address)
  is: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
  says: the stored signer at the block (slot 2)
  for: [what, evidence-1]
- id: signer-code
  code: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
  is: delegation
  says: the signer's account is an EIP-7702 delegation, which still recovers under EIP-8151
  for: [what, justification]
- id: owner
  call: "0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639"
  fn: owner()(address)
  is: "0x271d6947ca39cc7f05f8273eb8f34850deb59986"
  says: the signer is also the owner, so both the signed path and the rotation die with one migration
  for: [notes]
- id: set-signer
  selector: "0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639"
  fn: setSigner(address)
  says: the code has a function that sets the signer
  for: [action]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L11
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

This claim distributor pays signed, nonce-tracked claims recovered against its stored `signer`. If the signer's
account takes real code, the recovery fails and claims stop; the signer is also the owner, so the rotation and the
owner rescues die with it unless a new signer is set first.

## Evidence

- The [code](https://etherscan.io/address/0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639#code) calls the ecrecover
  precompile and compares the result with the value read from storage; `signer()` reads that slot.
- `signer()` and `owner()` are the same account at the block, an EIP-7702 delegation today. ([the account](https://etherscan.io/address/0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639))

## Reviewer notes

### Mechanism

The dispatch table decodes to the same functions as the family card `contract-4a1af4fb-rotate-signer-before-migrating`
(`signer()`, `setSigner(address)`, `owner()`, `transferOwnership(address)`, `renounceOwnership()`,
`isNonceUsed(uint256)`, `usedNonces(uint256)`, `recoverTokens(address,address,uint256)`, `recoverNative(address,uint256)`,
`MAX_RECIPIENTS()`), a recompiled deployment of the same claim distributor with a different code hash. The signed flow
hashes a personal-sign prefix over the claim, recovers with ecrecover and requires the signer read from slot 2,
consuming a per-claim nonce, then pays the recipients. Under EIP-8151 the signer's EIP-7702 delegation still recovers;
replacing the delegation with real code stops claims and, with owner the same key, every rescue path.

### Checks

- eth_getCode at block 26,590,000: 4,133 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x271d6947ca39cc7f05f8273eb8f34850deb59986
- Sourcify/Blockscout for 0x9a5a36fb5ec1e21bdd6223cc9aa2de9e5feb1639: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- signer() and owner() at block 26,590,000: the same 0x271d6947…, whose code is the 23-byte EIP-7702 designator for
  delegate 0x3e515544f8d8293b0a353e10ff3b7ca03b52f35b
- storage slot 1 (the reentrancy guard) is 1; slot 2 is the signer

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
