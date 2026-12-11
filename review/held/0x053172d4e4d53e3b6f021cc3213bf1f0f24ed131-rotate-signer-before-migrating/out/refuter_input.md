# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TheTwoBoys mint key must be replaced before it moves to real code

Contract: TheTwoBoys 0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code)

Why this severity: The mint is dormant; if reopened, it breaks only when its key takes real code, and the owner can replace it.

What happens: TheTwoBoys gives a free NFT mint only to callers whose request is signed with ECDSA by one stored key. The mint is dormant: no key is set and the sale is off, but the owner can set both again. If a key is set and its account later takes real code, mints stop; an EIP-7702 delegation keeps working.

What the team can do: Replace the mint signing key with setSignatureVerifier before its account moves to real code, if the mint is reopened.

Evidence:
- [_froopyMint](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) reverts unless the signature recovers to the stored signatureVerifier.
- [setSignatureVerifier](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) lets the owner replace the key at any time.

# Sentences of What happens

- what-1: TheTwoBoys gives a free NFT mint only to callers whose request is signed with ECDSA by one stored key.  (checks: recover, freemint)
- what-2: The mint is dormant: no key is set and the sale is off, but the owner can set both again.  (checks: verifier, sale, setter, reopen, owner, owner-eoa)
- what-3: If a key is set and its account later takes real code, mints stop; an EIP-7702 delegation keeps working.  (checks: recover, no1271, no1271oz)

# Other parts and their checks

- evidence-1: checks recover
- evidence-2: checks setter, owner
- justification: checks recover, verifier, sale, setter, owner, owner-eoa
- action: checks setter, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the mint reverts unless the ECDSA signature recovers to the stored signatureVerifier
    {"source": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "file": "contracts/TheTwoBoys.sol", "line": 102, "has": "if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizeableHash();"}
    found: contracts/TheTwoBoys.sol lines 102-102: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizeableHash();
- [ok] freemint: freeMint goes through the signed check and mints to the caller
    {"source": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "file": "contracts/TheTwoBoys.sol", "lines": [84, 107], "has": "_mint(msg.sender, _quantity, \"\", false);"}
    found: contracts/TheTwoBoys.sol lines 84-107: function freeMint(bytes memory _signature, uint256 _nonce, bool _toStake) external callerIsUser validatePublicSaleActive
- [ok] setter: setSignatureVerifier, owner only, replaces the signing key
    {"source": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "file": "contracts/TheTwoBoys.sol", "lines": [206, 211], "has": "signatureVerifier = _signatureVerifier;"}
    found: contracts/TheTwoBoys.sol lines 206-211: function setSignatureVerifier(address _signatureVerifier) external onlyOwner { signatureVerifier = _signatureVerifier; }
- [ok] reopen: setSaleActive, owner only, opens the sale again
    {"source": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "file": "contracts/TheTwoBoys.sol", "lines": [214, 216], "has": "saleState = MintType.PUBLIC_MINT;"}
    found: contracts/TheTwoBoys.sol lines 214-216: function setSaleActive() external onlyOwner { saleState = MintType.PUBLIC_MINT; }
- [ok] verifier: no signing key is set at the block
    {"call": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "fn": "signatureVerifier()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] sale: the sale is INACTIVE at the block
    {"call": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "fn": "saleState()(uint8)", "args": [], "is": "0"}
    found: 0
- [ok] owner: the owner at the block
    {"call": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "fn": "owner()(address)", "args": [], "is": "0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b"}
    found: 0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b
- [ok] owner-eoa: the owner is a live account that has sent 1,295 transactions
    {"nonce": "0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b", "min": 1295}
    found: 1295
- [ok] no1271: the code has no ERC-1271 path
    {"selector": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271oz: the code has no shifted ERC-1271 selector either
    {"bytecode": "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131", "has": "0b135d3f", "absent": true}
    found: absent in 13,022 bytes
