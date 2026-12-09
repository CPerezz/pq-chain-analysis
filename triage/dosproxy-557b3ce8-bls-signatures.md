---
id: dosproxy-557b3ce8-bls-signatures
format: 2
title: DOS Network oracle answers on BLS group keys a quantum computer recovers
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  name: "DOSProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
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
- id: verify
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 629
  has: "bool passVerify = BN256.pairingCheck(p1, p2);"
  says: a group result counts only if its BLS signature passes a BN254 pairing against the group key
  for: [what, evidence-1]
- id: hash
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 626
  has: "p1[1] = BN256.hashToG1(message);"
  says: the message is hashed to G1 and checked against the group public key
  for: [what]
- id: callback
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 669
  has: "UserContractInterface(ucAddr).__callback__(requestId, result);"
  says: a verified query result is delivered to the requesting contract
  for: [what, evidence-1]
- id: random
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 676
  has: "requestId, uint(keccak256(abi.encodePacked(sig[0], sig[1]))));"
  says: a random number is the hash of the group signature
  for: [what, evidence-1]
- id: bridge
  call: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  fn: "addressBridge()(address)"
  is: "0x98a0e7026778840aacd28b9c03137d32e06f5ff1"
  says: the address bridge it reads
  for: [notes, evidence-2]
- id: current
  call: "0x98a0e7026778840aacd28b9c03137d32e06f5ff1"
  fn: "getProxyAddress()(address)"
  is: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  says: DOS Network's address bridge names this proxy as the current one
  for: [notes, evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

DOS Network's oracle delivers query results and random numbers to clients when a node group's BLS signature
over BN254 verifies. A quantum computer recovers a group's secret key from its
public key and can sign any result, so clients receive data and randomness it chooses or knows in advance.

## Evidence

- In the [verified source](https://etherscan.io/address/0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c#code), triggerCallback checks the group's BLS signature with a pairing, then calls the client's `__callback__`.
- DOS's [address bridge](https://etherscan.io/address/0x98a0e7026778840aacd28b9c03137d32e06f5ff1) names this proxy as the current one; three older DOSProxy deployments are retired.

## Reviewer notes

### Mechanism

triggerCallback (from a valid staking node) runs validateAndVerify, which hashes (data || sender) to G1 and runs the
pairing against the handling group's public key (BN256.pairingCheck), then calls the client's __callback__ with the
result, or with keccak(signature) for randomness. Group keys come from the nodes' DKG. The submitter must be a staking
node, so a forger also needs a node's stake. The owner sets parameters; nothing changes the scheme. No call in the 90
days to the block, and no client contract was identified.

### Checks

- Block 26,588,000: the bridge's getProxyAddress and this proxy's addressBridge.
- Activity: XATU traces; no call since block 15,000,000.

### Questions

- Which client contracts still rely on DOS results or randomness, and what do they pay on them? Severity and impact
  wait on that.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
