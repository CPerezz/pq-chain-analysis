# The card, as a reader sees it

[MEDIUM] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Payment channel spends stop settling once a staker's account takes real code

Contract: PaymentChannels 0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $902, whose funds not established
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code)

Why this severity: Only the operator, also both notaries, handles spends, and none of the one stake was ever spent; the code cannot change.

What happens: It holds 0.5 WETH, none claimable, and pays stakers' spends co-signed off chain by the staker and a notary. Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids served spends; EIP-7702 delegation still works. Every exit needs its signature too.

What the team can do: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through ERC-1271.

Evidence:
- [settleStakeCommitments](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) recovers the staker's signature and requires it to match the staker.
- [unstake and startTimelockedUnstake](https://etherscan.io/address/0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83#code) also require the staker's ECDSA signature; WETH is excluded from the operator's rescue.

# Sentences of What happens

- what-1: It holds 0.5 WETH, none claimable, and pays stakers' spends co-signed off chain by the staker and a notary.  (checks: staked, weth-balance, claimable-zero)
- what-2: Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids served spends; EIP-7702 delegation still works.  (checks: settle-staker, no-1271)
- what-3: Every exit needs its signature too.  (checks: unstake-staker, timelock-staker, weth-unrecoverable)

# Other parts and their checks

- evidence-1: checks settle-staker
- evidence-2: checks unstake-staker, timelock-staker, weth-unrecoverable
- justification: checks settle-staker, weth-unrecoverable, no-1271, staker-amount, staker-spent, staker-nonce, op-count, op-member, stake-notary, claim-notary
- action: checks settle-anyone, no-1271
- pattern PQ-15, severity MEDIUM, impact funds-loss, evidence level source

# The author's checks, as run

- [ok] op-count: the operator role has one member
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"], "is": 1}
    found: 1
- [ok] op-member: that operator is 0xf7f99125
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", 0], "is": "0xf7f9912512a5447295c872f35e157f4dd3f60af7"}
    found: 0xf7f9912512a5447295c872f35e157f4dd3f60af7
- [ok] stake-notary: the stake notary is the operator
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "stakeNotaryAddress()(address)", "is": "0xf7f9912512a5447295c872f35e157f4dd3f60af7"}
    found: 0xf7f9912512a5447295c872f35e157f4dd3f60af7
- [ok] claim-notary: the claim notary is the operator
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "claimNotaryAddress()(address)", "is": "0xf7f9912512a5447295c872f35e157f4dd3f60af7"}
    found: 0xf7f9912512a5447295c872f35e157f4dd3f60af7
- [ok] staker-amount: the whole 0.5 WETH is the stake of 0x1d3644c9, the staker of the contract's only Staked event (block 21,161,859, reader's log scan)
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "stakedAmount(address)(uint256)", "args": ["0x1d3644c901c6789296aeb93b8f64ac149edf839b"], "is": "500000000000000000"}
    found: 500000000000000000
- [ok] staker-spent: none of that stake was ever settled as spent
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "stakeSpentAmount(address)(uint256)", "args": ["0x1d3644c901c6789296aeb93b8f64ac149edf839b"], "is": 0}
    found: 0
- [ok] staker-nonce: no commitment of that staker was ever settled
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "stakeCommitmentNonce(address)(uint256)", "args": ["0x1d3644c901c6789296aeb93b8f64ac149edf839b"], "is": 0}
    found: 0
- [ok] settle-staker: settling a commitment requires the recovered staker signature to match the staker
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 634, "has": "require(recoveredStakerAddress == commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 634-634: require(recoveredStakerAddress == commitment.stakerAddress, "Invalid StakeCommitment: stakerAddress does not match the s
- [ok] settle-anyone: anyone holding co-signed commitments can settle them
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 592, "has": "Any address may call this function"}
    found: src/PaymentChannels.sol lines 592-592: * @dev Any address may call this function since the StakeCommitments
- [ok] unstake-staker: instant unstake requires the staker's own signature
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "lines": [798, 815], "has": "require(recoveredStakerAddress == _commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 798-815: function unstake( StakeCommitment memory _commitment ) external { /* Validate */ require(msg.sender == _commitment.stake
- [ok] timelock-staker: the timelocked unstake and the notary's challenge require the staker's signature
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "lines": [689, 708], "has": "require(recoveredStakerAddress == _commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 689-708: function startTimelockedUnstake( StakeCommitment memory _commitment ) external { /* Validate */ if (getTimelockedUnstake
- [ok] weth-unrecoverable: the operator's token rescue excludes WETH from deployment
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "line": 452, "has": "setTokenUnrecoverable(address(WETH));"}
    found: src/PaymentChannels.sol lines 452-452: setTokenUnrecoverable(address(WETH));
- [ok] staked: WETH sent in is credited to the staker
    {"source": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "file": "src/PaymentChannels.sol", "lines": [534, 541], "has": "stakedAmount[msg.sender] += _amount;"}
    found: src/PaymentChannels.sol lines 534-541: function stake( uint256 _amount ) external { require(getTimelockedUnstakeTimestamp(msg.sender) == 0, "Invalid channel st
- [ok] weth-balance: the contract holds 0.5 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83"], "is": "500000000000000000"}
    found: 500000000000000000
- [ok] claimable-zero: nothing settled is waiting to be claimed
    {"call": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "fn": "totalClaimableAmount()(uint256)", "is": "0"}
    found: 0
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xa0fb83ad673bb6f0c8ce0a0024451888dddb0e83", "has": "1626ba7e", "absent": true}
    found: absent in 14,615 bytes
