# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PersonalBotVault order signer must not move to real code: it is fixed

Contract: PersonalBotVault 0x8cd055e9642f92021b75fe3098f6556a89648f98
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,805, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cd055e9642f92021b75fe3098f6556a89648f98#code)

Why this severity: Works until the signer moves to real code; nothing can replace it, but the owner trades directly.

What happens: This vault approves marketplace orders through ERC-1271 when the hash is signed by its signer, set once at deployment. If that signer's account takes real code, the vault approves no signed order; an EIP-7702 delegation keeps working. The owner can still trade and withdraw directly.

What the team can do: Keep the signer account free of real code, or deploy a new vault with a new signer and withdraw from this one before it moves.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x8cd055e9642f92021b75fe3098f6556a89648f98#code) recovers the hash and accepts only the stored signer, which no function sets after the constructor.

# Sentences of What happens

- what-1: This vault approves marketplace orders through ERC-1271 when the hash is signed by its signer, set once at deployment.  (checks: recover, signer-slot, no-setter)
- what-2: If that signer's account takes real code, the vault approves no signed order; an EIP-7702 delegation keeps working. The owner can still trade and withdraw directly.  (checks: recover, signer-code, exchange, withdraw)

# Other parts and their checks

- evidence-1: checks recover, no-setter
- justification: checks recover, signer-slot, no-setter, exchange, withdraw
- action: checks no-setter, withdraw, factory
- whose (users): checks owner, withdraw
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: isValidSignature recovers the hash and approves it only when the stored signer signed it
    {"source": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "file": "contracts/PersonalBotVault.sol", "lines": [67, 73], "has": "if (signer_ == signer) {"}
    found: contracts/PersonalBotVault.sol lines 67-73: function isValidSignature(bytes32 hash_, bytes calldata signature_) external override view returns (bytes4) { address si
- [ok] no-setter: the signer is written in the constructor; no other line writes it
    {"source": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "file": "contracts/PersonalBotVault.sol", "line": 34, "has": "signer = signer_;"}
    found: contracts/PersonalBotVault.sol lines 34-34: signer = signer_;
- [ok] exchange: the owner can call the exchange directly without a signature
    {"source": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "file": "contracts/PersonalBotVault.sol", "lines": [51, 55], "has": "function exchangeOpenSea(address openSeaExchange, bytes calldata _calldata, uint256 value) external onlyOwner {"}
    found: contracts/PersonalBotVault.sol lines 51-55: function exchangeOpenSea(address openSeaExchange, bytes calldata _calldata, uint256 value) external onlyOwner { require(
- [ok] withdraw: the owner withdraws WETH and NFTs to itself without a signature
    {"source": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "file": "contracts/PersonalBotVault.sol", "lines": [57, 65], "has": "wrappedEther.transfer(owner, balance);"}
    found: contracts/PersonalBotVault.sol lines 57-65: function withdraw() external onlyOwner { uint256 balance = wrappedEther.balanceOf(address(this)); require(balance > 0, "
- [ok] factory: a vault is deployed with a signer chosen by its owner
    {"source": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "file": "contracts/PersonalBotVault.sol", "lines": [84, 96], "has": "PersonalBotVault vault = new PersonalBotVault("}
    found: contracts/PersonalBotVault.sol lines 84-96: function create( address signer_, address openSeaConduit_ ) public { require(vaults[msg.sender] == address(0)); Personal
- [ok] signer-slot: the stored signer at the block
    {"call": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "fn": "signer()(address)", "is": "0xfEAB427B94f59a84EE39e087Fe357d9f19be69F6"}
    found: 0xfeab427b94f59a84ee39e087fe357d9f19be69f6
- [ok] owner: the vault's owner, a different account from the signer
    {"call": "0x8cd055e9642f92021b75fe3098f6556a89648f98", "fn": "owner()(address)", "is": "0xFFFBEd6Df8F0A624dFa821a9e3BB9c51Bd05f8DA"}
    found: 0xfffbed6df8f0a624dfa821a9e3bb9c51bd05f8da
- [ok] signer-code: the signer's account has no code: an ECDSA key controls it
    {"code": "0xfeab427b94f59a84ee39e087fe357d9f19be69f6", "is": "empty"}
    found: empty, 0 bytes
