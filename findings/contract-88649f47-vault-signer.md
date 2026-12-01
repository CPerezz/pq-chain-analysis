---
id: contract-88649f47-vault-signer
format: 2
title: Binance Wallet vault trusts a backend ECDSA key a quantum computer could forge
status: candidate
severity: LOW
justification: ROLE_ADMIN holder 0xAD1B7C3A can revoke ROLE_SIGNER from its signer with one call; the signer cannot
  do it itself.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88649f4743a758171077b98ee2003f1989b1615a'
  code: decompiled
  code_url: code/0x814af4e7dae3c148e1a0c40206eb3c94a4f60067a7eef63b52ee81693a4407be.sol
  proxy_of: '0x471a8de3eec36775d230070f9704cc86bf0f360d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 622657
  whose: operator
  basis: held
activity:
  txs_90d: 14925
impact: funds-loss
action: Have 0xAD1B7C3A call revokeRole on ROLE_SIGNER for 0x6fa9e206 before the signer's key is at risk.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x471a8de3eec36775d230070f9704cc86bf0f360d'
  has: 82805260015afa15
  says: the implementation calls the ecrecover precompile (address 1) with GAS before branching on success
  for:
  - evidence-1
  - justification
  - what
- id: role-signer-n
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: 1
  says: ROLE_SIGNER has exactly one member
  for:
  - evidence-2
  - justification
  - what
- id: role-signer-m
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - 0
  is: '0x6fa9e206217e6ce7535257e44f03d23acb3044ad'
  says: the one ROLE_SIGNER member is 0x6fa9e206…
  for:
  - evidence-2
  - justification
  - what
- id: swap-tx
  tx: '0x36ab57e3537f77806cb27ef81e53e3158a642bcd4894b7b8421a99e16b013cba'
  to: '0x88649f4743a758171077b98ee2003f1989b1615a'
  ok: true
  says: a swap call to this vault succeeded, recovering the ROLE_SIGNER address, which reveals its public key
  for:
  - evidence-2
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88649f4743a758171077b98ee2003f1989b1615a'
  is: 566270515854
  says: the vault holds about 566,270 USDT
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88649f4743a758171077b98ee2003f1989b1615a'
  is: 56898300274
  says: the vault holds about 56,898 USDC
  for:
  - what
  - whose
- id: paused
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: paused()(bool)
  is: true
  says: the vault is paused at the block
  for:
  - what
- id: unpause-admin
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  data: '0x3f4ba83a'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000deaddf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  says: unpause reverts for a non-admin, naming the ROLE_ADMIN id
  for:
  - what
- id: admin-member
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - 0
  is: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  says: the ROLE_ADMIN member is 0xAD1B7C3A…
  for:
  - action
  - justification
- id: revoke-signer
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  data: '0xd547741f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca400000000000000000000000006fa9e206217e6ce7535257e44f03d23acb3044ad'
  from: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  is: 0x
  says: a call from the ROLE_ADMIN holder to revokeRole(ROLE_SIGNER, 0x6fa9e206…) succeeds at the block
  for:
  - action
  - justification
- id: signer-cannot-revoke
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  data: '0xd547741f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca400000000000000000000000006fa9e206217e6ce7535257e44f03d23acb3044ad'
  from: '0x6fa9e206217e6ce7535257e44f03d23acb3044ad'
  reverts_with: '0xe2517d3f0000000000000000000000006fa9e206217e6ce7535257e44f03d23acb3044addf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  says: the signer itself cannot call revokeRole (ROLE_ADMIN only)
  for:
  - justification
- id: admin-nonce
  nonce: '0xad1b7c3a742114e9724f5dfc76221c1bfac38bcb'
  min: 1
  says: the ROLE_ADMIN holder is a live EOA that has sent transactions
  for:
  - action
- id: upg-role0
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  data: '0x4f1ef286000000000000000000000000471a8de3eec36775d230070f9704cc86bf0f360d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  says: upgradeToAndCall reverts for a non-admin, naming role 0x00 (DEFAULT_ADMIN_ROLE)
  for:
  - evidence-3
