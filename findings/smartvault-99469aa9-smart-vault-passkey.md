---
id: smartvault-99469aa9-smart-vault-passkey
format: 2
title: 'Splits Smart Vault whose passkey signers a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: 'Two P-256 passkeys move the funds; the signers can add a post-quantum signer and remove the passkeys.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1"
  name: "SmartVault"
  project: splits
  label:
  code: verified
  code_url: https://etherscan.io/address/0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa#code
  proxy_of: "0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1781e616844f495940f22f16f5c3edbb095ed9f4"
value:
  usd: 95934
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Add two post-quantum signers to keep the threshold of two (or lower it first), then remove every passkey and replace the owner key.'
evidence_level: onchain
checks:
- id: project-splits
  source: "0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa"
  file: "src/vault/SmartVault.sol"
  line: 21
  has: "@author Splits (https://splits.org)"
  says: "the implementation's own header names Splits as its author"
  for: [project]
- id: s-validate
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/vault/SmartVault.sol'
  line: 426
  has: 'return _getMultiSignerStorage().isValidSignature(lightHash_, hash_, signatures)'
  says: 'validateUserOp checks the user operation against the signer set'
  for:
  - what
- id: s-threshold
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/signers/MultiSigner.sol'
  line: 268
  has: 'uint8 threshold = $_.threshold;'
  says: 'the signer set needs threshold signatures, from distinct signers'
  for:
  - evidence-1
  - what
- id: s-ispasskey
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/signers/Signer.sol'
  lines:
  - 93
  - 94
  has: 'if (isPasskeyMem(signer_)) { return decodePasskeySigner(signer_).isValidSignature(hash_, signature_);'
  says: 'a signer whose second word is non-zero is a passkey'
  for:
  - evidence-1
  - what
- id: s-webauthn
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/signers/PasskeySigner.sol'
  line: 51
  has: 'return WebAuthn.verify({'
  says: 'a passkey signer is verified as a P-256 WebAuthn signature'
  for:
  - evidence-1
  - what
- id: s-precompile
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/library/WebAuthn.sol'
  line: 52
  has: 'address private constant _VERIFIER = address(0x100);'
  says: 'WebAuthn verification calls the P-256 precompile at 0x100'
  for:
  - notes
- id: s-fcl
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/library/WebAuthn.sol'
  line: 192
  has: 'return FCL_ecdsa.ecdsa_verify(messageHash, webAuthnAuth.r, webAuthnAuth.s, x, y) && deferredResult;'
  says: 'without the precompile it falls back to the FreshCryptoLib P-256 verifier'
  for:
  - notes
- id: s-exec
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/vault/SmartVault.sol'
  line: 287
  has: 'function executeBatch(Call[] calldata calls_) external payable onlyEntryPointOrOwner {'
  says: 'executeBatch moves funds for the EntryPoint (after validation) or the owner'
  for:
  - evidence-2
  - what
- id: s-checkowner
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/vault/SmartVault.sol'
  lines:
  - 357
  - 358
  has: 'if (owner == caller) return; if (owner == address(0) && caller == address(this)) return;'
  says: 'when an owner is set, only the owner passes the owner check'
  for:
  - evidence-2
  - justification
- id: s-upgrade
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/vault/SmartVault.sol'
  line: 338
  has: 'function _authorizeUpgrade(address) internal view virtual override(UUPSUpgradeable) onlyOwner { }'
  says: 'only the owner can upgrade'
  for:
  - evidence-2
  - justification
  - action
- id: s-authself
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/vault/SmartVault.sol'
  line: 342
  has: 'function _authorize() internal view override(MultiSignerAuth, FallbackManager, ModuleManager) onlySelf { }'
  says: 'signer changes need a call from the vault itself, that is a user operation the signer set approved'
  for:
  - action
  - justification
- id: s-addsigner
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/utils/MultiSignerAuth.sol'
  line: 109
  has: 'function addSigner(Signer calldata signer_, uint8 index_) external onlyAuthorized {'
  says: 'the vault can add a signer'
  for:
  - action
  - justification
