---
id: fallbackaggregator-4bd102a2-swap-auth-signer
format: 2
title: PancakeSwap fallback aggregator would trust ECDSA keys to sign swaps
status: confirmed
severity: LOW
justification: No signer is enabled, and a signature only lets an allowed caller route its own swap; LOW.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4bd102a273f39b87ab0409de99eff43111a65eda"
  name: "FallbackAggregator"
  project: pancakeswap
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bd102a273f39b87ab0409de99eff43111a65eda#code
  proxy_of: "0x9439904628f9ee0d2ea967b0976bd33ce45c4e55"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xedb08b1782f79301b7c11d8dc4332eee58e123b6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the swap and source signer lists empty, or check enabled signers through ERC-1271 before enabling any.
evidence_level: source
checks:
- id: source-sig
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/Aggregator.sol
  lines:
  - 445
  - 446
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature); if (err != ECDSA.RecoverError.NoError
    || !isSourceSigner[signer]) revert InvalidSourceSignature();
  says: a source tag must be signed by an enabled source signer, recovered with ECDSA
  for:
  - what
  - evidence-1
- id: swap-auth
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/Aggregator.sol
  lines:
  - 748
  - 750
  has: if (err != ECDSA.RecoverError.NoError || !$.isSwapAuthSigner[signer]) revert InvalidSwapAuthSignature();
  says: a signed swap must be signed by an enabled swap signer, recovered with ECDSA
  for:
  - what
  - evidence-1
- id: set-source
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/Aggregator.sol
  line: 1195
  has: function batchSetSourceSigners(address[] calldata signers, bool[] calldata enabled) external onlyOwner {
  says: only the owner enables source signers
  for:
  - evidence-2
  - action
- id: set-swap
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/Aggregator.sol
  line: 1243
  has: function batchSetSwapAuthSigners(address[] calldata signers, bool[] calldata enabled) external onlyOwner {
  says: only the owner enables swap signers
  for:
  - evidence-2
  - action
- id: no-swap-signer
  logs: '0x4bd102a273f39b87ab0409de99eff43111a65eda'
  topic: '0x56ca86b15b55c4da8633ad4b71d58c31d813e2b5026843326c0537c38e864014'
  from: 26546384
  count: 0
  says: no swap signer was ever set
  for:
  - what
  - evidence-2
  - justification
- id: no-source-signer
  logs: '0x4bd102a273f39b87ab0409de99eff43111a65eda'
  topic: '0x959e62dd0e970740848582847f2b0be8c42641437ce5613ee19a54924f72d59e'
  from: 26546384
  count: 0
  says: no source signer was ever set
  for:
  - what
  - evidence-2
  - justification
- id: no-auth-adapter
  logs: '0x4bd102a273f39b87ab0409de99eff43111a65eda'
  topic: '0x30b594eb73791c1f7078f272b688216d3497eb5e6f4c8a7c5e05b7dbaf21a9a8'
  from: 26546384
  count: 0
  says: no adapter was ever marked as needing a signed swap
  for:
  - notes
- id: allowlist
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/FallbackAggregator.sol
  line: 51
  has: if (!_getCallerAllowlistStorage().isAllowedCaller[msg.sender]) revert CallerNotAllowed();
  says: only allowlisted callers may swap
  for:
  - what
  - evidence-3
- id: allowed
  call: '0x4bd102a273f39b87ab0409de99eff43111a65eda'
  fn: isAllowedCaller(address)(bool)
  args:
  - '0xdfe289efb97ba53fa2008ea1bc91eacfc8980634'
  is: true
  says: one allowed caller
  for:
  - notes
- id: own-funds
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/Aggregator.sol
  line: 521
  has: 'address payer = prefunded || request.inputToken == CommonUtils.ETH ? address(this) : msg.sender;'
  says: a swap spends the caller's own tokens
  for:
  - evidence-3
  - justification
- id: owner
  call: '0x4bd102a273f39b87ab0409de99eff43111a65eda'
  fn: owner()(address)
  is: '0xedb08b1782f79301b7c11d8dc4332eee58e123b6'
  says: the owner at this block
  for:
  - notes
- id: owner-code
  code: '0xedb08b1782f79301b7c11d8dc4332eee58e123b6'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: team
  source: '0x9439904628f9ee0d2ea967b0976bd33ce45c4e55'
  file: src/FallbackAggregator.sol
  line: 2
  has: 'Copyright (C) 2024 PancakeSwap'
  says: the aggregator's verified source is copyright PancakeSwap
  for:
  - project
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Neither signer list has an entry, the owner allowlist gates the caller, and the signed swap only routes the caller's own funds."
  claims: "2b3424b5f932419907f2bc5015112b5c4d33925ff1b8661675f9f46a84e2154f"
related: []
---

## What happens

This PancakeSwap aggregator, callable only by callers its owner allows, checks two kinds of ECDSA signatures from keys the owner enables: a source tag and a signed-swap authorization. No key has been enabled for either, so both signed paths refuse every signature until the owner enables one.

## Evidence

- [_verifySource and _consumeSwapAuth](https://etherscan.io/address/0x9439904628f9ee0d2ea967b0976bd33ce45c4e55#code) recover the signer with ECDSA and require an enabled source or swap signer.
- [batchSetSwapAuthSigners](https://etherscan.io/address/0x9439904628f9ee0d2ea967b0976bd33ce45c4e55#code) and batchSetSourceSigners are owner-only; [this proxy](https://etherscan.io/address/0x4bd102a273f39b87ab0409de99eff43111a65eda#events) never logged a signer being set.
- [_checkCaller](https://etherscan.io/address/0x9439904628f9ee0d2ea967b0976bd33ce45c4e55#code) admits only allowlisted callers, and a swap spends the caller's own tokens.

## Reviewer notes

### Mechanism

Every swap entry point calls _checkCaller (Aggregator.sol, lines 239 to 393), which this deployment overrides with an allowlist (FallbackAggregator.sol, line 51). A swap with one extra trailing route is a signed swap: _consumeSwapAuth (lines 740 to 760) recovers the signer with ECDSA.tryRecover and requires isSwapAuthSigner. swapExactInWithSource and the prefunded variant call _verifySource (lines 431 to 447), which requires isSourceSigner. The payer is the caller or this contract (line 521), so a signature never moves anyone else's tokens. Guards at this block: no SwapAuthSignerSet, SourceSignerSet or AdapterAuthRequiredSet event since the proxy was created, so both signer lists are empty and every signed call reverts. The path reopens when the owner calls batchSetSwapAuthSigners or batchSetSourceSigners; the owner is 0xedb08b1782f79301b7c11d8dc4332eee58e123b6, an address without code. The owner can also upgrade the logic.

### Checks

- eth_getCode at block 26,590,000: 141 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x9439904628f9ee0d2ea967b0976bd33ce45c4e55
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xedb08b1782f79301b7c11d8dc4332eee58e123b6
- the verified source of 0x9439904628f9ee0d2ea967b0976bd33ce45c4e55 can upgrade: _authorizeUpgrade in Aggregator does not always revert
- Sourcify/Blockscout for 0x4bd102a273f39b87ab0409de99eff43111a65eda: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x9439904628f9ee0d2ea967b0976bd33ce45c4e55: verified, name FallbackAggregator
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: no signer is set, so nothing can fail at activation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
