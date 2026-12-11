---
id: contract-2da9e2a1-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this unverified logic as real code'
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2da9e2a1a2657939370039691940027b15f98ae9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f#code
  proxy_of:
  copies: 5
  family: '0xe86f77a762a6dd13fe09fe59a78816670dc3d58013cef86e4f60df477023cc5e'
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0x2da9e2a1a2657939370039691940027b15f98ae9'
  is: 'delegation'
  target: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  says: 'the account''s code is an EIP-7702 delegation to 0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x2da9e2a1a2657939370039691940027b15f98ae9'
  is: 2
  says: 'the account''s nonce is 2'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x2da9e2a1a2657939370039691940027b15f98ae9']
  is: '77752860871555'
  says: 'the account holds 0.0001 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0xe25fb92d21a890efc63b5c5d9e646018835636517be272c61e91661af158e491'
  to: '0x2da9e2a1a2657939370039691940027b15f98ae9'
  ok: true
  says: 'the account''s call of the signed path 0xd651c384 succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  has: 'd651c384'
  says: 'the delegate dispatches the signed path 0xd651c384'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its signed function recovers a signer and accepts it only when it equals the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x2da9e2a1a2657939370039691940027b15f98ae9) ran its own signed call 0xd651c384, and the delegate's ecrecover result is compared with the address the code runs at.
- The [delegate](https://etherscan.io/address/0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0x2da9e2a1a2657939370039691940027b15f98ae9) has nonce 2 and holds 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x2b33f53b. 0xd651c384 decodes its arguments and a 65-byte signature, calls ecrecover (STATICCALL to 0x1) and compares the masked result with ADDRESS; on mismatch it reverts. 0x22882665 is a getter. There is no ERC-1271 selector and no fixed caller. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x2b33f53bcccb7b9d6655826d7d9f2e599c510b9f)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0.0001 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 5 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0xe25fb92d21a890efc63b5c5d9e646018835636517be272c61e91661af158e491 with cast run -t --quick: its ecrecover returned 0x2da9e2a1a2657939370039691940027b15f98ae9, then the call executed
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
