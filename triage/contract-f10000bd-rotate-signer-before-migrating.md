---
id: contract-f10000bd-rotate-signer-before-migrating
format: 2
title: Referral attestations need an authority key the team must keep rotating
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the referral authority's account takes real code; the authority can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf10000bd05c2c01793c6d55f027346469683d225"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf10000bd05c2c01793c6d55f027346469683d225#code
  proxy_of: "0x3cefe1d03ba20a8b3db9a321b5612594e1eb664a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh referral authority with setReferralAuthority before the current one's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0xf10000bd05c2c01793c6d55f027346469683d225"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003cefe1d03ba20a8b3db9a321b5612594e1eb664a"
  says: "the proxy's EIP-1967 slot names the router 0x3cefe1d0"
  for: [what]
- id: forwarder
  bytecode: "0x44dcda7464c318a3fc4f41d92a35103dd6c2e75b"
  has: "4da129b5038509801021b80c7fd5771e82530c6b"
  says: "the 76-byte forwarder 0x44dcda74 delegatecalls the verified FloorAmmGovV2 0x4da129b5"
  for: [what, evidence-1]
- id: recover
  source: "0x4da129b5038509801021b80c7fd5771e82530c6b"
  file: "src/v2/FloorAmmGovV2.sol"
  line: 224
  has: "signer != _s().referralAuthority) revert IFloorAmm.BadReferralSig();"
  says: "a referral attestation must recover to the stored referral authority"
  for: [what, evidence-1]
- id: reaches
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  data: "0x02cb44690000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "0x1ff725a9"
  says: "setOgUser sent to this proxy with a wrong signature fails with BadReferralSig, so the proxy reaches that check"
  for: [what, evidence-1]
- id: signer
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: "referralAuthority()(address)"
  is: "0x692f40b3ee04e0f4030a52e6ca6d75b448357c34"
  says: "the referral authority at the block is 0x692f...7c34"
  for: [what, evidence-2]
- id: signer-code
  code: "0x692f40b3ee04e0f4030a52e6ca6d75b448357c34"
  is: empty
  says: "the referral authority is a plain key"
  for: [what, evidence-2]
- id: setter
  source: "0x4da129b5038509801021b80c7fd5771e82530c6b"
  file: "src/v2/FloorAmmGovV2.sol"
  line: 82
  has: "function setReferralAuthority(address r) external onlyAuthority {"
  says: "the authority replaces the referral authority"
  for: [justification, action, evidence-3]
- id: authority
  call: "0xf10000bd05c2c01793c6d55f027346469683d225"
  fn: "authority()(address)"
  is: "0x5bf22553e4fd55ff316959f32fae5e88b1ebace4"
  says: "the authority is 0x5bf2...ce4"
  for: [justification, action, evidence-3]
- id: authority-live
  nonce: "0x5bf22553e4fd55ff316959f32fae5e88b1ebace4"
  min: 1
  says: "the authority has sent transactions and has no code"
  for: [justification, action]
- id: authority-code
  code: "0x5bf22553e4fd55ff316959f32fae5e88b1ebace4"
  is: empty
  says: "the authority has no code"
  for: [justification, action]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a262b4-169e-739f-81c9-c03ec0bafde9 (DeepSeek)"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This AMM accepts a referral attestation (setOgUser, setTraderRef, bindHandle) signed by its referral authority, recovered with ECDSA, from anyone until its deadline. The authority is a plain key; if it takes real code, attestations stop until the authority sets another one.

## Evidence

- [_authorized](https://etherscan.io/address/0x4da129b5038509801021b80c7fd5771e82530c6b#code) recovers the attestation and requires the stored referral authority.
- The [proxy](https://etherscan.io/address/0xf10000bd05c2c01793c6d55f027346469683d225#readProxyContract) names `0x692f...7c34`, an account with no code, as its referral authority.
- [setReferralAuthority](https://etherscan.io/address/0x4da129b5038509801021b80c7fd5771e82530c6b#code) is the authority's.

## Reviewer notes

### Mechanism

f10000bd is an EIP-1967 proxy of the router 0x3cefe1d0 (unverified). Its calls reach FloorAmmGovV2 0x4da129b5 through the forwarder 0x44dcda74, which carries 4da129b5 as a constant: skylenet's second reader found 146 delegatecalls from f10000bd to 44dcda74 and 4da129b5 (blocks 26,482,977 to 26,536,837, all successful), setQuotePrice (145) and setTimelock (1); it called the referral path armed but not yet used. _authorized (221-225) checks the deadline, then ECDSA.tryRecover of the EIP-191 hash against _s().referralAuthority (224); setOgUser (287), setTraderRef (237) and bindHandle (328) call it. setReferralAuthority (82-84) is onlyAuthority. A probe of setOgUser on this proxy with a wrong signature reverts BadReferralSig, so the proxy dispatches to that code. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000.
- Moved here from the implementation's entry (floorammgovv2-4da129b5, removed in the same pull request): no EIP-1967 proxy names 4da129b5; its code runs in this address's storage. The forwarder 0x44dcda74 is in use only as a delegatecall target of this proxy (its own authority() and referralAuthority() read zero) and needs no row. Found by skylenet's second reader of #1565 (comment 7606898987).
- The authority 0x5bf22553 has no code and nonce 610 at the block. The proxy holds no ETH or priced token.
- Not read: the router 0x3cefe1d0's own upgrade rights, which decide whether an upgrade could also fix this.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry (#1542, #1565).
