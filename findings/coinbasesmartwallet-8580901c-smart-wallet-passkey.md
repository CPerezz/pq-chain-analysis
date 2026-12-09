---
id: coinbasesmartwallet-8580901c-smart-wallet-passkey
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
  address: "0x8580901cd2c44a926eead5519440c1f39713f462"
  name: "CoinbaseSmartWallet"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code
  proxy_of: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 329137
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
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 191
  has: 'if (_isValidSignature(userOpHash, userOp.signature)) {'
  says: 'validateUserOp accepts a user operation when _isValidSignature passes'
  for:
  - what
- id: s-owner
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 320
  has: 'bytes memory ownerBytes = ownerAtIndex(sigWrapper.ownerIndex);'
  says: 'the signature names an owner index and the wallet loads that owner'
  for:
  - what
- id: s-len64
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 337
  has: 'if (ownerBytes.length == 64) {'
  says: 'a 64-byte owner is treated as a P-256 public key'
  for:
  - evidence-1
  - justification
  - what
- id: s-webauthn
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 342
  has: 'return WebAuthn.verify({challenge: abi.encode(hash), requireUV: false, webAuthnAuth: auth, x: x, y: y});'
  says: 'a 64-byte owner is verified as a P-256 WebAuthn signature'
  for:
  - evidence-1
  - what
- id: s-precompile
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'lib/webauthn-sol/src/WebAuthn.sol'
  line: 52
  has: 'address private constant _VERIFIER = address(0x100);'
  says: 'WebAuthn verification calls the P-256 precompile at 0x100'
  for:
  - notes
- id: s-fcl
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'lib/webauthn-sol/src/WebAuthn.sol'
  line: 162
  has: 'return FCL_ecdsa.ecdsa_verify(messageHash, webAuthnAuth.r, webAuthnAuth.s, x, y);'
  says: 'without the precompile, WebAuthn falls back to the FreshCryptoLib P-256 verifier'
  for:
  - notes
- id: s-len32
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 334
  has: 'return SignatureCheckerLib.isValidSignatureNow(owner, hash, sigWrapper.signatureData);'
  says: 'a 32-byte owner is an address checked with SignatureCheckerLib'
  for:
  - notes
- id: s-upgrade
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 352
  has: 'function _authorizeUpgrade(address) internal view virtual override(UUPSUpgradeable) onlyOwner {}'
  says: 'any single owner can authorize an upgrade'
  for:
  - evidence-2
  - justification
  - what
- id: s-batch
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 242
  has: 'function executeBatch(Call[] calldata calls) external payable virtual onlyEntryPointOrOwner {'
  says: 'executeBatch moves funds for the EntryPoint or an owner'
  for:
  - evidence-2
  - what
- id: s-addowner
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/MultiOwnable.sol'
  line: 101
  has: 'function addOwnerAddress(address owner) external virtual onlyOwner {'
  says: 'an owner can add an owner (an address, or a contract signer such as a post-quantum verifier)'
  for:
  - action
  - evidence-2
  - justification
- id: s-removeowner
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/MultiOwnable.sol'
  line: 121
  has: 'function removeOwnerAtIndex(uint256 index, bytes calldata owner) external virtual onlyOwner {'
  says: 'an owner can remove an owner'
  for:
  - action
  - evidence-2
  - justification
- id: s-author
  source: '0x00000110dcdedc9581cb5ecb8467282f2926534d'
  file: 'src/CoinbaseSmartWallet.sol'
  line: 20
  has: '/// @author Coinbase (https://github.com/coinbase/smart-wallet)'
  says: 'the verified logic is Coinbase Smart Wallet, authored by Coinbase'
  for:
  - notes
- id: next
  call: '0x8580901cd2c44a926eead5519440c1f39713f462'
  fn: 'nextOwnerIndex()(uint256)'
  is: '3'
  says: 'the wallet has used 3 owner slots'
  for:
  - evidence-3
- id: owner0
  call: '0x8580901cd2c44a926eead5519440c1f39713f462'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 0
  is: '0x1bbf77b54a66b1a618ab64e6ecc6043e066e97cf8e5556bdc142b901da1eb2af3b975548eb4c7d0b8b202b9927b8dfbb803ec4832c0c0128783cc81de7db5748'
  says: 'owner slot 0 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
- id: owner1
  call: '0x8580901cd2c44a926eead5519440c1f39713f462'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 1
  is: '0x0000000000000000000000002dbf846df76a2130803f3df30a4db409fbde61be'
  says: 'owner slot 1 holds a 32-byte address owner'
  for:
  - evidence-3
