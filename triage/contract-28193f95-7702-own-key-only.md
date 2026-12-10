---
id: contract-28193f95-7702-own-key-only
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
  address: "0x28193f959ade8d9f183d3c4b88178bdbe00c8f69"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcee48864f882b5031c722be30d04bec41b56c79c#code
  proxy_of:
  copies: 1
  family: '0x07af3c1ad03d46ad80a8d7dcad1b556cb472d3bfac8a4877ab8d8a8f5f750d35'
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
  code: '0x28193f959ade8d9f183d3c4b88178bdbe00c8f69'
  is: 'delegation'
  target: '0xcee48864f882b5031c722be30d04bec41b56c79c'
  says: 'the account''s code is an EIP-7702 delegation to 0xcee48864f882b5031c722be30d04bec41b56c79c'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x28193f959ade8d9f183d3c4b88178bdbe00c8f69'
  is: 8
  says: 'the account''s nonce is 8'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x28193f959ade8d9f183d3c4b88178bdbe00c8f69']
  is: '382050627000'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x6750a6c16398fd1bb2dd147cf3bf5a0491c0594dbb2b55b3e7731cea145ba6eb'
  to: '0x28193f959ade8d9f183d3c4b88178bdbe00c8f69'
  ok: true
  says: 'a relayer''s call of the signed path 0x6171d1c9 on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0xcee48864f882b5031c722be30d04bec41b56c79c'
  has: '6171d1c9'
  says: 'the delegate dispatches the signed path 0x6171d1c9'
  for:
  - evidence-2
- id: 'no1271'
  selector: '0xcee48864f882b5031c722be30d04bec41b56c79c'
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

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed batch only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x6750a6c16398fd1bb2dd147cf3bf5a0491c0594dbb2b55b3e7731cea145ba6eb) of the signed batch succeeded; its ecrecover returned the account itself.
- The [delegate](https://etherscan.io/address/0xcee48864f882b5031c722be30d04bec41b56c79c#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0x28193f959ade8d9f183d3c4b88178bdbe00c8f69) delegates to this code, has nonce 8 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xcee48864. 0x6171d1c9 takes a batch and a 65-byte signature and reverts with bad user sig when it does not match; the replayed call's ecrecover returned 0x28193f95 (the account). 0x3f707e6b runs the same batch unsigned. 0x8129fc1c is a one-time initialize, 0xa035b1fe a price getter and 0xaffed0e0 the nonce. No ERC-1271 selector and no stored signer were found. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xcee48864f882b5031c722be30d04bec41b56c79c)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 1 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x6750a6c16398fd1bb2dd147cf3bf5a0491c0594dbb2b55b3e7731cea145ba6eb with cast run -t --quick: its ecrecover returned 0x28193f959ade8d9f183d3c4b88178bdbe00c8f69, then the call executed
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
