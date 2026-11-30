# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels ETH stakers must unstake before their accounts take real code

Contract: PaymentChannels 0xd60eea947aae39e507430b30ce11f142304d9cb1
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $6,594, users' funds
Activity: 5,589 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code)

Why this severity: Breaks only if a staker moves its own account to real code; both ways out need that staker's own ECDSA signature.

What happens: It holds 3.65 ETH of stakers and claimers. A staker gets its stake back only by sending the call itself with its own ECDSA signature on a commitment. A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.

What the team can do: Tell stakers to unstake their ETH before moving their accounts to real code.

Evidence:
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) require the staker as caller and its recovered ECDSA signature.

# Sentences of What happens

- what-1: It holds 3.65 ETH of stakers and claimers. A staker gets its stake back only by sending the call itself with its own ECDSA signature on a commitment.  (checks: eth, staked, claimable, unstake-caller, unstake-sig, timelock-caller, timelock-sig)
- what-2: A staker whose account takes real code no longer passes that check, so its stake stays here; an EIP-7702 delegation keeps working.  (checks: unstake-sig, timelock-sig, no-1271, eth-unrecoverable)

# Other parts and their checks

- evidence-1: checks unstake-caller, unstake-sig, timelock-caller, timelock-sig
- justification: checks unstake-caller, unstake-sig, timelock-caller, timelock-sig
- action: checks unstake-caller, unstake-sig
- whose (users): checks staked, claimable
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] staked: ETH sent in is credited to the staker
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 709, "has": "stakedAmount[msg.sender] += msg.value;"}
    found: src/PaymentChannels.sol lines 709-709: stakedAmount[msg.sender] += msg.value;
- [ok] unstake-caller: only the staker can call unstake
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 956, "has": "require(msg.sender == _commitment.stakerAddress, \"Invalid caller: only stakerAddress can call unstake.\");"}
    found: src/PaymentChannels.sol lines 956-956: require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call unstake.");
- [ok] unstake-sig: unstake requires the staker's recovered ECDSA signature
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [963, 967], "has": "require(recoveredStakerAddress == _commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 963-967: address recoveredStakerAddress = ECDSA.recover( getStakeCommitmentHash(_commitment), _commitment.stakerSignature ); requ
- [ok] timelock-caller: only the staker can start the timelocked exit
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 844, "has": "require(msg.sender == _commitment.stakerAddress, \"Invalid caller: only stakerAddress can call startTimelockedUnstake for the first time.\");"}
    found: src/PaymentChannels.sol lines 844-844: require(msg.sender == _commitment.stakerAddress, "Invalid caller: only stakerAddress can call startTimelockedUnstake for
- [ok] timelock-sig: the timelocked exit requires the staker's recovered ECDSA signature
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [853, 857], "has": "require(recoveredStakerAddress == _commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 853-857: address recoveredStakerAddress = ECDSA.recover( getStakeCommitmentHash(_commitment), _commitment.stakerSignature ); requ
- [ok] eth-unrecoverable: the operator's token rescue excludes ETH
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/OperatorRecoverable.sol", "line": 56, "has": "/* ERC20 only - ETH is not recoverable */"}
    found: src/OperatorRecoverable.sol lines 56-56: /* ERC20 only - ETH is not recoverable */
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "has": "1626ba7e", "absent": true}
    found: absent in 16,335 bytes
- [ok] eth: the contract holds 3.65 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd60eea947aae39e507430b30ce11f142304d9cb1"], "is": "3654015715019611819"}
    found: 3654015715019611819
- [ok] claimable: 3.39 ETH is owed to claimers; the rest is stake
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "totalClaimableAmount()(uint256)", "args": [], "is": "3392185098471323937"}
    found: 3392185098471323937
