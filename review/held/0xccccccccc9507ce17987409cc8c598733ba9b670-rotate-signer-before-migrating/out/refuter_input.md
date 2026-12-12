# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Coin's signed mint stops if its signer's account takes real code

Contract: Coin 0xccccccccc9507ce17987409cc8c598733ba9b670
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 100 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.

What happens: Coin mints to a caller with a signature from its stored signer key. If that account takes real code, every mint fails the signature check until the owner sets a new key; an EIP-7702 delegation still works. The owner can replace the key, reopen the closed window, and mint without a signature check.

What the team can do: Replace the signer with setSigner before that account takes real code, and reopen the mint only with a signer that has no real code.

Evidence:
- [mint](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) recovers the signature with ECDSA and accepts it only when the recovered address equals the stored signer.
- [setSigner](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) and setMintEnd are owner-only; the [owner](https://etherscan.io/address/0x56d7303fb0d0781c2fbef962d7f9461bf416916f) is an account with no code that has sent 186 transactions.
- The [contract](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) rejects every mint with MintClosed at this block, and the owner can reopen the window with setMintEnd.

# Sentences of What happens

- what-1: Coin mints to a caller with a signature from its stored signer key.  (checks: mint-entry, recover, signer-eq, signer)
- what-2: If that account takes real code, every mint fails the signature check until the owner sets a new key; an EIP-7702 delegation still works.  (checks: zero-on-fail, signer-eq, signer-code, setter)
- what-3: The owner can replace the key, reopen the closed window, and mint without a signature check.  (checks: setter, adminmint, setmintend, mint-closed, owner, owner-code)

# Other parts and their checks

- evidence-1: checks recover, signer-eq
- evidence-2: checks setter, setmintend, owner, owner-code, owner-nonce
- evidence-3: checks mint-closed, setmintend, owner
- justification: checks signer-eq, setter, owner, no-1271
- action: checks setter, setmintend, owner, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint-entry: mint takes a quantity, a nonce and a signature
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "line": 36, "has": "function mint(uint256 quantity, uint64 nonce, bytes calldata signature) public {"}
    found: src/Fundrop/coin/Coin.sol lines 36-36: function mint(uint256 quantity, uint64 nonce, bytes calldata signature) public {
- [ok] window: guard: mint reverts while the block time is past the stored mint end
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "line": 37, "has": "if (block.timestamp > mintEnd) revert MintClosed();"}
    found: src/Fundrop/coin/Coin.sol lines 37-37: if (block.timestamp > mintEnd) revert MintClosed();
- [ok] mintend: the stored mint end the window compares against
    {"call": "0xccccccccc9507ce17987409cc8c598733ba9b670", "fn": "mintEnd()(uint256)", "is": 1707881063}
    found: 1707881063
- [ok] mint-closed: guard: a mint call at this block reverts MintClosed
    {"call": "0xccccccccc9507ce17987409cc8c598733ba9b670", "fn": "mint(uint256,uint64,bytes)", "args": [1, 0, "0x1234"], "reverts_with": "0x589ed34b"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x589ed34b'})
- [ok] nonce: guard: a per-sender nonce mark rejects only a repeated sender and nonce
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "lines": [39, 40], "has": "if (_mintedSeeds[id]) revert MintedAlready();"}
    found: src/Fundrop/coin/Coin.sol lines 39-40: bytes32 id = (bytes32(uint256(uint160(msg.sender)) << 96)) | bytes32(uint256(nonce)); if (_mintedSeeds[id]) revert Minte
- [ok] recover: mint recovers the signer from the quantity, nonce, caller and chain id
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "lines": [42, 43], "has": "ECDSA.tryRecoverCalldata(keccak256(abi.encodePacked(quantity, nonce, msg.sender, block.chainid)), signature);"}
    found: src/Fundrop/coin/Coin.sol lines 42-43: address recovered = ECDSA.tryRecoverCalldata(keccak256(abi.encodePacked(quantity, nonce, msg.sender, block.chainid)), si
- [ok] signer-eq: mint accepts the signature only when it recovers to the stored signer
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "line": 44, "has": "if (recovered != signer) revert InvalidSignature();"}
    found: src/Fundrop/coin/Coin.sol lines 44-44: if (recovered != signer) revert InvalidSignature();
- [ok] zero-on-fail: a recovery that returns nothing yields address(0), which never equals a set signer
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "lib/solady/src/utils/ECDSA.sol", "lines": [286, 289], "has": "result := mload(xor(0x60, returndatasize()))"}
    found: lib/solady/src/utils/ECDSA.sol lines 286-289: // Restore the zero slot. mstore(0x60, 0) // `returndatasize()` will be `0x20` upon success, and `0x00` otherwise. resul