- id: owner2
  call: '0x8580901cd2c44a926eead5519440c1f39713f462'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 2
  is: '0x000000000000000000000000f85210b21cc50302f477ba56686d2019dc9b67ad'
  says: 'owner slot 2 holds a 32-byte address owner'
  for:
  - evidence-3
- id: team
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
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
  note: "tools/verify_card.py, another model, from --prepare: Slot 0 reads a 64-byte P-256 key, slots 1-2 addresses (next=3); WebAuthn.verify checks it (CoinbaseSmartWallet.sol:337,342); one owner can execute, change owners and upgrade."
  claims: "650462948fc09e475b87ea0536808c1a5e105e1cc938880265e3ef2a8b2e424f"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slot 0 reads a 64-byte P-256 key, slots 1-2 addresses (next=3); WebAuthn.verify checks it (CoinbaseSmartWallet.sol:337,342); one owner can execute, change owners and upgrade."
  claims: "7069029f135ef8a87cf428e9e78473ebf93b2ea474a84f3e27e1dc2cdacbdf31"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src/CoinbaseSmartWallet.sol line 20 names @author Coinbase with its repository, and every other claim re-ran ok at the block."
  claims: "c42aa37b56bcf80939dd822fb37ada0aba09edf516efda1d746217b46723fec1"
related: []
---

## What happens

This wallet runs any user operation or ERC-1271 signature that one owner signs. One of its owners is a passkey, checked as a P-256 signature. A quantum attacker who derives a passkey's private key from its public key signs as that owner and moves the funds or upgrades the wallet.

## Evidence

- The [verified code](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) checks a 64-byte owner as a P-256 passkey with WebAuthn, and one owner's signature authorizes a user operation.
- Its [owner functions](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) let any one owner move funds, add or remove owners and upgrade the wallet.
- The [wallet](https://etherscan.io/address/0x8580901cd2c44a926eead5519440c1f39713f462) has 3 current owners: one passkey (P-256) key and 2 addresses.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to CoinbaseSmartWallet v1.1 0x00000110dcdedc9581cb5ecb8467282f2926534d (verified, author Coinbase). validateUserOp (line 191) calls _isValidSignature, which loads ownerAtIndex(sigWrapper.ownerIndex) (line 320). A 64-byte owner (line 337) is an uncompressed P-256 key (x, y) verified by WebAuthn.verify (line 342), which calls the 0x100 precompile (WebAuthn.sol line 52) and falls back to FreshCryptoLib (line 162). A 32-byte owner is an address checked with SignatureCheckerLib, ecrecover first (line 334). One valid owner signature lets the EntryPoint run execute/executeBatch (line 242); owners can add and remove owners (MultiOwnable lines 101, 109, 121) and upgrade (_authorizeUpgrade onlyOwner, line 352); owner changes and upgrades may skip the chain id (line 283 on), so a forged signature of that kind can also be replayed on another chain where this wallet exists with the same owners, the same replayable nonce and the same implementation (not established here). The passkey's public key is stored in the wallet and readable by anyone, which is all a quantum attacker needs. The address owners are exposed too once their keys have signed; this card is about the passkey.

### Checks

- Owner slots read at block 26,588,000 with nextOwnerIndex() and ownerAtIndex(i): 3 slots; P-256 at index 0; address at index 1, 2.
- Value read at block 26,588,000; this address alone.
- Chosen from a scan of the 990 Coinbase Smart Wallet proxies (449 on v1.1, 541 on v1) holding $1,000 or more at block 26,438,999: 875 have at least one live P-256 owner at block 26,588,000 (336 of 449 on v1.1, 539 of 541 on v1). This is one of the ten richest of them by that earlier valuation.
- Ruled out: a contract-wide admin: each wallet's owners alone upgrade it.
- Not read: transactions, so activity is left empty.
- eth_getCode at block 26,588,000: 61 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x00000110dcdedc9581cb5ecb8467282f2926534d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8580901cd2c44a926eead5519440c1f39713f462: not verified
- Sourcify/Blockscout for 0x00000110dcdedc9581cb5ecb8467282f2926534d: verified, name CoinbaseSmartWallet
- value at block 26,588,000: 1.00 ETH + 2 priced tokens = $329,137

### History

- 2026-12-09: filed from a scan of Coinbase Smart Wallets with a passkey owner; scaffolded at block 26,588,000.
- 2026-12-09: second reading (#338): cross-chain replay qualified (needs the same owners, replayable nonce and implementation on the other chain, not established); rating unchanged.
- 2026-12-09: version labels corrected (#457): the factory for v1 deploys 0x000100ab…, the factory for v1.1 deploys 0x00000110… (Coinbase's README, and implementation() of each factory).
