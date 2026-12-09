---
id: coinbasesmartwallet-1332c693-smart-wallet-passkey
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
  address: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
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
  usd: 212830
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
  call: '0x1332c69378ad9243a41b20e39aa80d17663a7096'
  fn: 'nextOwnerIndex()(uint256)'
  is: '4'
  says: 'the wallet has used 4 owner slots'
  for:
  - evidence-3
- id: owner0
  call: '0x1332c69378ad9243a41b20e39aa80d17663a7096'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 0
  is: '0x3f18c038ad496a3de54ae1431904040345fc2df3da0111838dbca87d56ff051321f0c635f643f01212431ffa9845198169523e9e5bbfd0c80ca19e73c7c3fed9'
  says: 'owner slot 0 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
- id: owner1
  call: '0x1332c69378ad9243a41b20e39aa80d17663a7096'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 1
  is: '0x000000000000000000000000f42524d26d775fcc444e50f60c1b8c5eea5829c6'
  says: 'owner slot 1 holds a 32-byte address owner'
  for:
  - evidence-3
- id: owner2
  call: '0x1332c69378ad9243a41b20e39aa80d17663a7096'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 2
  is: '0x000000000000000000000000f85210b21cc50302f477ba56686d2019dc9b67ad'
  says: 'owner slot 2 holds a 32-byte address owner'
  for:
  - evidence-3
- id: owner3
  call: '0x1332c69378ad9243a41b20e39aa80d17663a7096'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 3
  is: '0x4865fe8907408d56f4f18215ed8c717bbc502557cb8658f3dea0b898e01e8c36f7e0cc2967509e7d7de5f73ab039300b7ae9f60a670a78f84353390957209b6c'
  says: 'owner slot 3 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: Owner slots 0 and 3 read as 64-byte P-256 keys (next=4), verified via WebAuthn.verify (CoinbaseSmartWallet.sol:337,342); one owner suffices to execute/upgrade (242,352)."
  claims: "982a7b55fd0d97b4b837ddfb9dabb40ad85ef814994f93744963d5ef1c3aa6c7"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner slots 0 and 3 read as 64-byte P-256 keys (next=4), verified via WebAuthn.verify (CoinbaseSmartWallet.sol:337,342); one owner suffices to execute/upgrade (242,352)."
  claims: "a84c3a10b8175f9b3328dbf5ca5d1ef498ca41803a9c423760c5354516e373ee"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src/CoinbaseSmartWallet.sol line 20 names @author Coinbase with its repository, and every other claim re-ran ok at the block."
  claims: "135846c05b05053ca9eca9cbc47e575e04334df50ace646b4125baa32a7f6c56"
related: []
---

## What happens

This wallet runs any user operation or ERC-1271 signature that one owner signs. 2 of its owners are a passkey, checked as a P-256 signature. A quantum attacker who derives a passkey's private key from its public key signs as that owner and moves the funds or upgrades the wallet.

## Evidence

- The [verified code](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) checks a 64-byte owner as a P-256 passkey with WebAuthn, and one owner's signature authorizes a user operation.
- Its [owner functions](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) let any one owner move funds, add or remove owners and upgrade the wallet.
- The [wallet](https://etherscan.io/address/0x1332c69378ad9243a41b20e39aa80d17663a7096) has 4 current owners: 2 passkey (P-256) keys and 2 addresses.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to CoinbaseSmartWallet v1.1 0x00000110dcdedc9581cb5ecb8467282f2926534d (verified, author Coinbase). validateUserOp (line 191) calls _isValidSignature, which loads ownerAtIndex(sigWrapper.ownerIndex) (line 320). A 64-byte owner (line 337) is an uncompressed P-256 key (x, y) verified by WebAuthn.verify (line 342), which calls the 0x100 precompile (WebAuthn.sol line 52) and falls back to FreshCryptoLib (line 162). A 32-byte owner is an address checked with SignatureCheckerLib, ecrecover first (line 334). One valid owner signature lets the EntryPoint run execute/executeBatch (line 242); owners can add and remove owners (MultiOwnable lines 101, 109, 121) and upgrade (_authorizeUpgrade onlyOwner, line 352); owner changes and upgrades may skip the chain id (line 283 on), so a forged signature of that kind can also be replayed on another chain where this wallet exists with the same owners, the same replayable nonce and the same implementation (not established here). The passkey's public key is stored in the wallet and readable by anyone, which is all a quantum attacker needs. The address owners are exposed too once their keys have signed; this card is about the passkey.

### Checks

- Owner slots read at block 26,588,000 with nextOwnerIndex() and ownerAtIndex(i): 4 slots; P-256 at index 0, 3; address at index 1, 2.
- Value read at block 26,588,000; this address alone.
- Chosen from a scan of the 990 Coinbase Smart Wallet proxies (449 on v1.1, 541 on v1) holding $1,000 or more at block 26,438,999: 875 have at least one live P-256 owner at block 26,588,000 (336 of 449 on v1.1, 539 of 541 on v1). This is one of the ten richest of them by that earlier valuation.
- Ruled out: a contract-wide admin: each wallet's owners alone upgrade it.
- Not read: transactions, so activity is left empty.
- eth_getCode at block 26,588,000: 61 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x00000110dcdedc9581cb5ecb8467282f2926534d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x1332c69378ad9243a41b20e39aa80d17663a7096: not verified
- Sourcify/Blockscout for 0x00000110dcdedc9581cb5ecb8467282f2926534d: verified, name CoinbaseSmartWallet
- value at block 26,588,000: 0.10 ETH + 3 priced tokens = $212,830

### History

- 2026-12-09: filed from a scan of Coinbase Smart Wallets with a passkey owner; scaffolded at block 26,588,000.
- 2026-12-09: second reading (#338): cross-chain replay qualified (needs the same owners, replayable nonce and implementation on the other chain, not established); rating unchanged.
- 2026-12-09: version labels corrected (#457): the factory for v1 deploys 0x000100ab…, the factory for v1.1 deploys 0x00000110… (Coinbase's README, and implementation() of each factory).
