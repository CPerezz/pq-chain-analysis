---
id: contract-94d02de6-signed-shortcut-lost
format: 2
title: Owner's signed NFT mint approvals stop counting once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner can still mint by calling directly; only mints that carry its signature stop counting.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  code: bytecode
  code_url: https://etherscan.io/address/0x94d02de6ab5e5944bb02c1f1bc9211d783657899#code
  copies: 8
  family: 07bd87c638441686c7fa7ec0b8be0d85
  upgradeable: 'no'
  admin: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mint by direct calls from the owner account once it takes real code, or hand ownership to a signing key
  first.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: a call to precompile 1 (ecrecover) that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerskip
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x60095461010090046001600160a01b03168061145e611092565b6001600160a01b031614610c1357'
  says: the caller is compared with the stored owner; if equal the signature check is skipped
  for:
  - action
  - justification
  - what
- id: cmp
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x816001600160a01b0316816001600160a01b03161461156e57'
  says: the recovered address is compared with another address and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x4e616e616b7573614e46543a6d696e74206e6f74207369676e6564206279'
  says: the revert text says the mint is not signed by the owner
  for:
  - what
- id: noerc1271
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent, so no signer-contract path exists
  for:
  - what
- id: slot9
  storage: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  slot: '0x9'
  is: '0x000000000000000000000000000000000000005deb791729e8b1ff6a4299a58ffc464bffe01e8300'
  says: slot 9 holds the owner's address (bits 8-167) and paused false (low byte)
  for:
  - evidence-1
- id: owner
  call: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  fn: owner()(address)
  is: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
  says: owner() returns this account
  for:
  - evidence-1
  - what
- id: ownercode
  code: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x5deb791729e8b1ff6a4299a58ffc464bffe01e83'
  is: 121
  says: the owner account has sent 121 transactions
  for:
  - evidence-2
- id: paused
  call: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-2
- id: xfer
  selector: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  fn: transferOwnership(address)
  says: transferOwnership exists in the code
  for:
  - action
- id: xferbody
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x5b610e34610efa565b'
  says: transferOwnership first runs the owner-only check at 0x0efa
  for:
  - action
- id: ownerfn
  bytecode: '0x94d02de6ab5e5944bb02c1f1bc9211d783657899'
  has: '0x5b610f02611092565b6001600160a01b0316610f236009546001600160a01b036101009091041690565b6001600160a01b0316146108'
  says: the owner-only check compares the caller with the stored owner
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Owner''s signed NFT mint approvals stop counting once its account takes real code. The NFT contract
    accepts a mint when its owner signed the mint data with ECDSA, or when the owner calls it directly. If the owner''s
    account takes real code, its signatures stop counting, but it can still mint by calling directly; an EIP-7702
    delegation keeps working. Mint by direct calls from the owner account once it takes real code, or hand ownership
    to a signing key INFORMATIONAL PQ-19 (candidate), moved from the old entry. Refuter unsure, objections kept
    as the reader''s notes, none a failing part: activity: card header says 0 calls in 90 days, the study''s row
    says 1 call (last 2026-10-23); I could not read which is true with a gateway that refuses wide log scans; dormancy:
    value is $0 and the header shows no call in 90 days, so either AGENTS.md''s drop rule applies (no finding) or
    the card must state the contract is dormant; its sentences speak as if it is running.'
related: []
---

## What happens

The NFT contract accepts a mint when its owner signed the mint data with ECDSA, or when the owner calls it directly. If the owner's account takes real code, its signatures stop counting, but it can still mint by calling directly; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0x94d02de6ab5e5944bb02c1f1bc9211d783657899#code) recovers the signature with ecrecover and compares it with the stored owner.
- The [owner](https://etherscan.io/address/0x5deb791729e8b1ff6a4299a58ffc464bffe01e83) is an account with no code that has sent 121 transactions; the contract is not paused.

## Reviewer notes

### Mechanism

Two entry points (selectors 0x2bb65084 and 0x5e73ea34) each require not paused (slot 9, low byte) and then call one helper (code at 0x1356). The helper requires the nft id to be above zero and the token uri non-empty; then, if the caller (_msgSender, which honours a trusted forwarder at 0xccb6a41b93a6c326a91652ca816be6a9faeac1b9) equals the owner (slot 9, bits 8-167), it returns. Otherwise it hashes the mint data as EIP-712, recovers it with OpenZeppelin ECDSA (the only STATICCALL to precompile 1, at 0x23f7, forwarding all gas) and requires the recovered address to equal the owner, else reverts 'mint not signed by owner'. The owner is replaced only by transferOwnership (0xf2fde38b, owner-only, new owner non-zero). Code is unverified; read from bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: ERC-1271: the bytecode has no isValidSignature selector (0x1626ba7e), so an owner with real code is not asked.
- Ruled out: Direct path: the owner calling itself mints without a signature, so this is a signed shortcut that is lost, not a lockout.
- Ruled out: Fixed gas: the recovery forwards all gas (GAS before STATICCALL), so it does not fail on price alone.
- Ruled out: The trusted forwarder 0xccb6a41b93a6c326a91652ca816be6a9faeac1b9 can make the caller read as any address; its own signature check is another contract and was not read.
- Ruled out: Held value: the contract holds no ETH and no priced tokens, so no funds are at stake here.

### Questions

- Who submits mints that carry the owner's signature (the team's own service or buyers)? Only event logs would show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
