---
id: contract-f68648a4-ethdkg-group-key
format: 2
title: AliceNet DKG sets a BN254 group key a quantum computer could recover
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf68648a429eee50b8bab2c509d3d97d5e19d4f38#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: source
checks:
- id: impl
  call: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  fn: "getImplementationAddress()(address)"
  is: "0x09acd097400653bfcda265753953ca04ab92c0a6"
  says: the AliceNet ETHDKG proxy runs the verified ETHDKG
  for: [what, notes]
- id: mpk
  call: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  fn: "isMasterPublicKeySet()(bool)"
  is: true
  says: a master public key is set
  for: [what]
- id: submit-mpk
  source: "0x09acd097400653bfcda265753953ca04ab92c0a6"
  file: ETHDKG.sol
  line: 178
  has: "function submitMasterPublicKey(uint256[4] memory masterPublicKey_) public {"
  says: validators install the group master public key
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

AliceNet's ETHDKG runs a distributed key generation among its validators and stores the group's BN254 master public
key, which AliceNet's snapshots are then signed with. A quantum computer recovers the group secret from that public
key and signs any snapshot.

## Evidence

- The [ETHDKG proxy](https://etherscan.io/address/0xf68648a429eee50b8bab2c509d3d97d5e19d4f38) runs the verified [ETHDKG](https://etherscan.io/address/0x09acd097400653bfcda265753953ca04ab92c0a6#code), whose submitMasterPublicKey installs the group key; a key is set at the block.

## Reviewer notes

### Mechanism

ETHDKG delegates its phases and accusations to logic proxies (the census rows 0xa923...b6ff and 0x0410...2101) and
checks shares with BN254 pairings and DLEQ proofs; the master key verifies AliceNet snapshots (BN256 BLS). 14
delegatecalls in 2022; none since block 16,143,795.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- Which contract verifies snapshots with this key, and what does it release (AliceNet's bridge, ALCA staking)?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
