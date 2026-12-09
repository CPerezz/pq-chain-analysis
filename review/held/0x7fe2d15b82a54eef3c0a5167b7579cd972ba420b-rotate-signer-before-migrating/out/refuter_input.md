# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Breeder whitelist signer must be replaced before it moves to real code

Contract: Breeder 0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,384, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code)

Why this severity: Whitelist mints stop if the signing key's account takes real code; the owner can set a new key.

What happens: The whitelist mint needs an ECDSA signature from a stored key, which the owner can replace. If that key's account takes real code, the mint fails; an EIP-7702 delegation keeps working. The window ended at block 17,770,812; the owner, a whitelister, can reopen it.

What the team can do: Set a new key with setWhitelistSigningAddress before the signing account moves to real code.

Evidence:
- [mintWhitelistedChronic](https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code) requires the recovered address to equal the stored whitelist signing key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code) lets the owner replace that key.

# Sentences of What happens

- what-1: The whitelist mint needs an ECDSA signature from a stored key, which the owner can replace.  (checks: recover, setter)
- what-2: If that key's account takes real code, the mint fails; an EIP-7702 delegation keeps working.  (checks: recover)
- what-3: The window ended at block 17,770,812; the owner, a whitelister, can reopen it.  (checks: wlblock, wlrole, setwl)

# Other parts and their checks

- evidence-1: checks recover, mintwl
- evidence-2: checks setter, owner
- justification: checks recover, setter, owner
- action: checks setter, owner, ownercode
- whose (operator): checks k-bal, k-withdraw
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the recovered address must equal the stored whitelist signing key
    {"source": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "file": "contracts/Breeder.sol", "lines": [1899, 1900], "has": "require(recoveredAddress == whitelistSigningKey, \"Invalid Signature\");"}
    found: contracts/Breeder.sol lines 1899-1900: address recoveredAddress = digest.recover(signature); require(recoveredAddress == whitelistSigningKey, "Invalid Signatur
- [ok] mintwl: the whitelist mint runs the signature check
    {"source": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "file": "contracts/Breeder.sol", "line": 2235, "has": "requiresWhitelist(signature)"}
    found: contracts/Breeder.sol lines 2235-2235: function mintWhitelistedChronic(bytes calldata signature) external payable whenNotPaused requiresWhitelist(signature) {
- [ok] setter: the owner can replace the signing key
    {"source": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "file": "contracts/Breeder.sol", "lines": [1879, 1880], "has": "function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {"}
    found: contracts/Breeder.sol lines 1879-1880: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner { whitelistSigningKey = newSigningKey;
- [ok] owner: the owner at the block
    {"call": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "fn": "owner()(address)", "is": "0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d"}
    found: 0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d
- [ok] ownercode: the owner account has no code
    {"code": "0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d", "is": "empty"}
    found: empty, 0 bytes
- [ok] wlblock: the whitelist window ended at block 17,770,812
    {"call": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "fn": "wlBlock()(uint40)", "is": "17770812"}
    found: 17770812
- [ok] wlrole: the owner holds the whitelister role
    {"call": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x8619cecd8b9e095ab43867f5b69d492180450fe862e6b50bfbfb24b75dd84c8a", "0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d"], "is": "true"}
    found: True
- [ok] setwl: the whitelist mint needs the block to be within wlBlock, which setWhitelist sets
    {"source": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "file": "contracts/Breeder.sol", "line": 2237, "has": "require(block.number <= wlBlock"}
    found: contracts/Breeder.sol lines 2237-2237: require(block.number <= wlBlock, "whitelist timeline is finished");
- [ok] k-bal: the contract holds 1.875 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b"], "is": "1875000000000000000"}
    found: 1875000000000000000
- [ok] k-withdraw: only the finance role withdraws the contract's ETH
    {"source": "0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b", "file": "contracts/Breeder.sol", "lines": [2288, 2292], "has": "_asyncTransfer(to, amount);"}
    found: contracts/Breeder.sol lines 2288-2292: function withdraw(uint256 amount) external whenNotPaused { require(hasRole(FINANCE_ROLE, msg.sender), "Caller is not a f