- [ok] all-gas: the precompile is given all gas, so no fixed gas amount can fail
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "lib/solady/src/utils/ECDSA.sol", "lines": [276, 285], "has": "gas(), // Amount of gas left for the transaction."}
    found: lib/solady/src/utils/ECDSA.sol lines 276-285: pop( staticcall( gas(), // Amount of gas left for the transaction. 0x01, // Address of `ecrecover`. 0x00, // Start of in
- [ok] setter: the owner replaces the signer with setSigner
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "lines": [87, 89], "has": "function setSigner(address _signer) public onlyOwner {"}
    found: src/Fundrop/coin/Coin.sol lines 87-89: function setSigner(address _signer) public onlyOwner { signer = _signer; }
- [ok] setmintend: the owner moves the mint window with setMintEnd
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "lines": [95, 97], "has": "function setMintEnd(uint256 _mintEnd) public onlyOwner {"}
    found: src/Fundrop/coin/Coin.sol lines 95-97: function setMintEnd(uint256 _mintEnd) public onlyOwner { mintEnd = _mintEnd; }
- [ok] adminmint: the owner mints without checking a signature
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "src/Fundrop/coin/Coin.sol", "lines": [77, 80], "has": "function adminMint(address to, uint256 quantity, uint64 nonce, bytes calldata signature) public onlyOwner {"}
    found: src/Fundrop/coin/Coin.sol lines 77-80: function adminMint(address to, uint256 quantity, uint64 nonce, bytes calldata signature) public onlyOwner { if (adminMin
- [ok] adminmint-open: the owner's signature-free mint is not revoked
    {"call": "0xccccccccc9507ce17987409cc8c598733ba9b670", "fn": "adminMintRevoked()(bool)", "is": false}
    found: False
- [ok] owner: the owner at this block
    {"call": "0xccccccccc9507ce17987409cc8c598733ba9b670", "fn": "owner()(address)", "is": "0x56d7303fb0d0781c2fbef962d7f9461bf416916f"}
    found: 0x56d7303fb0d0781c2fbef962d7f9461bf416916f
- [ok] owner-code: the owner is an account with no code
    {"code": "0x56d7303fb0d0781c2fbef962d7f9461bf416916f", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 186 transactions
    {"nonce": "0x56d7303fb0d0781c2fbef962d7f9461bf416916f", "is": 186}
    found: 186
- [ok] signer: guard: the stored signer is set to this account
    {"call": "0xccccccccc9507ce17987409cc8c598733ba9b670", "fn": "signer()(address)", "is": "0xf0000e2a7aa452963272e7f934587e47bf2bab27"}
    found: 0xf0000e2a7aa452963272e7f934587e47bf2bab27
- [ok] signer-code: guard: the signer account has no code today, so a valid signature meets the check
    {"code": "0xf0000e2a7aa452963272e7f934587e47bf2bab27", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer key has never sent a transaction
    {"nonce": "0xf0000e2a7aa452963272e7f934587e47bf2bab27", "is": 0}
    found: 0
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xccccccccc9507ce17987409cc8c598733ba9b670", "has": "1626ba7e", "absent": true}
    found: absent in 8,569 bytes
- [ok] no-1271-old: the code holds no legacy isValidSignature selector
    {"bytecode": "0xccccccccc9507ce17987409cc8c598733ba9b670", "has": "20c13b0b", "absent": true}
    found: absent in 8,569 bytes
- [ok] cap: guard: _mint's guards are a zero quantity and a zero recipient; no supply cap
    {"source": "0xccccccccc9507ce17987409cc8c598733ba9b670", "file": "lib/ERC721A/contracts/ERC721A.sol", "lines": [733, 799], "has": "if (toMasked == 0) revert MintToZeroAddress();"}
    found: lib/ERC721A/contracts/ERC721A.sol lines 733-799: function _mint(address to, uint256 quantity) internal virtual { uint256 startTokenId = _currentIndex; if (quantity == 0)
- [ok] supply: 2,891 tokens have been minted
    {"call": "0xccccccccc9507ce17987409cc8c598733ba9b670", "fn": "totalSupply()(uint256)", "is": 2891}
    found: 2891
- [ok] tx-mint: a 2024 transaction to this contract succeeded
    {"tx": "0xd231c69869904bcc2bcb9619023442d82b5beadec9e3829bbd4c2bf0b8b890bc", "to": "0xccccccccc9507ce17987409cc8c598733ba9b670", "ok": true}
    found: block 17,943,624, to 0xccccccccc9507ce17987409cc8c598733ba9b670, succeeded
