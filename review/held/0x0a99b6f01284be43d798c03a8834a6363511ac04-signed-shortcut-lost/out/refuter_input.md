# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Holders whose accounts take real code lose permit on this idle share token

Contract: PendleInfinifiSIUSD 0x0a99b6f01284be43d798c03a8834a6363511ac04
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code)

Why this severity: Only a holder that moves its account to real code loses permit, and it can still call approve itself.

What happens: This share token has no supply, name or owner, but it is not paused and anyone can still deposit and receive its shares. Its permit accepts only an ECDSA signature, so a holder whose account takes real code cannot use it; an EIP-7702 delegation keeps working.

What the team can do: Approve spenders with approve from the holder's own address once the holder's account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [deposit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) has no owner or initializer gate and mints shares to any receiver; the token is not paused.

# Sentences of What happens

- what-1: This share token has no supply, name or owner, but it is not paused and anyone can still deposit and receive its shares.  (checks: supply-zero, name-empty, owner-zero, not-paused, deposit-open, deposit-no-gate)
- what-2: Its permit accepts only an ECDSA signature, so a holder whose account takes real code cannot use it; an EIP-7702 delegation keeps working.  (checks: permit-ecdsa)

# Other parts and their checks

- evidence-1: checks permit-ecdsa
- evidence-2: checks deposit-no-gate, deposit-open, not-paused
- justification: checks permit-ecdsa, approve
- action: checks approve
- whose (users): checks deposit-no-gate, deposit-open
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-ecdsa: permit recovers the signer with ECDSA and requires it to be the owner
    {"source": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "file": "contracts/core/erc20/PendleERC20PermitUpg.sol", "lines": [51, 52], "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-52: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve: a holder can set an allowance by calling approve from its own address
    {"source": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "file": "contracts/core/erc20/PendleERC20Upg.sol", "lines": [144, 146], "has": "_approve(owner, spender, amount);"}
    found: contracts/core/erc20/PendleERC20Upg.sol lines 144-146: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] deposit-no-gate: deposit has no owner or initializer gate and mints shares to the receiver
    {"source": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "file": "contracts/core/StandardizedYield/SYBaseUpg.sol", "lines": [46, 60], "has": "_mint(receiver, amountSharesOut);"}
    found: contracts/core/StandardizedYield/SYBaseUpg.sol lines 46-60: function deposit( address receiver, address tokenIn, uint256 amountTokenToDeposit, uint256 minSharesOut ) external payab
- [ok] deposit-open: a deposit of 1 siUSD passes every gate here and stops only at the caller's siUSD allowance
    {"call": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "fn": "deposit(address,address,uint256,uint256)(uint256)", "args": ["0x0000000000000000000000000000000000000001", "0xDBDC1Ef57537E34680B898E1FEBD3D68c7389bCB", "1", "0"], "reverts_with": "0xfb8f41b20000000000000000000000000a99b6f01284be43d798c03a8834a6363511ac0400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xfb8f41b20000000000000000000000000a99b6f01284be43d798c03a8834a6363511ac040000000000000000000000)
- [ok] not-paused: transfers and mints are not paused
    {"call": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] supply-zero: no shares exist at this address
    {"call": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] name-empty: the token was never named here
    {"call": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "fn": "name()(string)", "is": ""}
    found: 
- [ok] owner-zero: the token has no owner, so nobody can pause it
    {"call": "0x0a99b6f01284be43d798c03a8834a6363511ac04", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
