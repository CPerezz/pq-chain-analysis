---
id: coinbasesmartwallet-5101a99d-smart-wallet-passkey
format: 2
title: 'Coinbase Smart Wallet with a passkey owner a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: 'One P-256 passkey owner controls the wallet; its owners can fix it by adding a PQ signer and removing the passkey.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5101a99d940941d6b9722c63fa096f734ab9e882"
  name: "CoinbaseSmartWallet"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code
  proxy_of: "0x000100abaad02f1cfc8bbe32bd5a564817339e72"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 410082
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Add a post-quantum signer as an owner, then remove every passkey and EOA owner.'
evidence_level: onchain
checks:
- id: s-validate
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 170
  has: 'if (_isValidSignature(userOpHash, userOp.signature)) {'
  says: 'validateUserOp accepts a user operation when _isValidSignature passes'
  for:
  - what
- id: s-owner
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 299
  has: 'bytes memory ownerBytes = ownerAtIndex(sigWrapper.ownerIndex);'
  says: 'the signature names an owner index and the wallet loads that owner'
  for:
  - what
- id: s-len64
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 316
  has: 'if (ownerBytes.length == 64) {'
  says: 'a 64-byte owner is treated as a P-256 public key'
  for:
  - evidence-1
  - justification
  - what
- id: s-webauthn
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 321
  has: 'return WebAuthn.verify({challenge: abi.encode(hash), requireUV: false, webAuthnAuth: auth, x: x, y: y});'
  says: 'a 64-byte owner is verified as a P-256 WebAuthn signature'
  for:
  - evidence-1
  - what
- id: s-precompile
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'lib/webauthn-sol/src/WebAuthn.sol'
  line: 52
  has: 'address private constant _VERIFIER = address(0x100);'
  says: 'WebAuthn verification calls the P-256 precompile at 0x100'
  for:
  - notes
- id: s-fcl
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'lib/webauthn-sol/src/WebAuthn.sol'
  line: 162
  has: 'return FCL_ecdsa.ecdsa_verify(messageHash, webAuthnAuth.r, webAuthnAuth.s, x, y);'
  says: 'without the precompile, WebAuthn falls back to the FreshCryptoLib P-256 verifier'
  for:
  - notes
- id: s-len32
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 313
  has: 'return SignatureCheckerLib.isValidSignatureNow(owner, hash, sigWrapper.signatureData);'
  says: 'a 32-byte owner is an address checked with SignatureCheckerLib'
  for:
  - notes
- id: s-upgrade
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 331
  has: 'function _authorizeUpgrade(address) internal view virtual override(UUPSUpgradeable) onlyOwner {}'
  says: 'any single owner can authorize an upgrade'
  for:
  - evidence-2
  - justification
  - what
- id: s-batch
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 221
  has: 'function executeBatch(Call[] calldata calls) external payable virtual onlyEntryPointOrOwner {'
  says: 'executeBatch moves funds for the EntryPoint or an owner'
  for:
  - evidence-2
  - what
- id: s-addowner
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/MultiOwnable.sol'
  line: 101
  has: 'function addOwnerAddress(address owner) external virtual onlyOwner {'
  says: 'an owner can add an owner (an address, or a contract signer such as a post-quantum verifier)'
  for:
  - action
  - evidence-2
  - justification
- id: s-removeowner
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/MultiOwnable.sol'
  line: 121
  has: 'function removeOwnerAtIndex(uint256 index, bytes calldata owner) external virtual onlyOwner {'
  says: 'an owner can remove an owner'
  for:
  - action
  - evidence-2
  - justification
- id: s-author
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 20
  has: '/// @author Coinbase (https://github.com/coinbase/smart-wallet)'
  says: 'the verified logic is Coinbase Smart Wallet, authored by Coinbase'
  for:
  - notes
- id: next
  call: '0x5101a99d940941d6b9722c63fa096f734ab9e882'
  fn: 'nextOwnerIndex()(uint256)'
  is: '3'
  says: 'the wallet has used 3 owner slots'
  for:
  - evidence-3
- id: owner0
  call: '0x5101a99d940941d6b9722c63fa096f734ab9e882'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 0
  is: '0x31a5a0f68dd766e0489006da51466936e11cc53e03ea15abeefa8b9d960c820cabdd4b67f7c8e001ffbd234a55a63137ca3301e6f21c9dbdfe5e9abc3db70fda'
  says: 'owner slot 0 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
- id: owner1
  call: '0x5101a99d940941d6b9722c63fa096f734ab9e882'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 1
  is: '0x000000000000000000000000f85210b21cc50302f477ba56686d2019dc9b67ad'
  says: 'owner slot 1 holds a 32-byte address owner'
  for:
  - evidence-3
