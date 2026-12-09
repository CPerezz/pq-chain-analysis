---
id: avosafe-7f56ea85-signed-shortcut-lost
format: 2
title: "AvoSafe relayed casts stop for owners whose accounts take real code"
status: candidate
severity: "INFORMATIONAL"
justification: "The relayer's cast needs the owner's EIP-712 signature; the owner's direct cast needs none."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7f56ea8531ed5d4f6f3e081a1ce8d4d0e4a37edf"
  name: "AvoSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f56ea8531ed5d4f6f3e081a1ce8d4d0e4a37edf#code
  proxy_of:
  copies: 6
  family: "0xd63d840b8b23e1bcb3f1f178386270ea0a076789712ddde3daaff98e5b0bec18"
  upgradeable:
  admin: "0x434a8637c93868106ee2b633cf524e02bf63a037"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Owners whose accounts take real code call cast directly instead of through the relayer's signed cast."
evidence_level: "source"
checks:
- id: owner
  call: "0x7f56ea8531ed5d4f6f3e081a1ce8d4d0e4a37edf"
  fn: owner()(address)
  is: "0x000000000000000000000000434a8637c93868106ee2b633cf524e02bf63a037"
  says: the wallet has an owner key at the block
  for: [what]
- id: recover
  source: "0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a"
  file: contracts/AvoWallet/AvoWallet.sol
  lines: [456, 460]
  has: "function _verifySig(bytes32 digest_, bytes calldata signature_) internal view returns (bool) {"
  says: the relayed cast's signature must recover to the stored owner
  for: [what, evidence-1]
- id: direct
  source: "0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a"
  file: contracts/AvoWallet/AvoWallet.sol
  lines: [183, 188]
  has: "} else if (msg.sender == owner) {"
  says: the owner's own cast needs no signature
  for: [evidence-2, action]
- id: upgrade
  source: "0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a"
  file: contracts/AvoWallet/SelfUpgradeable.sol
  line: 27
  has: "function upgradeTo(address avoWalletImpl_) public onlySelf {"
  says: upgrades run only from the wallet itself, reachable by the owner's direct cast
  for: [justification]
- id: bytecode
  bytecode: "0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the owner's account is never asked
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
---

## What happens

This cast-and-execute wallet accepts the owner calling directly or the trusted forwarder relaying a cast with the owner's EIP-712 signature. An owner whose account takes real code loses the relayed, gasless cast; the direct cast keeps working, including upgrades.

## Evidence

- [cast](https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code) verifies the owner's EIP-712 signature only on the forwarder path; the owner's own call needs none.
- [_verifySig](https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code) recovers and compares to the stored owner; initialize sets it once.

## Reviewer notes

### Mechanism

The address is an AvoSafe proxy of AvoWallet, a cast-and-execute wallet. cast accepts either the owner calling directly (AvoWallet.sol, line 183) or the trusted forwarder relaying a cast with the owner's EIP-712 signature, which _verifySig recovers and requires to equal the stored owner (lines 456-460); initialize (line 111) sets the owner once and no function replaces it. Under EIP-8151 an owner whose account has real code is not recovered, so the relayed, gasless cast stops; the owner's direct cast keeps working, including upgrades, which run only from the wallet itself (SelfUpgradeable.sol, line 27).

### Checks

- Header facts at block 26,590,000; row 201 of the post-snapshot proxy rows (#524, task #559), family `0xd63d840b`, 6 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).