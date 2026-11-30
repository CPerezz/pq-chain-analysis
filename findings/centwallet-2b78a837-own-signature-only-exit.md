---
id: centwallet-2b78a837-own-signature-only-exit
format: 2
title: Cent wallets lock if all linked keys take real code first
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a wallet's linked keys move to real code; withdrawals need a linked key's signature.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  name: CentWallet
  code: verified
  code_url: https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 70053
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell wallet holders to withdraw, or link a key without real code, before moving their linked keys' accounts
  to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 74
  has: wallets[walletID].balance += msg.value;
  says: deposits are credited to a wallet
  for:
  - what
  - whose
- id: escrow
  call: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  fn: getEscrowBalance()(uint256)
  args: []
  is: '0'
  says: nothing is in the admins' escrow
  for:
  - what
  - whose
- id: wd-admin
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 170
  has: uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public
  says: withdraw is sent by an admin
  for:
  - what
- id: wd-sig
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  lines:
  - 187
  - 189
  has: getWithdrawDigest(walletID, recipient, value, nonce), v[i], r[i], s[i]
  says: withdraw recovers the signer of the withdraw digest
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wd-linked
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 196
  has: wallet.linked[signer] &&
  says: the signer must be linked to the wallet
  for:
  - evidence-1
  - justification
  - what
- id: link-sig
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 107
  has: if (wallet.linked[signer] || walletID == getWalletDigest(nameIDs[i], signer)) {
  says: a new key is linked only on a linked or root key's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 246
  has: return ecrecover(prefixedMessage, v, r, s);
  says: signatures are recovered with ecrecover
  for:
  - what
- id: no-1271
  bytecode: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  is: '38820242678360842553'
  says: the contract holds 38.82 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-2b78a837, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CentWallet (38.82 ETH): a wallet pays out only on the ECDSA signature of a key linked to that
    wallet, so a key holder that moves its account to real code locks its own balance. Re-rated HIGH to INFORMATIONAL,
    PQ-16. No calls in the 90 days. Refuter agreed with no objection; it noted the admin submits users'' signed
    debit vouchers later, a possible separate PQ-15 issue, added by the reader as its own row.'
related: []
---

## What happens

It holds 38.82 ETH credited to user wallets. An admin pays a wallet out only on the ECDSA signature of a key linked to it. Once all of a wallet's linked keys take real code, its balance stays here; an EIP-7702 delegation keeps working. No calls in the last 90 days.

## Evidence

- [withdraw and link](https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code) accept only an ecrecover signature from a key already linked to the wallet.

## Reviewer notes

### Mechanism

deposit (lines 71-77) credits msg.value to a wallet ID. withdraw (lines 165-205) is onlyAdmin; for each item it recovers the signer with ecrecover (getMessageSigner, line 246) over the withdraw digest and pays only if wallet.linked[signer] (line 196). debit (139-148) moves a balance to the admins' escrow under the same linked-key check. link (101-108) adds a key only on a signature from a key already linked, or from the root key the wallet ID is derived from. No function moves a wallet balance without a linked key's signature; admins cannot. Escrow balance is 0 at the block. Not upgradeable. Last recovery at block 21,089,621; no calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: Same act by direct call: every wallet function is onlyAdmin; a user cannot withdraw by calling.
- Ruled out: An admin path to the balances: settle only moves escrow (0) into wallets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
