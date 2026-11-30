# The card, as a reader sees it

[CRITICAL] Breaks when another party migrates · candidate  (as of 2026-11-18)
Payment channel spends stop settling once a staker's account takes real code

Contract: unnamed 0xa10f931578b4e1107958c85619de683153741ed2
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xa10f931578b4e1107958c85619de683153741ed2#code)

Why this severity: A staker who moves to real code voids its co-signed spends; the contract has no upgrade path.

What happens: Dormant at the block: no stake is open, its 0.0001 ETH equals what is settled for claimers, and the reserve is empty; anyone can stake again. Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids spends already served; an EIP-7702 delegation keeps working.

What the team can do: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through ERC-1271.

Evidence:
- [The runtime code](https://etherscan.io/address/0xa10f931578b4e1107958c85619de683153741ed2#code) carries the verified twin's revert for a staker signature that does not match, and no ERC-1271 call.

# Sentences of What happens

- what-1: Dormant at the block: no stake is open, its 0.0001 ETH equals what is settled for claimers, and the reserve is empty; anyone can stake again.  (checks: balance, claimable, reserve, stake-open, notary-code)
- what-2: Settling rechecks the staker's ECDSA signature, so a staker whose account takes real code voids spends already served; an EIP-7702 delegation keeps working.  (checks: staker-req, staker-req-twin, no-1271)

# Other parts and their checks

- evidence-1: checks staker-req, staker-req-twin, no-1271
- justification: checks staker-req, staker-req-twin, no-1271
- action: checks staker-req, no-1271
- whose (users): checks stake-open, claimable
- pattern PQ-15, severity CRITICAL, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] staker-req: the code reverts when the recovered staker does not match the commitment's staker
    {"bytecode": "0xa10f931578b4e1107958c85619de683153741ed2", "has": "496e76616c6964205374616b65436f6d6d69746d656e743a207374616b657241"}
    found: present in 16,444 bytes
- [ok] staker-req-twin: in the verified twin that revert follows the staker-signature check in settlement
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 782, "has": "require(recoveredStakerAddress == commitment.stakerAddress"}
    found: src/PaymentChannels.sol lines 782-782: require(recoveredStakerAddress == commitment.stakerAddress, "Invalid StakeCommitment: stakerAddress does not match the s
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xa10f931578b4e1107958c85619de683153741ed2", "has": "1626ba7e", "absent": true}
    found: absent in 16,444 bytes
- [ok] stake-open: anyone can call stake() to open a channel
    {"selector": "0xa10f931578b4e1107958c85619de683153741ed2", "fn": "stake()"}
    found: 0x3a4b66f1 present
- [ok] balance: the contract holds 99,999,999,999,990 wei
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa10f931578b4e1107958c85619de683153741ed2"], "is": "99999999999990"}
    found: 99999999999990
- [ok] claimable: the whole balance is settled for claimers
    {"call": "0xa10f931578b4e1107958c85619de683153741ed2", "fn": "totalClaimableAmount()(uint256)", "is": "99999999999990"}
    found: 99999999999990
- [ok] reserve: no reserve deposits are held
    {"call": "0xa10f931578b4e1107958c85619de683153741ed2", "fn": "totalReserveChannelBalance()(uint256)", "is": "0"}
    found: 0
- [ok] notary: the stake notary key
    {"call": "0xa10f931578b4e1107958c85619de683153741ed2", "fn": "stakeNotaryAddress()(address)", "is": "0x694d3f75ebc5250d146ee2b5a02213bae225f357"}
    found: 0x694d3f75ebc5250d146ee2b5a02213bae225f357
- [ok] notary-code: the stake notary is a live account without code
    {"code": "0x694d3f75ebc5250d146ee2b5a02213bae225f357", "is": "empty"}
    found: empty, 0 bytes
