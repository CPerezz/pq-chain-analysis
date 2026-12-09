---
id: arbitragerouter-7a076eaf-fixed-signer
format: 2
title: Arbitrage router's relayed batches stop if its fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; it is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  name: "ArbitrageRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a076eafd9d437b6056aca426b6029ce91d0130d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a new router with a fresh signer key before the current one's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  file: "contracts/base/SelfCallRelayer.sol"
  lines: [127, 128]
  has: "address recoveredSigner = ECDSA.recover(digest, signature); require(recoveredSigner == signer, \"SelfCallRelayer: invalid signature\");"
  says: relay recovers the batch's signature with ECDSA and requires the signer
  for: [what, evidence-1]
- id: signed-other-key
  call: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  data: "0x1a6ed3f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415db38eda13dcc4fea84ad5d0658a6ef9219bbff243cb33bc0589e4021e08ff67604c4e37d89b04f484bea38ec272ea2e2e8643773180a507864f769f9395d2101c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x002673c37bb6845bc026b5ae3f8ef2b82c0a218c"
  reverts_with: "0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002253656c6643616c6c52656c617965723a20696e76616c6964207369676e6174757265000000000000000000000000000000000000000000000000000000000000"
  says: a batch the signer sends with another key's signature is refused
  for: [what, evidence-1]
- id: signer
  call: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  fn: "signer()(address)"
  is: "0x002673c37bb6845bc026b5ae3f8ef2b82c0a218c"
  says: the signer is 0x0026...218c
  for: [evidence-2]
- id: signer-code
  code: "0x002673c37bb6845bc026b5ae3f8ef2b82c0a218c"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: no-1271
  bytecode: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: immutable
  source: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  file: "contracts/base/SelfCallRelayer.sol"
  line: 63
  has: "address public immutable signer;"
  says: the signer is an immutable that cannot be rotated
  for: [what, justification, evidence-2]
- id: submitter
  source: "0x7a076eafd9d437b6056aca426b6029ce91d0130d"
  file: "contracts/ArbitrageRouter.sol"
  line: 76
  has: "require(msg.sender == signer, \"ArbitrageRouter: unauthorized submitter\");"
  says: relay also requires the signer as sender
  for: [what]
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

This router runs a batch of its own calls only when its signer key both sends it and signs it with ECDSA. The signer
is fixed in the code, so if that key's account takes real code, no batch runs again; the router holds no funds.

## Evidence

- [relay](https://etherscan.io/address/0x7a076eafd9d437b6056aca426b6029ce91d0130d#code) recovers the batch's signature with ECDSA, requires the signer, and
  requires the signer as sender.
- [The router](https://etherscan.io/address/0x7a076eafd9d437b6056aca426b6029ce91d0130d#readContract) names its signer, a plain key fixed in the code.

## Reviewer notes

### Mechanism

relay (SelfCallRelayer) checks the batch's EIP-712 signature with ECDSA.recover against the immutable signer (lines
127-128); ArbitrageRouter's _checkExecutor (line 76) also requires the signer as sender. swapWbtcToVault is reachable only
through relay and pulls WBTC from the payer Safe. The source says the signer cannot be rotated and there is no owner.
Under EIP-8151 a signer whose account has real code is not recovered, so no batch passes again.

### Checks

- Header facts at block 26,590,000; row 240 of the post-snapshot rows (#465, task #534), family `0xec6efbd5`.
- The signer key has nonce 6. The router holds nothing; the payer, a Safe, approves the WBTC it spends.
- Rows 211 and 240 of task #534 are two deployments of the same router with the same signer.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
