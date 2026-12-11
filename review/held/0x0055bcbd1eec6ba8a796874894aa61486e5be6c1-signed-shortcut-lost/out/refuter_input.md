# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pool share permits stop working for holders whose accounts take real code

Contract: FlashLoanV1Pool 0x0055bcbd1eec6ba8a796874894aa61486e5be6c1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0055bcbd1eec6ba8a796874894aa61486e5be6c1#code)

Why this severity: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.

What happens: This flash loan pool for NBOT issues shares that holders can approve by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Today its only shares are the 1,000 units locked at the zero address.

What the team can do: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x0055bcbd1eec6ba8a796874894aa61486e5be6c1#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

# Sentences of What happens

- what-1: This flash loan pool for NBOT issues shares that holders can approve by an ECDSA-signed permit or by calling approve.  (checks: pool-token, pool-token-symbol, permit-recover, approve)
- what-2: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.  (checks: permit-recover, approve)
- what-3: Today its only shares are the 1,000 units locked at the zero address.  (checks: supply, zero-balance)

# Other parts and their checks

- evidence-1: checks permit-recover, approve
- justification: checks permit-recover, approve
- action: checks approve, permit-recover
- whose (users): checks mint-to
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-recover: permit recovers the signer with ecrecover and requires it to be the owner named in the call
    {"source": "0x0055bcbd1eec6ba8a796874894aa61486e5be6c1", "file": "/Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1ERC20.sol", "lines": [90, 91], "has": "require(recoveredAddress != address(0) && recoveredAddress == owner, 'FlashLoanV1: INVALID_SIGNATURE');"}
    found: /Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1ERC20.sol lines 90-91: address recoveredAddress = ecrecover(digest, v, r, s); require(recoveredAddress != address(0) && recoveredAddress == own
- [ok] approve: approve sets the caller's allowance with no signature
    {"source": "0x0055bcbd1eec6ba8a796874894aa61486e5be6c1", "file": "/Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1ERC20.sol", "lines": [63, 66], "has": "_approve(msg.sender, spender, value);"}
    found: /Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1ERC20.sol lines 63-66: function approve(address spender, uint value) external returns (bool) { _approve(msg.sender, spender, value); return tru
- [ok] mint-to: shares are minted to the depositor, so what the pool holds backs its depositors' shares
    {"source": "0x0055bcbd1eec6ba8a796874894aa61486e5be6c1", "file": "/Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1Pool.sol", "line": 97, "has": "_mint(to, liquidity);"}
    found: /Users/xiahonglin/Dev/flashloan-v1-core/contracts/FlashLoanV1Pool.sol lines 97-97: _mint(to, liquidity);
- [ok] pool-token: the pool lends the token at 0x09cc...38b8
    {"call": "0x0055bcbd1eec6ba8a796874894aa61486e5be6c1", "fn": "token()(address)", "is": "0x09Ccd2DA5dCDd0510268d4979e792381337138b8"}
    found: 0x09ccd2da5dcdd0510268d4979e792381337138b8
- [ok] pool-token-symbol: that token's symbol is NBOT
    {"call": "0x09ccd2da5dcdd0510268d4979e792381337138b8", "fn": "symbol()(string)", "is": "NBOT"}
    found: NBOT
- [ok] supply: 1,000 share units exist
    {"call": "0x0055bcbd1eec6ba8a796874894aa61486e5be6c1", "fn": "totalSupply()(uint256)", "is": "1000"}
    found: 1000
- [ok] zero-balance: all of them sit at the zero address, where the first mint locks them
    {"call": "0x0055bcbd1eec6ba8a796874894aa61486e5be6c1", "fn": "balanceOf(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": "1000"}
    found: 1000