- id: s-removesigner
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/utils/MultiSignerAuth.sol'
  line: 123
  has: 'function removeSigner(uint8 index_) external onlyAuthorized {'
  says: 'the vault can remove a signer'
  for:
  - action
  - justification
- id: s-accountsigner
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/signers/AccountSigner.sol'
  line: 46
  has: 'return SignatureCheckerLib.isValidSignatureNow('
  says: 'an address signer is checked with SignatureCheckerLib, so a contract signer answers through ERC-1271'
  for:
  - action
  - notes
- id: s-author
  source: '0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa'
  file: 'src/vault/SmartVault.sol'
  lines:
  - 19
  - 21
  has: '@title Splits Smart Accounts/Vaults'
  says: 'the verified logic is Splits Smart Vault'
  for:
  - notes
- id: threshold
  call: '0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1'
  fn: 'getThreshold()(uint8)'
  is: '2'
  says: 'the vault needs 2 signatures'
  for:
  - evidence-3
  - justification
- id: count
  call: '0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1'
  fn: 'getSignerCount()(uint8)'
  is: '3'
  says: 'the vault has 3 signers'
  for:
  - evidence-3
- id: signer0
  call: '0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1'
  fn: 'getSigner(uint8)((bytes32,bytes32))'
  args:
  - 0
  is:
  - '0xf80daee4af3ac750675e3c2edf8edf897b9d4b7acdb39de9f10cd58502d7cfeb'
  - '0x1dcb70b2ca60cd484fef1efd984fca71c20598c2fb8ae065cf841b67855597d7'
  says: 'signer 0 is a passkey: both words of its P-256 public key are set'
  for:
  - evidence-3
  - justification
- id: signer1
  call: '0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1'
  fn: 'getSigner(uint8)((bytes32,bytes32))'
  args:
  - 1
  is:
  - '0xf7d6e473576a960f14380b0b80ba71f35e84b689e70504cd4791d0d8dc1f3513'
  - '0x88193b037f8655cba2a0bc453ef7bb4da12d1a1800bfe72e184047d042ab1073'
  says: 'signer 1 is a passkey: both words of its P-256 public key are set'
  for:
  - evidence-3
  - justification
- id: signer2
  call: '0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1'
  fn: 'getSigner(uint8)((bytes32,bytes32))'
  args:
  - 2
  is:
  - '0x35debbf014324b2584b4bf37e89ec972f9e6c50e3e63ba45ca543212ee05fd92'
  - '0xb702b53b87c4a0277baf1714823b1327657ccb287638171b450cacb4a79182b9'
  says: 'signer 2 is a passkey: both words of its P-256 public key are set'
  for:
  - evidence-3
  - justification
- id: owner
  call: '0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1'
  fn: 'owner()(address)'
  is: '0x1781e616844f495940f22f16f5c3edbb095ed9f4'
  says: 'the vault has an owner address'
  for:
  - notes
- id: owner-nonce
  nonce: '0x1781e616844f495940f22f16f5c3edbb095ed9f4'
  is: 0
  says: 'the owner address has sent no transaction'
  for:
  - notes
- id: owner-code
  code: '0x1781e616844f495940f22f16f5c3edbb095ed9f4'
  is: 'empty'
  says: 'the owner address has no code'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Threshold 2, 3 signers all with both P-256 words set; passkeys verified by WebAuthn (Signer.sol:93-94, PasskeySigner.sol:51); a threshold user op runs executeBatch and onlySelf signer changes."
  claims: "8884844b7c43ae0fe899e80480407e5bf8b0c7e683381c0d655b50a164162e84"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Threshold 2, 3 signers all with both P-256 words set; passkeys verified by WebAuthn (Signer.sol:93-94, PasskeySigner.sol:51); a threshold user op runs executeBatch and onlySelf signer changes."
  claims: "e57867674535e63577833e4b011c0282a4c702181df34b2b0248c0c102fdd2fb"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 signers, all P-256 passkeys (Signer.sol:93-94, PasskeySigner.sol:51), run executeBatch (SmartVault.sol:287); signer changes need the vault itself (342)"
  claims: "d2d53abb88c21789a297f06a7ff535566cd91365a0c1aac30069920e990ae99e"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the implementation's own header names Splits as its author and gives splits.org (line 21); the signer, threshold and owner checks re-run at the block."
  claims: "e886020f737b8c4d2eef5c0dbfb06bf02d11911fb419083f6bcb963e11070bf7"
