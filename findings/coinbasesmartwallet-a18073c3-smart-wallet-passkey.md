---
id: coinbasesmartwallet-a18073c3-smart-wallet-passkey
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
  address: "0xa18073c3496ab82fe61fb59bcdda1677b539d4c1"
  name: "CoinbaseSmartWallet"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa18073c3496ab82fe61fb59bcdda1677b539d4c1#code
  proxy_of: "0x000100abaad02f1cfc8bbe32bd5a564817339e72"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 82764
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
  says: 'an owner can add an owner, an address or a contract signer'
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
  call: '0xa18073c3496ab82fe61fb59bcdda1677b539d4c1'
  fn: 'nextOwnerIndex()(uint256)'
  is: '2'
  says: 'the wallet has used 2 owner slots'
  for:
  - evidence-3
- id: owner0
  call: '0xa18073c3496ab82fe61fb59bcdda1677b539d4c1'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 0
  is: '0x297944ee4fe666a6ee71daf2ef98a4d066b660f459531b8ac1db8daf8cbe8413d45aca9a8f6ee5ab484b3574d9330c01dcacffb5e67d77b3860fc86c1632a389'
  says: 'owner slot 0 holds a 64-byte P-256 public key'
  for:
  - evidence-3
  - justification
- id: owner1
  call: '0xa18073c3496ab82fe61fb59bcdda1677b539d4c1'
  fn: 'ownerAtIndex(uint256)(bytes)'
  args:
  - 1
  is: '0x0000000000000000000000007f1a106366b3cf4e0d67216fe89e170ef01172f8'
  says: 'owner slot 1 holds a 32-byte address owner'
  for:
  - evidence-3
- id: team
  source: "0x000100abaad02f1cfc8bbe32bd5a564817339e72"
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
  note: "tools/verify_card.py, another model, from --prepare: Pinned owner reads show a live P-256 owner; CoinbaseSmartWallet.sol:170,297-331 and MultiOwnable.sol:101-125,271-274 establish single-owner spending, upgrades and signer replacement."
  claims: "0733707deb62237120a6d1b63912d4a236b239104d02d9dbfb86dcbe4d6e9fb4"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src/CoinbaseSmartWallet.sol line 20 names @author Coinbase with its repository, and every other claim re-ran ok at the block."
  claims: "05ca7cae495200abe45e2ba17d5048b0e600f846ea616577ef64c496a4f617da"
related: []
---

## What happens

This wallet runs any user operation or ERC-1271 signature that one owner signs. One of its owners is a passkey, checked as a P-256 signature. A quantum attacker who derives a passkey's private key from its public key signs as that owner and moves the funds or upgrades the wallet.

## Evidence

- The [verified code](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) checks a 64-byte owner as a P-256 passkey with WebAuthn, and one owner's signature authorizes a user operation.
- Its [owner functions](https://etherscan.io/address/0x000100abaad02f1cfc8bbe32bd5a564817339e72#code) let any one owner move funds, add or remove owners and upgrade the wallet.
- The [wallet](https://etherscan.io/address/0xa18073c3496ab82fe61fb59bcdda1677b539d4c1) has 2 current owners: 1 passkey (P-256) key and 1 address.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to CoinbaseSmartWallet 0x000100abaad02f1cfc8bbe32bd5a564817339e72 (verified, author Coinbase). validateUserOp (line 170) calls _isValidSignature, which loads ownerAtIndex(sigWrapper.ownerIndex) (line 299). A 64-byte owner (line 316) is an uncompressed P-256 key (x, y) verified by WebAuthn.verify (line 321), which calls the 0x100 precompile (WebAuthn.sol line 52) and falls back to FreshCryptoLib (line 162). A 32-byte owner is an address checked with SignatureCheckerLib (line 313). One valid owner signature lets the EntryPoint run execute or executeBatch (line 221); owners can add and remove owners (MultiOwnable lines 101 and 121) and upgrade (_authorizeUpgrade onlyOwner, line 331). The passkey's public key is stored in the wallet and readable by anyone, which is all a quantum attacker needs. Address owners are exposed too once their keys have signed; this card is about the passkey.

### Checks

- Owner slots read at block 26,588,900 with nextOwnerIndex() and ownerAtIndex(i): 2 slots; P-256 at index 0, address at index 1.
- Value read at block 26,588,900; this address alone.
- Chosen from the accounts that emitted CoinbaseSmartWallet's AddOwner(uint256,bytes) with a 64-byte owner from block 19,000,000 on (XATU logs, 14,046 accounts), ranked by last ETH balance and net USDC, USDT, WETH and cbBTC flows; the ten richest are in #303, and this is one of the next ten.
- Ruled out: a contract-wide admin: each wallet's owners alone upgrade it.
- Not read: transactions, so activity is left empty.
- eth_getCode at block 26,588,900: 61 bytes
- EIP-1967 implementation slot at block 26,588,900: 0x000100abaad02f1cfc8bbe32bd5a564817339e72
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,900: no answer
- Sourcify/Blockscout for 0xa18073c3496ab82fe61fb59bcdda1677b539d4c1: not verified
- Sourcify/Blockscout for 0x000100abaad02f1cfc8bbe32bd5a564817339e72: verified, name CoinbaseSmartWallet
- value at block 26,588,900: 57.99 ETH + 1 priced token = $82,764

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
