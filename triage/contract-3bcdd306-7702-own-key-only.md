---
id: contract-3bcdd306-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this logic as real code'
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x404d418c751c25104d86ae70bc0aae2057f3007d#code
  proxy_of:
  copies: 7
  family: '0x9799302424c7e58aecf393b83f1983fb835315760c43f64ae44cd255977d5a6b'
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
evidence_level: bytecode
checks:
- id: 'deleg'
  code: '0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4'
  is: 'delegation'
  target: '0x404d418c751c25104d86ae70bc0aae2057f3007d'
  says: 'the account''s code is an EIP-7702 delegation to 0x404d418c751c25104d86ae70bc0aae2057f3007d'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4'
  is: 1
  says: 'the account''s nonce is 1'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4']
  is: '0'
  says: 'the account holds 0 ETH'
  for:
  - evidence-3
- id: 'sel'
  bytecode: '0x404d418c751c25104d86ae70bc0aae2057f3007d'
  has: '1626ba7e'
  says: 'the delegate dispatches the signed path 0x1626ba7e'
  for:
  - evidence-2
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

This account runs code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The delegate's [bytecode](https://etherscan.io/address/0x404d418c751c25104d86ae70bc0aae2057f3007d#code) returns the ERC-1271 magic value only after ecrecover returns the address the code runs at.
- The [delegate](https://etherscan.io/address/0x404d418c751c25104d86ae70bc0aae2057f3007d#code) is verified on Etherscan and carries no stored signer beside the own-key checks.
- The [account](https://etherscan.io/address/0x3bcdd3067d5ea7fe6bf2bd173f579281c7e626c4) delegates to this code, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to 0x404d418c (SDADelegate), verified on Etherscan only. The runtime code calls ecrecover in five places and keeps no storage at all (no SLOAD or SSTORE), so no stored key can stand beside them; in isValidSignature the masked ecrecover result is compared with ADDRESS before it returns the ERC-1271 magic value 0x1626ba7e. Its remaining entry points are getters and signed paths. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x404d418c751c25104d86ae70bc0aae2057f3007d)
- Sourcify/Blockscout: not verified; the delegate's source is on Etherscan only
- value at block 26,590,000: 0 ETH + 0 priced tokens = $0
- Accounts delegated to this code at block 26,590,000: 7 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Ruled out: a stored signer beside the own-key checks; the delegate keeps no storage, and its ERC-1271 answer is the own-key check itself

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