- id: owner2
  call: '0x5101a99d940941d6b9722c63fa096f734ab9e882'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 2
  is: '0xdbe0f810252f5253b90bd3a4efe8bc5b886e554110f4c45c5b20c6997d2fabc6c98a84245c248c89e3e426f16b9a95d73ad5fdab4538b9de943ba5ea76f65c99'
  says: 'owner slot 2 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
- id: team
  source: "0x000100abaad02f1cfc8bbe32bd5a564817339e72"
  file: "src/CoinbaseSmartWallet.sol"
  line: 20
  has: "@author Coinbase (https://github.com/coinbase/smart-wallet)"
  says: "the verified source names Coinbase as the wallet’s author, with its repository"
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slots 0 and 2 read as 64-byte P-256 keys, slot 1 an address (next=3); WebAuthn.verify checks them (CoinbaseSmartWallet.sol:316,321); one owner can execute and upgrade."
  claims: "9e4ed0027eb92d95a0c393d16b9c8f5329a5e8dbd3c952e6f925fd6ebf7a61a3"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slots 0 and 2 read as 64-byte P-256 keys, slot 1 an address (next=3); WebAuthn.verify checks them (CoinbaseSmartWallet.sol:316,321); one owner can execute and upgrade."
  claims: "203f7b5098f7e0f6677bf148fac4a666e725cedacb314f8bc5b96f0ab9cc5ff6"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src/CoinbaseSmartWallet.sol line 20 names @author Coinbase with its repository, and every other claim re-ran ok at the block."
  claims: "98c82895a453f5ada893b84e39c1a129fb0ffaea5181af33da42a32cdbc9c311"
related: []
---

## What happens

This wallet runs any user operation or ERC-1271 signature that one owner signs. 2 of its owners are a passkey, checked as a P-256 signature. A quantum attacker who derives a passkey's private key from its public key signs as that owner and moves the funds or upgrades the wallet.

## Evidence

- The [verified code](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) checks a 64-byte owner as a P-256 passkey with WebAuthn, and one owner's signature authorizes a user operation.
- Its [owner functions](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) let any one owner move funds, add or remove owners and upgrade the wallet.
- The [wallet](https://etherscan.io/address/0x5101a99d940941d6b9722c63fa096f734ab9e882) has 3 current owners: 2 passkey (P-256) keys and 1 address.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to CoinbaseSmartWallet v1 0x000100abaad02f1cfc8bbe32bd5a564817339e72 (verified, author Coinbase). validateUserOp (line 170) calls _isValidSignature, which loads ownerAtIndex(sigWrapper.ownerIndex) (line 299). A 64-byte owner (line 316) is an uncompressed P-256 key (x, y) verified by WebAuthn.verify (line 321), which calls the 0x100 precompile (WebAuthn.sol line 52) and falls back to FreshCryptoLib (line 162). A 32-byte owner is an address checked with SignatureCheckerLib, ecrecover first (line 313). One valid owner signature lets the EntryPoint run execute/executeBatch (line 221); owners can add and remove owners (MultiOwnable lines 101, 109, 121) and upgrade (_authorizeUpgrade onlyOwner, line 331); owner changes and upgrades may skip the chain id (line 262 on), so a forged signature of that kind can also be replayed on another chain where this wallet exists with the same owners, the same replayable nonce and the same implementation (not established here). The passkey's public key is stored in the wallet and readable by anyone, which is all a quantum attacker needs. The address owners are exposed too once their keys have signed; this card is about the passkey.

### Checks

- Owner slots read at block 26,588,000 with nextOwnerIndex() and ownerAtIndex(i): 3 slots; P-256 at index 0, 2; address at index 1.
- Value read at block 26,588,000; this address alone.
- Chosen from a scan of the 990 Coinbase Smart Wallet proxies (449 on v1.1, 541 on v1) holding $1,000 or more at block 26,438,999: 875 have at least one live P-256 owner at block 26,588,000 (336 of 449 on v1.1, 539 of 541 on v1). This is one of the ten richest of them by that earlier valuation.
- Ruled out: a contract-wide admin: each wallet's owners alone upgrade it.
- Not read: transactions, so activity is left empty.
- eth_getCode at block 26,588,000: 61 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x000100abaad02f1cfc8bbe32bd5a564817339e72
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x5101a99d940941d6b9722c63fa096f734ab9e882: not verified
- Sourcify/Blockscout for 0x000100abaad02f1cfc8bbe32bd5a564817339e72: verified, name CoinbaseSmartWallet
- value at block 26,588,000: 0.00 ETH + 3 priced tokens = $410,082

### History

- 2026-12-09: filed from a scan of Coinbase Smart Wallets with a passkey owner; scaffolded at block 26,588,000.
- 2026-12-09: second reading (#338): cross-chain replay qualified (needs the same owners, replayable nonce and implementation on the other chain, not established); rating unchanged.
- 2026-12-09: version labels corrected (#457): the factory for v1 deploys 0x000100ab…, the factory for v1.1 deploys 0x00000110… (Coinbase's README, and implementation() of each factory).
