---
id: atokenvaultmerklrewardclaimer-0c6149d8-meta-tx-signature
format: 2
title: aToken vault passes only 65-byte signatures to smart-account owners
status: confirmed
severity: LOW
justification: Accounts with post-quantum keys lose only the signed deposit and withdraw paths; direct calls work. LOW.
category: quantum-exposure
pattern: PQ-3
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0c6149d802bb1c2b2b821fc20210a41ae053e0f7"
  name: "ATokenVaultMerklRewardClaimer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0c6149d802bb1c2b2b821fc20210a41ae053e0f7#code
  proxy_of: "0xb09ca5716bd20a140294b04844541c9b5a9595f6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x81cdc98d42810ce1232738d8747fc6f5f7a38d97"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Take the signature as bytes and pass it whole to ERC-1271 in the signed deposit, mint, withdraw and redeem functions.
evidence_level: source
checks:
- id: short-1271
  source: '0xb09ca5716bd20a140294b04844541c9b5a9595f6'
  file: lib/aave-vault/src/libraries/MetaTxHelpers.sol
  lines:
  - 27
  - 29
  has: bytes memory concatenatedSig = abi.encodePacked(sig.r, sig.s, sig.v); require(IERC1271(expectedAddress).isValidSignature(digest,
    concatenatedSig) == EIP1271_MAGIC_VALUE, "SIG_INVALID");
  says: an account with code gets only r, s and v packed into 65 bytes
  for:
  - what
  - evidence-1
  - justification
  - action
- id: code-first
  source: '0xb09ca5716bd20a140294b04844541c9b5a9595f6'
  file: lib/aave-vault/src/libraries/MetaTxHelpers.sol
  line: 27
  has: if (recoveredAddress.code.length != 0) {
  says: the account's code is checked before ECDSA
  for:
  - what
  - notes
- id: ecdsa
  source: '0xb09ca5716bd20a140294b04844541c9b5a9595f6'
  file: lib/aave-vault/src/libraries/MetaTxHelpers.sol
  line: 31
  has: recoveredAddress = ecrecover(digest, sig.v, sig.r, sig.s);
  says: an address without code is recovered with ECDSA
  for:
  - notes
- id: sig-struct
  source: '0xb09ca5716bd20a140294b04844541c9b5a9595f6'
  file: lib/aave-vault/src/interfaces/IATokenVault.sol
  lines:
  - 28
  - 33
  has: struct EIP712Signature { uint8 v; bytes32 r; bytes32 s; uint256 deadline; }
  says: the signed functions take a signature as v, r and s only
  for:
  - evidence-2
  - what
- id: with-sig
  source: '0xb09ca5716bd20a140294b04844541c9b5a9595f6'
  file: lib/aave-vault/src/ATokenVault.sol
  lines:
  - 245
  - 261
  has: MetaTxHelpers._validateRecoveredAddress(
  says: withdrawWithSig validates through that helper
  for:
  - evidence-2
- id: direct
  source: '0xb09ca5716bd20a140294b04844541c9b5a9595f6'
  file: lib/aave-vault/src/ATokenVault.sol
  line: 236
  has: return _handleWithdraw(assets, receiver, owner, msg.sender, false);
  says: withdraw acts for the caller without a signature
  for:
  - evidence-3
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: an owner with code is asked through ERC-1271 with r, s and v packed into 65 bytes and the signature struct is v/r/s, so the signed paths alone are lost"
  claims: "8dbc9901477810bad7b350a867a25472249522aa9ea7a168dd672107f85e3802"
related: []
---

## What happens

This vault lets a user deposit, mint, withdraw or redeem through a relayer with a signature. For an account with code it asks ERC-1271, but only with a 65-byte r, s, v signature, so an account that signs with post-quantum keys cannot use these paths. The direct calls still work.

## Evidence

- [_validateRecoveredAddress](https://etherscan.io/address/0xb09ca5716bd20a140294b04844541c9b5a9595f6#code) asks an account with code through ERC-1271 with r, s and v packed into 65 bytes.
- [withdrawWithSig](https://etherscan.io/address/0xb09ca5716bd20a140294b04844541c9b5a9595f6#code) and the other signed functions take the signature as v, r and s, so no longer signature can reach the account.
- [withdraw](https://etherscan.io/address/0xb09ca5716bd20a140294b04844541c9b5a9595f6#code) and the other direct functions act for the caller without a signature.

## Reviewer notes

### Mechanism

depositWithSig, mintWithSig, withdrawWithSig and redeemWithSig, and their aToken variants (ATokenVault.sol, lines 112 to 345), call MetaTxHelpers._validateRecoveredAddress (lines 19 to 35). An owner with code is asked through ERC-1271 with abi.encodePacked(r, s, v); an owner without code is recovered with ecrecover. The signature type is a fixed struct of v, r, s and a deadline, so a post-quantum signature cannot be passed. Nothing is forgeable beyond an owner's own key: an account with code is asked first. The proxy admin can upgrade the logic.

### Checks

- eth_getCode at block 26,590,000: 1,059 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb09ca5716bd20a140294b04844541c9b5a9595f6
- EIP-1967 admin slot at block 26,590,000: 0x81cdc98d42810ce1232738d8747fc6f5f7a38d97
- Sourcify/Blockscout for 0x0c6149d802bb1c2b2b821fc20210a41ae053e0f7: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xb09ca5716bd20a140294b04844541c9b5a9595f6: verified, name ATokenVaultMerklRewardClaimer
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out under EIP-8151: the account's code is asked first, so nothing breaks at activation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-09: confirmed at block 26,590,000: every check and header fact re-read on the archive node.
