# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels stakers must unstake before their accounts take real code

Contract: PaymentChannels 0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $902, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code)

Why this severity: Breaks only if a staker moves its own account to real code; both ways out need that staker's own ECDSA signature.

What happens: It holds stakers' WETH (0.5 WETH at the block). A staker gets it back only by sending the call itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

What the team can do: Tell stakers to unstake their WETH before moving their accounts to real code.

Evidence:
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) require the staker as caller and its recovered ECDSA signature.

# Sentences of What happens

- what-1: It holds stakers' WETH (0.5 WETH at the block). A staker gets it back only by sending the call itself with its own ECDSA signature on a commitment.  (checks: weth, staked, unstake-caller, unstake-sig, timelock-caller, timelock-sig)
- what-2: A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.  (checks: unstake-sig, timelock-sig, no-1271, weth-unrecoverable)

# Other parts and their checks

- evidence-1: checks unstake-caller, unstake-sig, timelock-caller, timelock-sig
- justification: checks unstake-caller, unstake-sig, timelock-caller, timelock-sig
- action: checks unstake-caller, unstake-sig
- whose (users): checks staked, claimable
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] staked: WETH sent in is credited to the staker
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 540, "has": "stakedAmount[msg.sender] += _amount;"}
    found: src/PaymentChannels.sol lines 540-540: stakedAmount[msg.sender] += _amount;
- [ok] unstake-caller: only the staker can call unstake
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 804, "has": "require(msg.sender == _commitment.stakerAddress, \"Invalid caller: only stakerAddress can call unstake.\");"}
    found: src/PaymentChannels.sol lines 804-804: require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call unstake.");
- [ok] unstake-sig: unstake requires the staker's recovered ECDSA signature
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "lines": [811, 815], "has": "require(recoveredStakerAddress == _commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 811-815: address recoveredStakerAddress = ECDSA.recover( getStakeCommitmentHash(_commitment), _commitment.stakerSignature ); requ
- [ok] timelock-caller: only the staker can start the timelocked exit
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 696, "has": "only stakerAddress can call startTimelockedUnstake for the first time"}
    found: src/PaymentChannels.sol lines 696-696: require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call startTimelockedUnstake for
- [ok] timelock-sig: the timelocked exit requires the staker's recovered ECDSA signature
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "lines": [704, 708], "has": "require(recoveredStakerAddress == _commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 704-708: address recoveredStakerAddress = ECDSA.recover( getStakeCommitmentHash(_commitment), _commitment.stakerSignature ); requ
- [ok] weth-unrecoverable: the operator's token rescue excludes WETH
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 452, "has": "setTokenUnrecoverable(address(WETH));"}
    found: src/PaymentChannels.sol lines 452-452: setTokenUnrecoverable(address(WETH));
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "has": "1626ba7e", "absent": true}
    found: absent in 14,615 bytes
- [ok] weth: the contract holds 0.5 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83"], "is": "500000000000000000"}
    found: 500000000000000000
- [ok] claimable: none of the WETH is owed to claimers
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "totalClaimableAmount()(uint256)", "args": [], "is": "0"}
    found: 0
