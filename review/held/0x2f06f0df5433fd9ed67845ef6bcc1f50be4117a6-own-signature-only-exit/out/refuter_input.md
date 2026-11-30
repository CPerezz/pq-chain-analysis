# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CoordinationPaymentChannels: withdraw before moving to real code

Contract: CoordinationPaymentChannels 0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $15,511, users' and the operator's (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code)

Why this severity: Breaks only if a keeper moves its own account to real code; the keeper can withdraw first.

What happens: Keepers stake WETH here and leave only by a withdrawal that the keeper starts with its own ECDSA signature on a commitment. A keeper whose account takes real code can no longer start one, and the operator cannot move WETH out. An EIP-7702 delegation keeps working.

What the team can do: Withdraw each keeper's stake, or start its timelocked withdrawal, before that keeper's account takes real code.

Evidence:
- [initiateTimelockedWithdrawal](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) is started by the keeper and recovers its signature with ECDSA.
- [recoverTokens](https://etherscan.io/address/0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6#code) refuses WETH, which the constructor blacklists.
- A [keeper](https://etherscan.io/address/0x766648e039e663eea55463782a5f0543dce7fe17) without code has 10.7 WETH staked here, 5.55 WETH of it settled as spent, and no withdrawal started.

# Sentences of What happens

- what-1: Keepers stake WETH here and leave only by a withdrawal that the keeper starts with its own ECDSA signature on a commitment.  (checks: stake, start, keeper-sig, instant-caller, instant-sig)
- what-2: A keeper whose account takes real code can no longer start one, and the operator cannot move WETH out. An EIP-7702 delegation keeps working.  (checks: keeper-sig, instant-sig, blacklist, recover-tokens)

# Other parts and their checks

- evidence-1: checks start, keeper-sig
- evidence-2: checks blacklist, recover-tokens
- evidence-3: checks staked, spent, keeper-eoa, no-timelock
- justification: checks start, keeper-sig, instant-sig
- action: checks start, execute
- whose (mixed): checks staked, spent
- pattern PQ-16, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] stake: stake credits WETH to the caller's channel
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "lines": [204, 211], "has": "stakedAmount[msg.sender] += _amount;"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 204-211: function stake( uint256 _amount ) public { require(getCurrentWithdrawalTimelock(msg.sender) == 0, "cannot stake while in
- [ok] start: only the keeper starts a timelocked withdrawal
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "lines": [309, 311], "has": "only stakeAddress can start the withdrawal process"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 309-311: if (getCurrentWithdrawalTimelock(_commitment.stakeAddress) == 0) { require(msg.sender == _commitment.stakeAddress, "only
- [ok] keeper-sig: the timelocked withdrawal recovers the keeper's ECDSA signature
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "lines": [321, 324], "has": "require(recoveredStakeAddress == _commitment.stakeAddress, \"recovered address is not the stake address\");"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 321-324: address recoveredStakeAddress = ECDSA.recover( ECDSA.toEthSignedMessageHash(stakeCommitmentHash(_commitment)), _commitme
- [ok] execute: after the timelock the stake is paid with no signature
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "lines": [356, 369], "has": "WETH.safeTransfer(_stakeAddress, withdrawalAmount);"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 356-369: function executeTimelockedWithdrawal( address _stakeAddress ) public { uint256 _channelNonce = channelNonce[_stakeAddres
- [ok] instant-caller: only the keeper calls the instant withdrawal
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "line": 386, "has": "require(msg.sender == _commitment.stakeAddress, \"only stakeAddress can perform instant withdrawal\");"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 386-386: require(msg.sender == _commitment.stakeAddress, "only stakeAddress can perform instant withdrawal");
- [ok] instant-sig: the instant withdrawal also recovers the keeper's ECDSA signature
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "lines": [395, 398], "has": "require(recoveredStakeAddress == _commitment.stakeAddress, \"recovered address is not the stake address\");"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 395-398: address recoveredStakeAddress = ECDSA.recover( ECDSA.toEthSignedMessageHash(stakeCommitmentHash(_commitment)), _commitme
- [ok] blacklist: the constructor makes WETH unrecoverable
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CoordinationPaymentChannels.sol", "line": 170, "has": "blacklistRecoverableToken(address(WETH));"}
    found: contracts/protocol/CoordinationPaymentChannels.sol lines 170-170: blacklistRecoverableToken(address(WETH));
- [ok] recover-tokens: recoverTokens refuses a blacklisted token
    {"source": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "file": "contracts/protocol/CanReclaimTokens.sol", "lines": [18, 22], "has": "CanReclaimTokens: token is not recoverable"}
    found: contracts/protocol/CanReclaimTokens.sol lines 18-22: function recoverTokens(address _token) external onlyOperator { require( !recoverableTokensBlacklist[_token], "CanReclaim
- [ok] staked: this keeper has 10.7 WETH staked
    {"call": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "fn": "stakedAmount(address)(uint256)", "args": ["0x766648e039e663eea55463782a5f0543dce7fe17"], "is": "10700000000000000000"}
    found: 10700000000000000000
- [ok] spent: 5.545 WETH of it is settled as spent, owed to the coordinator's side
    {"call": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "fn": "stakeSpent(address)(uint256)", "args": ["0x766648e039e663eea55463782a5f0543dce7fe17"], "is": "5545387280275626479"}
    found: 5545387280275626479
- [ok] no-timelock: this keeper has started no withdrawal
    {"call": "0x2f06f0df5433fd9ed67845ef6bcc1f50be4117a6", "fn": "getCurrentWithdrawalTimelock(address)(uint256)", "args": ["0x766648e039e663eea55463782a5f0543dce7fe17"], "is": "0"}
    found: 0
- [ok] keeper-eoa: the keeper's account has no code today
    {"code": "0x766648e039e663eea55463782a5f0543dce7fe17", "is": "empty"}
    found: empty, 0 bytes
