---
id: gnosissafeproxy-1d4eca55-signed-shortcut-lost
format: 2
title: Safe owners' signatures stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1d4eca55db4487fd9d7c10c4c2ae4ae83c426dad"
  name: "GnosisSafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d4eca55db4487fd9d7c10c4c2ae4ae83c426dad#code
  proxy_of: "0xad37470f6a759ad8192ac4308de78413fbcd96c5"
  copies: 2
  family: "0x1ac0927f020d29d5080918a15b53f3b63cc412cc42d4225bb6d3554b2dda95e0"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain, before that owner's account moves to code.
evidence_level: source
checks:
- id: singleton
  storage: "0x1d4eca55db4487fd9d7c10c4c2ae4ae83c426dad"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ad37470f6a759ad8192ac4308de78413fbcd96c5"
  says: slot 0 holds the Safe L2 singleton the proxy serves
  for: [proxy_of, what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews: []
related: []
---

## What happens

This Safe proxy runs the Safe L2 singleton 0xad37470f6a759ad8192ac4308de78413fbcd96c5; its owners sign transactions with ECDSA. An owner whose account takes real code stops recovering in checkSignatures; the owners can swap it out or have it approve on-chain.

## Evidence

- The [Safe singleton](https://etherscan.io/address/0xad37470f6a759ad8192ac4308de78413fbcd96c5#code) recovers owner signatures with ecrecover in checkSignatures.

## Reviewer notes

### Mechanism

The address is a Safe-style proxy whose slot 0 holds the Safe L2 singleton 0xad37470f6a759ad8192ac4308de78413fbcd96c5 (the same code family as the filed gnosissafe cards). checkSignatures recovers each owner's signature with ecrecover; an owner whose account takes real code stops counting, while approveHash keeps a direct path. Same shape as the confirmed gnosissafe-0a4fd9eb-signed-shortcut-lost card.

### Checks

- Header facts: the family counts 2 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
