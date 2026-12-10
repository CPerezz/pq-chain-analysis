# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vetro BTC permit stops for holders whose accounts take real code

Contract: PeggedToken 0x00b7d5c938f5be54bbac796fe8615bc8ae11e960
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x00b7d5c938f5be54bbac796fe8615bc8ae11e960#code)

Why this severity: Only a holder that moves its account to real code loses permit; approve by direct call stays open.

What happens: Vetro BTC's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token exists yet and no minter is set; the owner can set one.

What the team can do: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.

Evidence:
- [permit](https://etherscan.io/address/0x00b7d5c938f5be54bbac796fe8615bc8ae11e960#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes a direct call.

# Sentences of What happens

- what-1: Vetro BTC's permit lets a holder approve a spender with an ECDSA signature.  (checks: permit)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.  (checks: permit, approve)
- what-3: No token exists yet and no minter is set; the owner can set one.  (checks: supply, gateway, mint, setgw, owner, ownernonce)

# Other parts and their checks

- evidence-1: checks permit, approve
- justification: checks permit, approve
- action: checks approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit: permit recovers the signer with ECDSA and compares it with the holder
    {"source": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "file": "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol", "lines": [59, 60], "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol lines 59-60: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
- [ok] approve: approve sets the caller's allowance by direct call, without a signature
    {"source": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "file": "@openzeppelin/contracts/token/ERC20/ERC20.sol", "lines": [120, 122], "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts/token/ERC20/ERC20.sol lines 120-122: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] supply: no token has been minted at the block
    {"call": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "fn": "totalSupply()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] gateway: no minter (gateway) is set at the block
    {"call": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "fn": "gateway()(address)", "args": [], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] mint: only the gateway can mint
    {"source": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "file": "src/PeggedToken.sol", "lines": [59, 61], "has": "if (msg.sender != gateway) revert CallerIsNotGateway(msg.sender);"}
    found: src/PeggedToken.sol lines 59-61: function mint(address account_, uint256 amount_) external { if (msg.sender != gateway) revert CallerIsNotGateway(msg.sen
- [ok] setgw: the owner can set the gateway
    {"source": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "file": "src/PeggedToken.sol", "lines": [77, 83], "has": "function updateGateway(address newGateway_) external onlyOwner {"}
    found: src/PeggedToken.sol lines 77-83: function updateGateway(address newGateway_) external onlyOwner { // Must set treasury before setting gateway if (treasur
- [ok] owner: the owner at the block
    {"call": "0x00b7d5c938f5be54bbac796fe8615bc8ae11e960", "fn": "owner()(address)", "args": [], "is": "0xe173b056ef552c7322040703ddfc1e0638a575d3"}
    found: 0xe173b056ef552c7322040703ddfc1e0638a575d3
- [ok] ownernonce: the owner is an account that has sent transactions
    {"nonce": "0xe173b056ef552c7322040703ddfc1e0638a575d3", "min": 255}
    found: 255
