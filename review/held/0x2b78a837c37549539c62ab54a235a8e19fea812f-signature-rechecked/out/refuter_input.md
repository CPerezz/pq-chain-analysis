# The author proposes: question



Questions:
- A user has no on-chain way to cancel or invalidate a debit voucher once signed: debit() is callable only by an admin (line 122), and the only function that changes wallet.debitNonce or wallet.linked for a wallet is the admin-submitted debit() and link() (lines 97-157); nothing lets the user named in a wallet act directly. So the signer cannot take a voucher back without migrating, and the PQ-15 exception in patterns.md ("a voucher the signer can cancel") does not apply here. What is still open: does Cent (the admin) actually deliver something to the user off chain in exchange for a voucher before submitting debit() on chain, so that a later void (once the user's account has real code) makes Cent lose what it already gave? debit() is itself the only on-chain step, so this rests entirely on an off-chain fact the chain cannot show. Reader: does Cent's documentation or the team confirm vouchers are honoured (credited, a service given) before the admin submits them on chain?

# The author's checks, as run

- [ok] debit-admin: only an admin submits debit vouchers
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 122, "has": "uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public"}
    found: CentWallet.sol lines 122-122: uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public
- [ok] debit-check: a voucher debits only if its ECDSA signer is linked and its nonce is strictly greater than the stored one; otherwise it is silently skipped
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "lines": [145, 150], "has": "wallet.linked[signer]"}
    found: CentWallet.sol lines 145-150: if ( wallet.debitNonce < nonce && wallet.balance >= value && wallet.linked[signer] ) { wallet.debitNonce = nonce;
- [ok] link-admin: link, the only other function touching wallet.linked, is also admin-only
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "line": 87, "has": "uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public"}
    found: CentWallet.sol lines 87-87: uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public
- [ok] settle: settle only pays out of escrow already debited; it is not where a voucher is first acted on
    {"source": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "file": "CentWallet.sol", "lines": [220, 229], "has": "require(value <= remainingEscrow);"}
    found: CentWallet.sol lines 220-229: uint256 remainingEscrow = escrowBalance; for (uint i = 0; i < walletIDs.length; i++) { bytes32 walletID = walletIDs[i]; 
- [ok] escrow: no debited escrow is pending at the block
    {"call": "0x2b78a837c37549539c62ab54a235a8e19fea812f", "fn": "getEscrowBalance()(uint256)", "is": "0"}
    found: 0
- [ok] balance: the contract holds 38.8 ETH in user wallet balances
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2b78a837c37549539c62ab54a235a8e19fea812f"], "is": "38820242678360842553"}
    found: 38820242678360842553
