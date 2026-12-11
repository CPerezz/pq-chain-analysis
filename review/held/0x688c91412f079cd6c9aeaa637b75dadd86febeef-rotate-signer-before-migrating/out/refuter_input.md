# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CouncilStone mint signer must rotate its key before moving to real code

Contract: CouncilStone 0x688c91412f079cd6c9aeaa637b75dadd86febeef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code)

Why this severity: The free mint works until the signer's account takes real code; the owner can replace the signer first.

What happens: The free mint is open and 305 of 340 stones are minted. It mints to a caller who brings a signature from the stored signer key, checked with ECDSA. The signer has no code and has sent no transaction. If its account takes real code, its signature stops counting; an EIP-7702 delegation still counts.

What the team can do: Call setSignerAddress with a new key before the signer's account moves to real code.

Evidence:
- [The free mint](https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code) requires the mint to be on, supply under the cap and a signature from the stored signer.
- [The signer setter](https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code) is owner-only; the owner is an account with no code.

# Sentences of What happens

- what-1: The free mint is open and 305 of 340 stones are minted.  (checks: active, supply, cap)
- what-2: It mints to a caller who brings a signature from the stored signer key, checked with ECDSA.  (checks: mint, recover, signer-slot)
- what-3: The signer has no code and has sent no transaction.  (checks: signer-code, signer-nonce)
- what-4: If its account takes real code, its signature stops counting; an EIP-7702 delegation still counts.  (checks: recover)

# Other parts and their checks

- evidence-1: checks mint, recover
- evidence-2: checks setter, owner, owner-code, other-reverts
- justification: checks recover, setter, owner, signer-slot
- action: checks setter, owner, other-reverts
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint: freeMint requires the mint switch, room under the cap, an unclaimed caller and a valid signature
    {"source": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "file": "contracts/CouncilStone.sol", "lines": [88, 102], "has": "function freeMint(bytes calldata signature) external nonReentrant {"}
    found: /contracts/CouncilStone.sol lines 88-102: function freeMint(bytes calldata signature) external nonReentrant { require(freeMintActivated, "CouncilStone: Mint not a
- [ok] recover: the stored signer is compared with the address recovered by ECDSA from the signature
    {"source": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "file": "contracts/CouncilStone.sol", "lines": [128, 130], "has": "signerAddress =="}
    found: /contracts/CouncilStone.sol lines 128-130: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
- [ok] setter: the owner can replace the stored signer
    {"source": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "file": "contracts/CouncilStone.sol", "lines": [77, 83], "has": "function setSignerAddress(address _newAddress) external onlyOwner {"}
    found: /contracts/CouncilStone.sol lines 77-83: function setSignerAddress(address _newAddress) external onlyOwner { require( _newAddress != address(0), "CouncilStone: T
- [ok] active: the free mint switch is on
    {"call": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "fn": "freeMintActivated()(bool)", "is": "true"}
    found: True
- [ok] supply: 305 stones are minted
    {"call": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "fn": "totalSupply()(uint256)", "is": "305"}
    found: 305
- [ok] cap: the cap is 340
    {"call": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "fn": "MAX_SUPPLY()(uint256)", "is": "340"}
    found: 340
- [ok] signer-slot: the stored signer is 0xdc90586e77086e3a236ad5145df7b4bd7f628067
    {"storage": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "slot": "0xc", "is": "0x000000000000000000000000dc90586e77086e3a236ad5145df7b4bd7f628067"}
    found: 0x000000000000000000000000dc90586e77086e3a236ad5145df7b4bd7f628067
- [ok] signer-code: the signer account has no code
    {"code": "0xdc90586e77086e3a236ad5145df7b4bd7f628067", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer has sent no transaction
    {"nonce": "0xdc90586e77086e3a236ad5145df7b4bd7f628067", "is": 0}
    found: 0
- [ok] owner: the owner is 0x15fabE24bdAeCeDf75Bd5c0a47bcD84D37d7c6CB
    {"call": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "fn": "owner()(address)", "is": "0x15fabE24bdAeCeDf75Bd5c0a47bcD84D37d7c6CB"}
    found: 0x15fabe24bdaecedf75bd5c0a47bcd84d37d7c6cb
- [ok] owner-code: the owner account has no code
    {"code": "0x15fabe24bdaecedf75bd5c0a47bcd84d37d7c6cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] other-reverts: a non-owner cannot call the setter
    {"call": "0x688c91412f079cd6c9aeaa637b75dadd86febeef", "fn": "setSignerAddress(address)", "args": ["0xDC90586e77086E3A236ad5145df7B4bd7F628067"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
