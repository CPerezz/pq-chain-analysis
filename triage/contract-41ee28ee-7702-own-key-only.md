---
id: contract-41ee28ee-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x41ee28ee05341e7fdddc8d433ba66054cd302ca1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x41ee28ee05341e7fdddc8d433ba66054cd302ca1#code
  proxy_of:
  copies: 2
  family: '0xe27fb8d228a62745ad066e2a6c285a9a03beea1302d8ecc73d4b1fea3e36da40'
  upgradeable:
  admin:
value:
  usd: 8977
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  is: delegation
  target: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  says: the account's code is an EIP-7702 delegation to 0xd452e4fb
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  is: 153084
  says: the account's nonce is 153084
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  is: '692714670793520518'
  says: the account holds 0.6927 ETH
  for:
  - evidence-3

- id: sel
  bytecode: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  has: 'ab98c5f8'
  says: the delegate dispatches the signed path 0xab98c5f8
  for:
  - evidence-2
- id: no1271
  selector: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 function
  for:
  - notes

- id: relay
  bytecode: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  has: 9ccc2f3ecde026230e11a5c8799ac7524f2bb294
  says: the signed path names one fixed caller
  for:
  - what
  - evidence-1
  - justification
- id: relaycode
  code: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  is: contract
  says: the fixed caller is a contract
  for:
  - notes
- id: execsel
  bytecode: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  has: 1e1bff3f
  says: the delegate has a function that sets executors
  for:
  - evidence-2

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the bytecode checks back the signed path and its relayer the card describes; the open question on executors keeps it a candidate"
  claims: "ecca6247fa4e15d8831cf40a4968178ec2138d78d58f52ca64739c20a47d6364"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its signed calls, relayed by one fixed contract, need a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- Its [delegate](https://etherscan.io/address/0xd452e4fbff356ca74463b9de654aec4f61c9e311#code) runs the account's signed calls only from one fixed contract, and only with a signature that recovers to the account.
- Its [delegate](https://etherscan.io/address/0xd452e4fbff356ca74463b9de654aec4f61c9e311#code) is unverified bytecode that also lets executors the account names act for it.
- The [account](https://etherscan.io/address/0x41ee28ee05341e7fdddc8d433ba66054cd302ca1) delegates to this code, has nonce 153084 and holds 0.6927 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xd452e4fbff356ca74463b9de654aec4f61c9e311. From the decompiled code: the account's signed path, 0xab98c5f8, runs only for the fixed caller 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 and requires a 65-byte signature that recovers, with ecrecover, to the account's own address. The account itself can also mark executors (0x1e1bff3f, event ExecutorSet), which may then act for it; the delegate refuses to run at its own address or on another chain. As a delegation the account keeps recovering under EIP-8151; as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xd452e4fbff356ca74463b9de654aec4f61c9e311)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x41ee28ee05341e7fdddc8d433ba66054cd302ca1: not verified
- Sourcify/Blockscout for 0xd452e4fbff356ca74463b9de654aec4f61c9e311: not verified
- value at block 26,590,000: 0.69 ETH + 2 priced tokens = $8,977
- Delegated accounts: 2 accounts delegate to 0xd452e4fb at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.69 ETH + 2 priced tokens = $8,977.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

### Questions

- Which executors this account has set, if any, was not read: the executor mapping's slot is not established. An executor would keep acting after a migration.
