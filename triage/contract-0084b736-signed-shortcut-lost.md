---
id: contract-0084b736-signed-shortcut-lost
format: 2
title: Flap token holders lose permit if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: The permit path stops for a holder whose account takes real code; approve stays direct.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0084b7361470997098f8bbaf8fb1fcf47bbb6a7f"
  name: "tokenv3"
  project:
  label:
  code: verified
  code_url: code/dfffd041d30a215f315d415a0ecef7e789f55cef141fe6e415e4b5ff1cf9df1d.sol
  proxy_of: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  copies: 6
  family: "0xdfffd041d30a215f315d415a0ecef7e789f55cef141fe6e415e4b5ff1cf9df1d"
  upgradeable: "yes"
  admin: "0x0e09d5a7439beb24c22c68ab17737af8cf3e4e5c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders the permit path stops when their account takes code; approve stays direct.
evidence_level: bytecode
checks:
- id: permit-sel
  bytecode: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  has: "d505accf"
  says: the implementation dispatches the EIP-2612 permit selector beside approve (095ea7b3) and transfer (a9059cbb)
  for: [what, evidence-1, justification]
- id: eip712-sel
  bytecode: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  has: "3644e515"
  says: the implementation serves DOMAIN_SEPARATOR, the permit digest's domain
  for: [what]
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

This token proxy runs an implementation whose permit lets a holder set an allowance with a signature beside approve and transfer. A holder whose account takes real code stops recovering in permit; approve and transfer stay direct.

## Evidence

- The implementation's [bytecode](https://etherscan.io/address/0xd160b23b6f8fb94c46dadf084f39681db3a02dec#code) carries the permit and DOMAIN_SEPARATOR selectors beside approve and transfer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of an unverified token implementation 0xd160b23b6f8fb94c46dadf084f39681db3a02dec, decompiled under code/ (heimdall 0.9.2). The decompilation resolves permit (selector 0xd505accf, the ERC-2612 signature), DOMAIN_SEPARATOR (0x3644e515) and nonces (0x7ecebe00) beside approve (0x095ea7b3), increaseAllowance (0x39509351), decreaseAllowance (0xa457c2d7) and transfer (0xa9059cbb). The implementation also carries an owner-set pool registry and transfer constraints (admin functions). The permit recovers the holder with ecrecover (the scan's ecrecover fingerprint); approve does the same act directly. A holder whose account takes real code loses the signed path; nothing is locked.

### Checks

- Header facts: the family counts 6 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing.
- Ruled out: a stored signer issue: permit compares the recovered address with the owner named in the call.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
