---
id: contract-86f1d263-rotate-signer-before-migrating
format: 2
title: Uninitialized token sale's signed paths are closed with no owner
status: candidate
severity: INFORMATIONAL
justification: The sale is uninitialized at the block, so no signature is checked and nothing breaks by migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x86f1d263903b9b764fc0f7f939df93ee5549b12a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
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
  bytecode: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  has: 60015afa
  says: the code calls the ecrecover precompile twice, in one shared recovery helper
  for: [what, evidence-1]
- id: meta-tx
  selector: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code has the meta-transaction pattern, whose signature is recovered against a named user
  for: [what]
- id: kyc
  selector: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  fn: kycNonces(address)
  says: the code tracks per-user KYC nonces, so a signed approval path exists beside the meta-transaction one
  for: [notes]
- id: uninitialized
  storage: "0x86f1d263903b9b764fc0f7f939df93ee5549b12a"
  slot: "0x00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "slot 0 is zero at the block, and owner() reads the zero address: the sale is not initialized"
  for: [what, evidence-2, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L20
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

This unverified token sale (phased buys, KYC nonces, meta-transactions) is uninitialized at the block: its owner,
KYC signer and sale parameters are all unset, so no signature is checked and nothing breaks by migration. Once
initialized, its signed paths stop for a key whose account takes real code.

## Evidence

- The [code](https://etherscan.io/address/0x86f1d263903b9b764fc0f7f939df93ee5549b12a#code) calls the ecrecover
  precompile in a shared helper and carries `executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)` and
  `kycNonces(address)`.
- `owner()` reads the zero address and slots 0 to 3 are all zero at block 26,590,000: not initialized. ([the account](https://etherscan.io/address/0x86f1d263903b9b764fc0f7f939df93ee5549b12a))

## Reviewer notes

### Mechanism

The dispatch decodes to `initialize(address,address,address,address,address)`, `executeMetaTransaction`,
`getNonce(address)`, `kycNonces(address)`, `phaseInfo(uint256)`, `totalPhases()`, `tokensToBeSold()`,
`minBuyTokens`/`maxBuyTokens`, `setBuyLimits(uint256,uint256)`, `setOracleMaxDelay(uint256)`, `ETHOracle()`,
`receiverAddress()`, `getChainID()` and `withdrawToken(address)`/`withdrawFunds()`, plus selectors no signature
database names. One shared OZ-ECDSA helper (two ecrecover sites) serves the meta-transaction and the KYC approval
paths. At the block nothing is set: the sweep's eq_storage read found the recovery compared against a value that is
zero today. `initialize` was not traced far enough to tell who may run it.

### Checks

- eth_getCode at block 26,590,000: 10,837 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x86f1d263903b9b764fc0f7f939df93ee5549b12a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- owner() at block 26,590,000: the zero address; storage slots 0 to 3 all zero

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).

### Questions

- Who can call `initialize`, and what do its five addresses name (owner, KYC signer, token, treasury, oracle)? The
  bytecode was not resolved that far.
- Once initialized, what do the signed paths gate (buys, KYC approval) and which key does each compare against?