related: []
---

## What happens

This vault runs a user operation that 2 of its 3 signers approve. All three signers are passkeys, checked as P-256 signatures. A quantum attacker who derives two passkeys' private keys from their public keys, which the vault stores, signs for the vault and moves its funds.

## Evidence

- The [verified code](https://etherscan.io/address/0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa#code) checks a signer with a second key word as a P-256 passkey with WebAuthn, and needs the vault's threshold of signers.
- Its [execute functions](https://etherscan.io/address/0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa#code) move funds for an approved user operation or for the owner, and only the owner can upgrade the vault.
- The [vault](https://etherscan.io/address/0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1) needs 2 of its 3 signers, and all three are passkeys.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to SmartVault 0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa (verified, Splits, based on Coinbase Smart Wallet). Signers are (slot1, slot2) pairs: slot2 non-zero is a P-256 passkey (x, y) verified with WebAuthn.verify (PasskeySigner line 51), which calls the 0x100 precompile (WebAuthn line 52, 183) and falls back to FreshCryptoLib (line 192); slot2 zero is an address checked with SignatureCheckerLib (AccountSigner line 46). validateUserOp (SmartVault 227-267) requires threshold signatures from distinct signers (MultiSigner 256-298); the EntryPoint then runs execute/executeBatch (276-292). addSigner, removeSigner and updateThreshold are onlySelf (342), so the signer set changes itself through a user operation. The owner (Ownable) can call execute directly and is the only one who can upgrade (_authorizeUpgrade onlyOwner, 338; _checkOwner 349-360). Here threshold 2 of 3 signers, all passkeys; the owner is an address with no code that has sent no transaction; whether its public key is on chain some other way (a signature it gave another contract) was not read. The passkeys' public keys sit in the vault's storage, readable by anyone, which is all a quantum attacker needs. Signers can only be addresses or passkeys; an address signer may be a contract answering ERC-1271, which is the way to a post-quantum signer.

### Checks

- Signers read at block 26,588,000 with getThreshold(), getSignerCount() and getSigner(0..2): threshold 2, three passkey signers.
- Chosen from the 38 SmartVault proxies on this implementation holding $1,000 or more at block 26,438,999: all 38 have only passkey signers at block 26,588,000. The richest, 0x2452b803e81d7eee43b283d234a875528d2c5a50, is a row of the review queue and is left to it; this is the next by that valuation.
- Value read at block 26,588,000; this address alone.
- Ruled out: an outside admin: the EIP-1967 admin slot is empty; only the vault's owner upgrades.
- Not read: transactions, so activity is left empty; how many proxies run this implementation at the block.
- eth_getCode at block 26,588,000: 61 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0x1781e616844f495940f22f16f5c3edbb095ed9f4
- Sourcify/Blockscout for 0x99469aa9c7b83f16349c77f5cc7b629fbc2617a1: not verified
- Sourcify/Blockscout for 0x15ec0fa66a0d96a64d67c58368641fbe9325f3fa: verified, name SmartVault
- value at block 26,588,000: 41.12 ETH + 7 priced tokens = $95,934

### History

- 2026-12-09: filed from a scan of Splits Smart Vaults with passkey signers; scaffolded at block 26,588,000.
- 2026-12-09: second reading (#338): the claim that the owner's public key is not on chain was not backed; now stated as not read.
