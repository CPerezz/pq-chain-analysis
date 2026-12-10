# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY Sierra permit stops working for holders whose accounts take real code

Contract: PendleLytPoolSY 0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 3,817 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xd3fef749e256289998b2afd03ab512b1dcdac1ff#code)

Why this severity: Only a holder that moves its account to real code loses permit; it can still call approve itself.

What happens: SY Sierra, a Pendle yield token wrapper, lets a holder grant an allowance with an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

What the team can do: Tell holders to use approve directly, not permit, once their account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0xd3fef749e256289998b2afd03ab512b1dcdac1ff#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance with no signature.

# Sentences of What happens

- what-1: SY Sierra, a Pendle yield token wrapper, lets a holder grant an allowance with an ECDSA-signed permit.  (checks: impl, permit-recover, permit-approve, supply)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.  (checks: permit-recover, approve)

# Other parts and their checks

- evidence-1: checks permit-recover, approve
- justification: checks permit-recover, approve
- action: checks approve
- whose (users): checks permit-approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl: the proxy runs the PendleLytPoolSY implementation
    {"storage": "0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000d3fef749e256289998b2afd03ab512b1dcdac1ff"}
    found: 0x000000000000000000000000d3fef749e256289998b2afd03ab512b1dcdac1ff
- [ok] supply: the token is initialized and held
    {"call": "0x9845bbb51d326fe4d5e7cbd47ce157a33d7936ef", "fn": "totalSupply()(uint256)", "is": "56536340576"}
    found: 56536340576
- [ok] permit-recover: permit recovers the signer with ECDSA and requires it to be the owner
    {"source": "0xd3fef749e256289998b2afd03ab512b1dcdac1ff", "file": "lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol", "lines": [51, 52], "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-52: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
- [ok] permit-approve: a valid permit sets an allowance over the holder's own tokens
    {"source": "0xd3fef749e256289998b2afd03ab512b1dcdac1ff", "file": "lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 54, "has": "_approve(owner, spender, value);"}
    found: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol lines 54-54: _approve(owner, spender, value);
- [ok] approve: approve sets the caller's allowance with no signature
    {"source": "0xd3fef749e256289998b2afd03ab512b1dcdac1ff", "file": "lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol", "lines": [144, 147], "has": "_approve(owner, spender, amount);"}
    found: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol lines 144-147: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
