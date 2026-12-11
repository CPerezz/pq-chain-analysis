---
id: noroshiaccount-5363bbb0-rotate-signer-before-migrating
format: 2
title: NoroshiAccount's signatures stop if its NFT holder moves to code
status: candidate
severity: INFORMATIONAL
justification: The account trusts the bound NFT's holder as its signer; a migrated holder's key stops recovering until the NFT moves.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17"
  name: "NoroshiAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17#code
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
action: Move the bound NFT to a signer that keeps a plain key before migrating that signer's account to code.
evidence_level: source
checks:
- id: recover
  source: "0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17"
  file: contracts/NoroshiAccount.sol
  line: 180
  has: "ecrecover(hash, v, r, s) == signer"
  says: the account's ERC-1271 answers recover the holder's ECDSA signature and match it with the holder
  for: [what, evidence-1, justification]
- id: holder
  source: "0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17"
  file: contracts/NoroshiAccount.sol
  lines: [137, 144]
  has: "function owner() public view returns (address)"
  says: the signer is whoever holds the bound NFT, read live from the collection on the home chain
  for: [what, evidence-1]
- id: unbound
  call: "0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17"
  data: "0xfc0c546a"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "token() at the block returns zeros: no NFT is bound, no holder exists, and the signature path is closed"
  for: [what, evidence-2]
- id: bind-open
  source: "0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17"
  file: contracts/NoroshiAccount.sol
  line: 114
  has: "function bind(uint256 homeChain_, address collection_, uint256 tokenId_, uint256 scheme_, uint256 counter) external"
  says: anyone may bind the NFT this account derives from, which opens the signed path
  for: [justification]
- id: direct
  source: "0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17"
  file: contracts/NoroshiAccount.sol
  line: 336
  has: "function execute(address to, uint256 value, bytes calldata data, uint8 operation) external payable"
  says: the holder acts directly through execute with no signature, so nothing the holder does is locked
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L7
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

This token-bound account answers ERC-1271 checks with the bound NFT holder's ECDSA key, and lets that holder act
directly. If the holder's account takes real code, the recovery fails and the account stops answering until the NFT
moves; the holder's own calls through `execute` keep working.

## Evidence

- The [source](https://etherscan.io/address/0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17#code) recovers the holder's
  signature in `isValidSignature` and matches it with the holder read from the bound collection.
- No NFT is bound at block 26,590,000 (`token()` returns zeros): the signed path is closed today. ([the account](https://etherscan.io/address/0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17))

## Reviewer notes

### Mechanism

`owner()` is `ownerOf(tokenId)` on the bound collection (a live read on the home chain, the stored `sessionOwner`
away from it). `isValidSignature` verifies the holder's 65-byte signature with `ecrecover == signer` and falls back to
ERC-1271 on the holder's account when it has code; under EIP-8151 a migrated holder's key stops recovering, and the
fallback answers only if the holder's new code implements this account's `signable()` domain. `bind` is public: anyone
can bind the NFT this address derives from (keyless `derive()` recovers the account address from (chain, collection,
tokenId, scheme, counter)), which opens the signed path with the NFT's holder as the signer. The holder commands the
account through `execute` with no signature, so a migration locks nothing. The same address is also a
`7702-own-key-only` row of this file (file line 39, another task's scope).

### Checks

- eth_getCode at block 26,590,000: 16,061 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5363bbb0e97e7f5b86c40d747d071f0ae64a7e17: verified, name NoroshiAccount
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- token() at block 26,590,000: (0, 0x0000…0000, 0); owner() and sessionOwner() zero: unbound, no holder

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
