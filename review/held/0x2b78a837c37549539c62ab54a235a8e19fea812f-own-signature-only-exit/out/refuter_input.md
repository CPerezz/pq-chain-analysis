# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Cent wallets lock if all linked keys take real code first

Contract: CentWallet 0x2b78a837c37549539c62ab54a235a8e19fea812f
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $70,053, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code)

Why this severity: Breaks only if a wallet's linked keys move to real code; withdrawals need a linked key's signature.

What happens: It holds 38.82 ETH credited to user wallets. An admin pays a wallet out only on the ECDSA signature of a key linked to it. Once all of a wallet's linked keys take real code, its balance stays here; an EIP-7702 delegation keeps working. No calls in the last 90 days.

What the team can do: Tell wallet holders to withdraw, or link a key without real code, before moving their linked keys' accounts to real code.

Evidence:
- [withdraw and link](https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code) accept only an ecrecover signature from a key already linked to the wallet.

# Sentences of What happens

- what-1: It holds 38.82 ETH credited to user wallets. An admin pays a wallet out only on the ECDSA signature of a key linked to it.  (checks: eth, deposit, escrow, wd-admin, wd-sig, wd-linked)
- what-2: Once all of a wallet's linked keys take real code, its balance stays here; an EIP-7702 delegation keeps working. No calls in the last 90 days.  (checks: wd-sig, link-sig, recover, no-1271)

# Other parts and their checks

- evidence-1: checks wd-sig, wd-linked, link-sig
- justification: checks wd-sig, wd-linked, link-sig
- action: checks wd-sig, link-sig
- whose (users): checks deposit, escrow
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] deposit: deposits are credited to a wallet
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 74, "has": "wallets[walletID].balance += msg.value;"}
    found: CentWallet.sol lines 74-74: wallets[walletID].balance += msg.value;
- [ok] escrow: nothing is in the admins' escrow
    {"call": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "fn": "getEscrowBalance()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] wd-admin: withdraw is sent by an admin
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 170, "has": "uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public"}
    found: CentWallet.sol lines 170-170: uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public
- [ok] wd-sig: withdraw recovers the signer of the withdraw digest
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "lines": [187, 189], "has": "getWithdrawDigest(walletID, recipient, value, nonce), v[i], r[i], s[i]"}
    found: CentWallet.sol lines 187-189: address signer = getMessageSigner( getWithdrawDigest(walletID, recipient, value, nonce), v[i], r[i], s[i] );
- [ok] wd-linked: the signer must be linked to the wallet
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 196, "has": "wallet.linked[signer] &&"}
    found: CentWallet.sol lines 196-196: wallet.linked[signer] &&
- [ok] link-sig: a new key is linked only on a linked or root key's signature
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 107, "has": "if (wallet.linked[signer] || walletID == getWalletDigest(nameIDs[i], signer)) {"}
    found: CentWallet.sol lines 107-107: if (wallet.linked[signer] || walletID == getWalletDigest(nameIDs[i], signer)) {
- [ok] recover: signatures are recovered with ecrecover
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 246, "has": "return ecrecover(prefixedMessage, v, r, s);"}
    found: CentWallet.sol lines 246-246: return ecrecover(prefixedMessage, v, r, s);
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "has": "1626ba7e", "absent": true}
    found: absent in 6,414 bytes
- [ok] eth: the contract holds 38.82 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2b78a837c37549539c62ab54a235a8e19fea812f"], "is": "38820242678360842553"}
    found: 38820242678360842553
