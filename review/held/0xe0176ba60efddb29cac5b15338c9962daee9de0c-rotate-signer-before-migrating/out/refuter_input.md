# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PREMINT Collector's mint signer must be replaced before it takes real code

Contract: PREMINTCollector 0xe0176ba60efddb29cac5b15338c9962daee9de0c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 775 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe0176ba60efddb29cac5b15338c9962daee9de0c#code)

Why this severity: Minting is sold out; a live owner can reopen it and replace the signer key before it moves to real code.

What happens: Signed mints need an ECDSA signature from a key in the owner's signer set. All 10,000 tokens are sold, so minting is closed until the owner raises the inventory. A signer whose account takes real code stops counting until the owner adds a new key; an EIP-7702 delegation keeps working.

What the team can do: Before the signer's account moves to real code, add a new key with addSigner and drop the old one with removeSigner.

Evidence:
- The [mint function](https://etherscan.io/address/0xe0176ba60efddb29cac5b15338c9962daee9de0c#code) accepts a signature only when ECDSA recovers a key in the signer set, which holds one key without code.
- All 10,000 tokens are sold. The [owner](https://etherscan.io/address/0x092120633b0dfa03265df824e12ebe8a26810921) can raise the inventory with setSellerConfig and change signers with addSigner and removeSigner.
- A [signed mint](https://etherscan.io/tx/0x705d55e4bd0a683a84f9814aba1d6feb5d4032c3fa9e65bf3a0418604ca1eda0) went through in 2022.

# Sentences of What happens

- what-1: Signed mints need an ECDSA signature from a key in the owner's signer set.  (checks: mintsrc, ecdsa, addsigner)
- what-2: All 10,000 tokens are sold, so minting is closed until the owner raises the inventory.  (checks: sold, config, freeq, soldout, setcfg, owner)
- what-3: A signer whose account takes real code stops counting until the owner adds a new key; an EIP-7702 delegation keeps working.  (checks: ecdsa, no1271, no1271legacy, addsigner)

# Other parts and their checks

- evidence-1: checks mintsrc, ecdsa, setlen, set0, signercode
- evidence-2: checks sold, config, setcfg, addsigner, removesigner, owner, ownernonce
- evidence-3: checks tx
- justification: checks ecdsa, sold, config, setcfg, addsigner, owner, ownernonce
- action: checks addsigner, removesigner, owner, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mintsrc: mint requires a valid signature from the signer set, then sells one token at the signed price
    {"source": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "file": "contracts/PREMINTCollector.sol", "lines": [62, 74], "has": "signers.requireValidSignature( signaturePayload(to, price, nonce), sig, usedMessages ); _purchase(to, 1, price);"}
    found: /contracts/PREMINTCollector.sol lines 62-74: function mint( address to, uint256 price, bytes32 nonce, bytes calldata sig ) external payable { signers.requireValidSig
- [ok] ecdsa: the signature is recovered with ECDSA and the address must be in the signer set
    {"source": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "file": "@divergencetech/ethier/contracts/crypto/SignatureChecker.sol", "line": 78, "has": "return signers.contains(ECDSA.recover(message, signature));"}
    found: @divergencetech/ethier/contracts/crypto/SignatureChecker.sol lines 78-78: return signers.contains(ECDSA.recover(message, signature));
- [ok] addsigner: the owner can add a signer
    {"source": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "file": "@divergencetech/ethier/contracts/crypto/SignerManager.sol", "lines": [24, 26], "has": "function addSigner(address signer) external onlyOwner { signers.add(signer);"}
    found: @divergencetech/ethier/contracts/crypto/SignerManager.sol lines 24-26: function addSigner(address signer) external onlyOwner { signers.add(signer); }
- [ok] removesigner: the owner can remove a signer
    {"source": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "file": "@divergencetech/ethier/contracts/crypto/SignerManager.sol", "lines": [31, 33], "has": "function removeSigner(address signer) external onlyOwner { signers.remove(signer);"}
    found: @divergencetech/ethier/contracts/crypto/SignerManager.sol lines 31-33: function removeSigner(address signer) external onlyOwner { signers.remove(signer); }
- [ok] setlen: the signer set holds one key
    {"storage": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "slot": "0x14", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] set0: the one signer is 0xde705d24844424139f77290a157e4f82eda5ec8c
    {"storage": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "slot": "0xce6d7b5282bd9a3661ae061feed1dbda4e52ab073b1f9285be6e155d9c38d4ec", "is": "0x000000000000000000000000de705d24844424139f77290a157e4f82eda5ec8c"}
    found: 0x000000000000000000000000de705d24844424139f77290a157e4f82eda5ec8c
- [ok] signercode: the signer account has no code
    {"code": "0xde705d24844424139f77290a157e4f82eda5ec8c", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who can change signers and the sale config
    {"call": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "fn": "owner()(address)", "is": "0x092120633b0dfa03265df824e12ebe8a26810921"}
    found: 0x092120633b0dfa03265df824e12ebe8a26810921
- [ok] ownernonce: the owner is a live account that has sent 802 transactions
    {"nonce": "0x092120633b0dfa03265df824e12ebe8a26810921", "is": 802}
    found: 802
- [ok] sold: 10,000 tokens are sold
    {"call": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "fn": "totalSold()(uint256)", "is": 10000}
    found: 10000
- [ok] config: the inventory is 10,000 with 930 reserved free, and neither the inventory nor the free quota is locked
    {"call": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "fn": "sellerConfig()(uint256,uint256,uint256,uint248,bool,bool,bool)", "is": [10000, 10, 0, 930, true, false, false]}
    found: 10000, 10, 0, 930, True, False, False
- [ok] freeq: the 930 free tokens are all minted, so the 9,070 for sale are sold too
    {"call": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "fn": "purchaseFreeOfCharge(address,uint256)()", "args": ["0x092120633b0dfa03265df824e12ebe8a26810921", 1], "from": "0x092120633b0dfa03265df824e12ebe8a26810921", "reverts_with": "Seller: Free quota exceeded"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Seller: Free quota exceeded', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000)
- [ok] soldout: a purchase reverts once the inventory for sale is used up
    {"source": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "file": "@divergencetech/ethier/contracts/sales/Seller.sol", "lines": [234, 243], "has": "n = Math.min(n, maxAvailable - sold); require(n > 0, \"Seller: Sold out\");"}
    found: @divergencetech/ethier/contracts/sales/Seller.sol lines 234-243: if (config.reserveFreeQuota) { maxAvailable = config.totalInventory - config.freeQuota; sold = _totalSold.current() - pu
- [ok] setcfg: the owner can set a new sale config, including a larger inventory when it is not locked
    {"source": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "file": "@divergencetech/ethier/contracts/sales/Seller.sol", "lines": [56, 81], "has": "function setSellerConfig(SellerConfig memory config) public onlyOwner {"}
    found: @divergencetech/ethier/contracts/sales/Seller.sol lines 56-81: function setSellerConfig(SellerConfig memory config) public onlyOwner { require( config.totalInventory >= config.freeQuo
- [ok] no1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "has": "1626ba7e", "absent": true}
    found: absent in 15,112 bytes
- [ok] no1271legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "has": "20c13b0b", "absent": true}
    found: absent in 15,112 bytes
- [ok] tx: a signed mint (selector 0x96d66de0) to this contract succeeded
    {"tx": "0x705d55e4bd0a683a84f9814aba1d6feb5d4032c3fa9e65bf3a0418604ca1eda0", "to": "0xe0176ba60efddb29cac5b15338c9962daee9de0c", "ok": true}
    found: block 14,501,591, to 0xe0176ba60efddb29cac5b15338c9962daee9de0c, succeeded
