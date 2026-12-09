---
id: contract-0e35f76b-signed-shortcut-lost
format: 2
title: Account key loses signed batches if its own account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; that account can still call executeBySender directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0e35f76b8a05d0405915003f95f5baff76249948#code
  proxy_of: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  copies: 6
  family: "0xff72c0da8bd4ee03b1d5b940b94dde6c6a405db9d53eb1ffb4230614be0366c3"
  upgradeable:
  admin:
value:
  usd: 213
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call executeBySender directly once the key's account takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0xf7b222732ee6f60429914c424adfffcb470b061b8f19068c2426a92dab809589"
  to: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  ok: true
  says: a real signed execute (0x6171d1c9) through validateUserOp succeeded; its trace shows the precompile returning the key 0x7a21...2614
  for: [what, evidence-1]
- id: direct-key
  call: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  data: "0xabc5345e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7a21ddbf6a56e5a7bd0c6040dc12b68d064a2614"
  is: "0x"
  says: the key can call executeBySender directly
  for: [what, evidence-2, justification, action]
- id: direct-other
  call: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  data: "0xabc5345e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000016494e53554646494349454e545f50524956494c45474500000000000000000000"
  says: anyone else is refused (INSUFFICIENT_PRIVILEGE)
  for: [evidence-2]
- id: key-code
  code: "0x7a21ddbf6a56e5a7bd0c6040dc12b68d064a2614"
  is: "empty"
  says: the key is a plain account
  for: [justification]
- id: execute-sel
  selector: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: the account has Ambire's signed execute
  for: [what]
- id: ebs-sel
  selector: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  fn: "executeBySender((address,uint256,bytes)[])"
  says: and executeBySender
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs batches signed by its privileged key, recovered with ecrecover, through execute or ERC-4337. Its key
can also call executeBySender directly. If the key's account takes real code, only the signed way stops.

## Evidence

- [A real signed batch](https://etherscan.io/tx/0xf7b222732ee6f60429914c424adfffcb470b061b8f19068c2426a92dab809589)
  recovered the key with the ecrecover precompile.
- [The account](https://etherscan.io/address/0x0e35f76b8a05d0405915003f95f5baff76249948#code) accepts executeBySender from that key, a plain account, and
  refuses anyone else.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code `0x0fe32a03` whose selectors are Ambire's (execute, executeBySender,
executeBySelf, setAddrPrivilege, validateUserOp, isValidSignature). In the real user operation cited, both validateUserOp
and execute STATICCALL the precompile, which returns the key `0x7a21ddbf`; executeBySender from that key succeeds at the
block. Under EIP-8151 a key whose account has real code is not recovered, so only its signed batches stop. Same
reasoning as the filed `ambireaccount-b4a59669-signed-shortcut-lost`, for another implementation.

### Checks

- Header facts at block 26,590,000; row 249 of the post-snapshot rows (#465, task #534), family `0xff72c0da`, 6 rows of the post-snapshot rows run this code.
- Six accounts created in blocks 26,438,000 to 26,588,999 run this code; this one holds the most ($213). Each one's
  key, read the same way from its one transaction, is a plain account that executeBySender accepts.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
