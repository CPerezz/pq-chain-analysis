# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels notary keys must be replaced before taking real code

Contract: PaymentChannels 0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $100,463, users' and the operator's
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code)

Why this severity: Breaks only if a notary moves its own account to real code; the operator can replace either key first.

What happens: Every stake settlement and unstake needs the stake notary's ECDSA signature, and every claim the claim notary's. If a notary account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Before a notary account takes real code, set a new notary key and have it re-sign the commitments still held.

Evidence:
- [settleStakeCommitments and settleClaim](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) require the recovered signer to equal the stored notary.
- [setStakeNotaryAddress and setClaimNotaryAddress](https://etherscan.io/address/0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1#code) let the operator, an account without code, replace them.

# Sentences of What happens

- what-1: Every stake settlement and unstake needs the stake notary's ECDSA signature, and every claim the claim notary's.  (checks: stake-notary-req, unstake-notary-req, claim-notary-req)
- what-2: If a notary account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.  (checks: stake-notary-req, claim-notary-req, set-stake, set-claim, no-1271)

# Other parts and their checks

- evidence-1: checks stake-notary-req, claim-notary-req
- evidence-2: checks set-stake, set-claim, operator, operator-code
- justification: checks stake-notary-req, claim-notary-req, set-stake, set-claim, operator
- action: checks set-stake, set-claim, rotate-voids
- whose (mixed): checks weth, claimable
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] stake-notary-req: settlement requires the stake notary's signature
    {"source": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "file": "contracts/PaymentChannels.sol", "line": 640, "has": "require(recoveredStakeNotaryAddress == stakeNotaryAddress"}
    found: contracts/PaymentChannels.sol lines 640-640: require(recoveredStakeNotaryAddress == stakeNotaryAddress, "Invalid StakeCommitment: stakeNotaryAddress does not match t
- [ok] unstake-notary-req: unstake requires the stake notary's signature
    {"source": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "file": "contracts/PaymentChannels.sol", "line": 821, "has": "require(recoveredStakeNotaryAddress == stakeNotaryAddress"}
    found: contracts/PaymentChannels.sol lines 821-821: require(recoveredStakeNotaryAddress == stakeNotaryAddress, "Invalid StakeCommitment: stakeNotaryAddress does not match t
- [ok] claim-notary-req: a claim requires the claim notary's signature
    {"source": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "file": "contracts/PaymentChannels.sol", "line": 924, "has": "require(recoveredClaimNotaryAddress == claimNotaryAddress"}
    found: contracts/PaymentChannels.sol lines 924-924: require(recoveredClaimNotaryAddress == claimNotaryAddress, "Invalid claim: claimNotaryAddress is not the signer of claim
- [ok] set-stake: the operator replaces the stake notary
    {"source": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "file": "contracts/PaymentChannels.sol", "lines": [488, 496], "has": "stakeNotaryAddress = _newStakeNotaryAddress;"}
    found: contracts/PaymentChannels.sol lines 488-496: function setStakeNotaryAddress( address _newStakeNotaryAddress ) external onlyOperator { emit SetStakeNotaryAddress(stak
- [ok] set-claim: the operator replaces the claim notary
    {"source": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "file": "contracts/PaymentChannels.sol", "lines": [509, 517], "has": "claimNotaryAddress = _newClaimNotaryAddress;"}
    found: contracts/PaymentChannels.sol lines 509-517: function setClaimNotaryAddress( address _newClaimNotaryAddress ) external onlyOperator { emit SetClaimNotaryAddress(clai
- [ok] rotate-voids: commitments co-signed by the old notary must be re-signed after a change
    {"source": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "file": "contracts/PaymentChannels.sol", "lines": [481, 485], "has": "will not be able to be settled once this change is made"}
    found: contracts/PaymentChannels.sol lines 481-485: * @dev Any unsettled commitments co-signed by the old stakeNotaryAddress * will not be able to be settled once this chan
- [ok] operator: the operator role holder at the block
    {"call": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", 0], "is": "0x320150a40212de9c7810c030949d9ef1e8d12660"}
    found: 0x320150a40212de9c7810c030949d9ef1e8d12660
- [ok] operator-count: one account holds the operator role
    {"call": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"], "is": "1"}
    found: 1
- [ok] operator-code: the operator is an account without code
    {"code": "0x320150a40212de9c7810c030949d9ef1e8d12660", "is": "empty"}
    found: empty, 0 bytes
- [ok] stake-notary: the stake notary key
    {"call": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "fn": "stakeNotaryAddress()(address)", "is": "0x9f2b5b6ba83162662ce50b32615b010df3ee7bae"}
    found: 0x9f2b5b6ba83162662ce50b32615b010df3ee7bae
- [ok] stake-notary-code: the stake notary has no code
    {"code": "0x9f2b5b6ba83162662ce50b32615b010df3ee7bae", "is": "empty"}
    found: empty, 0 bytes
- [ok] claim-notary: the claim notary key
    {"call": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "fn": "claimNotaryAddress()(address)", "is": "0x65662face20893aced8acb8eaf09fb8c1a7438d1"}
    found: 0x65662face20893aced8acb8eaf09fb8c1a7438d1
- [ok] claim-notary-code: the claim notary has no code
    {"code": "0x65662face20893aced8acb8eaf09fb8c1a7438d1", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "has": "1626ba7e", "absent": true}
    found: absent in 14,615 bytes
- [ok] weth: the contract holds 55.67 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1"], "is": "55671928962132100985"}
    found: 55671928962132100985
- [ok] claimable: 28.39 WETH is owed to claimers; the rest is stakers' stake
    {"call": "0xaffa8300d0e0ae1fbe140e1a74de31a64c78f6c1", "fn": "totalClaimableAmount()(uint256)", "is": "28386251687655107379"}
    found: 28386251687655107379
