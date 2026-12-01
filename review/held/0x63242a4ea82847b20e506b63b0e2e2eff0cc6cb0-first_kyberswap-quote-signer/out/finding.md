---
id: contract-63242a4e-kyberswap-quote-signer
format: 2
title: KyberSwap executor trusts ECDSA quote signers its admin can revoke
status: candidate
severity: LOW
justification: 'LOW: the default admin, one live account, can revoke the signer role by a call; the executor holds
  only dust.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  project: kyberswap
  code: decompiled
  code_url: code/0xfc0f2df2614d0de542805849c0a1905dc417b15ff306a72c9656c4016a7da98d.sol
  copies: 1
  admin: '0x697161a9ece8afd6ae30946d790077050f993cbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 100
impact: funds-loss
action: Revoke SIGNER_ROLE from ECDSA keys and grant it only to a post-quantum signer, or retire this executor.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  has: 60015afa
  says: the runtime calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the executor has no ERC-1271 path
  for:
  - evidence-1
  - what
- id: role
  call: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: the executor defines SIGNER_ROLE
  for:
  - action
  - what
- id: callbytes-open
  call: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  data: '0xd9c4535700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x3b99b53d'
  says: a plain caller reaches callBytes' decoding, not an access-control error
  for:
  - what
- id: admin
  call: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  fn: defaultAdmin()(address)
  is: '0x697161a9ece8afd6ae30946d790077050f993cbc'
  says: the default admin is 0x697161a9...
  for:
  - justification
- id: admin-eoa
  code: '0x697161a9ece8afd6ae30946d790077050f993cbc'
  is: empty
  says: the admin is a plain account
  for:
  - justification
- id: admin-live
  nonce: '0x697161a9ece8afd6ae30946d790077050f993cbc'
  min: 328
  says: the admin is live
  for:
  - justification
- id: revoke-admin
  call: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000002'
  from: '0x697161a9ece8afd6ae30946d790077050f993cbc'
  is: 0x
  says: the admin can revoke SIGNER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-other
  call: '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: nobody else can
  for:
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0'
  is: '1'
  says: the executor holds 1 wei
  for:
  - justification
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review13 (re-read KEM hook source on Sourcify; signer, owner and admin reads; executor call path)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews: []
related: []
---

## What happens

Anyone can call the executor's callBytes; before acting on a quote it checks a deadline, a rate bound and an ECDSA signature by a signer-role holder, with no ERC-1271 path. A quantum attacker who recovers a signer key can sign quotes it accepts, until the admin revokes that key's role.

## Evidence

- The [runtime code](https://etherscan.io/address/0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0#code) calls the ecrecover precompile and has no isValidSignature.
- [revokeRole](https://etherscan.io/address/0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0#code) succeeds from the default admin and reverts from any other caller.

## Reviewer notes

### Mechanism

Unverified executor (AccessControlDefaultAdminRules). callBytes (0xd9c45357) has no caller check: a plain address gets past the entry to a calldata length error (0x3b99b53d), not an access error. It sets a transient reentrancy lock, checks a deadline against block.timestamp and that the amount lies inside a quoted range, hashes the quote and recovers the signer with ecrecover (STATICCALL to 0x01), and the recovered address is checked against SIGNER_ROLE (a decompiler reading; the comparison was not traced byte by byte). The router MetaAggregationRouterV2 (0x6131b5fa...) called it in recovering transactions (e.g. 0xca21cf03...). defaultAdmin is 0x697161a9..., a plain account with 328 transactions, delay 0; revokeRole(SIGNER_ROLE) from it succeeds, so one operator can turn the signed path off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Ruled out: pooled funds in the executor: it holds 1 wei of ETH and dust tokens.
- Ruled out: the KEM hook named in the old claim: it is a different contract, not this address.

### Questions

- Which addresses hold SIGNER_ROLE at block 26,438,999 (RoleGranted/RoleRevoked logs of 0x63242a4e for role 0xe2f4eaae...)?
- What a forged quote moves: the users' swap amounts routed through the executor, or only the rate bound of a swap the user already signed? This sets whose money is at risk.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
