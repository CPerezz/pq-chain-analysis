---
id: coinbasesmartwallet-b19ca211-smart-wallet-passkey
format: 2
title: Coinbase Smart Wallet with a passkey owner a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: One P-256 passkey owner controls the wallet; its owners can fix it by adding a PQ signer and removing the passkey.
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0xb19ca21121ede7d9b65b997eed0330f052899954"
  name: "CoinbaseSmartWallet"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb19ca21121ede7d9b65b997eed0330f052899954#code
  proxy_of: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 23670
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum signer as an owner, then remove every passkey and EOA owner.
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
  says: 'an owner can add an owner, an address or a contract signer'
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
  call: '0xb19ca21121ede7d9b65b997eed0330f052899954'
  fn: 'nextOwnerIndex()(uint256)'
  is: '3'
  says: 'the wallet has used 3 owner slots'
  for:
  - evidence-3
- id: owner0
  call: '0xb19ca21121ede7d9b65b997eed0330f052899954'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 0
  is: '0x497e488d0af118dfc2720d4ea3e778eb0532c6919b8b9f7ee65f356a8179c0b77fd6279bf559ed701936598afe439f75878a86f6b72cadb9b2415bea5bc15e55'
  says: 'owner slot 0 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
- id: owner1
  call: '0xb19ca21121ede7d9b65b997eed0330f052899954'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 1
  is: '0x000000000000000000000000d142fcbab70a149c55f64b3403c36db55e4b8b7b'
  says: 'owner slot 1 holds a 32-byte address owner'
  for:
  - evidence-3
- id: owner2
  call: '0xb19ca21121ede7d9b65b997eed0330f052899954'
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
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned owner reads establish a live P-256 owner; CoinbaseSmartWallet.sol:318-352 and MultiOwnable.sol:271-277 show one forged signature can authorize fund movement and self-call upgrades."
  claims: "7d5531c76b89a84b1ca492b4d3bce2f82b1aef4d4894778998c7fa1d773092fe"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src/CoinbaseSmartWallet.sol line 20 names @author Coinbase with its repository, and every other claim re-ran ok at the block."
  claims: "b99b8a69eeb862a326f827d4c332b28c52879bd47daee3b34d04d01c805bb4c9"
related: []
---

## What happens

This wallet runs any user operation or ERC-1271 signature that one owner signs. One of its owners is a passkey, checked as a P-256 signature. A quantum attacker who derives a passkey's private key from its public key signs as that owner and moves the funds or upgrades the wallet.

## Evidence

- The [verified code](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) checks a 64-byte owner as a P-256 passkey with WebAuthn, and one owner's signature authorizes a user operation.
- Its [owner functions](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) let any one owner move funds, add or remove owners and upgrade the wallet.
- The [wallet](https://etherscan.io/address/0xb19ca21121ede7d9b65b997eed0330f052899954) has 3 current owners: 1 passkey (P-256) key and 2 addresses.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to CoinbaseSmartWallet 0x00000110dcdedc9581cb5ecb8467282f2926534d (verified, author Coinbase). validateUserOp (line 191) calls _isValidSignature, which loads ownerAtIndex(sigWrapper.ownerIndex) (line 320). A 64-byte owner (line 337) is an uncompressed P-256 key (x, y) verified by WebAuthn.verify (line 342), which calls the 0x100 precompile (WebAuthn.sol line 52) and falls back to FreshCryptoLib (line 162). A 32-byte owner is an address checked with SignatureCheckerLib (line 334). One valid owner signature lets the EntryPoint run execute or executeBatch (line 242); owners can add and remove owners (MultiOwnable lines 101 and 121) and upgrade (_authorizeUpgrade onlyOwner, line 352). The passkey's public key is stored in the wallet and readable by anyone, which is all a quantum attacker needs. Address owners are exposed too once their keys have signed; this card is about the passkey.

### Checks

- Owner slots read at block 26,588,900 with nextOwnerIndex() and ownerAtIndex(i): 3 slots; P-256 at index 0, address at index 1, address at index 2.
- Value read at block 26,588,900; this address alone.
- Chosen from the accounts that emitted CoinbaseSmartWallet's AddOwner(uint256,bytes) with a 64-byte owner from block 19,000,000 on (XATU logs, 14,046 accounts), ranked by last ETH balance and net USDC, USDT, WETH and cbBTC flows; the ten richest are in #303, and this is one of the next ten.
- Ruled out: a contract-wide admin: each wallet's owners alone upgrade it.
- Not read: transactions, so activity is left empty.
- eth_getCode at block 26,588,900: 61 bytes
- EIP-1967 implementation slot at block 26,588,900: 0x00000110dcdedc9581cb5ecb8467282f2926534d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,900: no answer
- Sourcify/Blockscout for 0xb19ca21121ede7d9b65b997eed0330f052899954: not verified
- Sourcify/Blockscout for 0x00000110dcdedc9581cb5ecb8467282f2926534d: verified, name CoinbaseSmartWallet
- value at block 26,588,900: 16.60 ETH + 0 priced tokens = $23,670

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