- id: admin0-member
  call: '0x88649f4743a758171077b98ee2003f1989b1615a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9'
  says: the one DEFAULT_ADMIN_ROLE member is 0x9fa1E9f1…
  for:
  - evidence-3
- id: admin0-nonce
  nonce: '0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9'
  min: 1
  says: the DEFAULT_ADMIN_ROLE holder is a live EOA that has sent transactions
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review16)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: RefuterB45c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-rated for consistency with sibling 0xa7323e45: relayed swaps are authorised by one ROLE_SIGNER''s
    ECDSA key; the ROLE_ADMIN holder 0xAD1B7C3A (a live EOA) can revoke ROLE_SIGNER with one revokeRole call (checked
    at the block), closing the forgeable path by a setting: LOW (previously settled MEDIUM because the admin upgrades).
    Refuter agreed.'
related: []
---

## What happens

This vault holds about 566k USDT and 57k USDC, swapped for recipients named in orders. A relayer submits an order; the vault recovers its ECDSA signer and requires the one stored signer, which has signed on chain. The vault is paused; an admin key alone can unpause it.

## Evidence

- The [implementation](https://etherscan.io/address/0x471a8de3eec36775d230070f9704cc86bf0f360d#code) calls the ecrecover precompile before letting a swap proceed.
- The [one ROLE_SIGNER member](https://etherscan.io/address/0x6fa9e206217e6ce7535257e44f03d23acb3044ad) is the signer a traced swap recovered.
- The [one DEFAULT_ADMIN_ROLE member](https://etherscan.io/address/0x9fa1e9f10ba1d9ce014196626067fe4af3e237d9) can call upgradeToAndCall directly.

## Reviewer notes

### Mechanism

ERC1967 proxy over implementation 0x471a8de3 (AccessControlEnumerableUpgradeable + UUPS). Swap entry 0x3271ba8d is reachable only from ROLE_RELAYER callers; its path recovers an EIP-712 order signer with the ecrecover precompile (GAS STATICCALL to address 1 at implementation offset 0x2b79) and reverts InvalidSignature(address) when the recovered address is not the stored signer, then the vault pulls tokenIn and swaps through getRouter(). ROLE_SIGNER (0x2aeb38be…) has exactly one member, 0x6fa9e206217e6ce7535257e44f03d23acb3044ad, a code-less EOA (own nonce 0: it never sends a transaction, only signs) that was the address recovered in the traced swap tx 0x36ab57e3 (block 26,301,290, succeeded); one such valid ECDSA recovery already reveals its public key. A quantum attacker forging that key can sign an order that routes the vault's USDT/USDC to any recipient, submitted by any of the 20 relayer addresses. The vault is paused (paused()=true); unpause (selector 0x3f4ba83a) reverts for a non-admin with AccessControlUnauthorizedAccount naming the ROLE_ADMIN id, whose one member 0xAD1B7C3A… (an EOA, nonce 4) can call it. upgradeToAndCall needs DEFAULT_ADMIN_ROLE (role id 0x00), whose one member 0x9fa1E9f10bA1D9CE014196626067FE4af3E237D9 (an EOA, nonce 1) can call it directly to replace the signer check, so the fix is one key's upgrade, not a protocol change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: the only ecrecover site in the runtime (offset 0x2b79) is reached only from the swap selector 0x3271ba8d, with no code-size or ERC-1271 call on that path.
- Ruled out: the signature being checked only in the same call that uses it, so it could be PQ-15/PQ-19 instead: there is no separate earlier acceptance of the order by another party; the relayer's call and the signature check happen in the same transaction, so PQ-4 (operator key) is the fit, as the first-study row keeps.
- Ruled out: a path-closed/dormant disproof: the vault is paused, but ROLE_ADMIN's live EOA key can unpause it (reverts_with check), so the finding stands and the card notes the pause.
- Ruled out: users acting through this vault: the tokens swapped are the vault's own inventory, not depositors' funds a user could claim back.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
