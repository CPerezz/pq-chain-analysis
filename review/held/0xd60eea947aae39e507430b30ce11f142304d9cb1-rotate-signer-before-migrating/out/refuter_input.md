# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PaymentChannels notary key must be replaced before taking real code

Contract: PaymentChannels 0xd60eea947aae39e507430b30ce11f142304d9cb1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $6,594, users' and the operator's
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code)

Why this severity: Breaks only if the notary moves its own account to real code; the operator can replace the key first.

What happens: Stake settlements, unstakes, claims and reserve settlements each need one notary's ECDSA signature; one key fills all three notary roles. If that account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Before the notary account takes real code, set a new notary key and have it re-sign the commitments still held.

Evidence:
- [settleStakeCommitments, claim and settleReserveCommitments](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) require the recovered signer to equal the stored notary.
- [setStakeNotaryAddress, setClaimNotaryAddress, setReserveNotaryAddress](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) let the operator replace them.

# Sentences of What happens

- what-1: Stake settlements, unstakes, claims and reserve settlements each need one notary's ECDSA signature; one key fills all three notary roles.  (checks: stake-notary-req, unstake-notary-req, claim-notary-req, reserve-notary-req, stake-notary, claim-notary, reserve-notary)
- what-2: If that account takes real code, these stop until the operator sets a new key; an EIP-7702 delegation keeps working.  (checks: stake-notary-req, claim-notary-req, set-stake, set-claim, set-reserve, no-1271)

# Other parts and their checks

- evidence-1: checks stake-notary-req, claim-notary-req, reserve-notary-req
- evidence-2: checks set-stake, set-claim, set-reserve, operator, operator-code
- justification: checks stake-notary-req, claim-notary-req, set-stake, set-claim, operator
- action: checks set-stake, set-claim, set-reserve, rotate-voids
- whose (mixed): checks eth, claimable
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] stake-notary-req: settlement requires the stake notary's signature
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 788, "has": "require(recoveredStakeNotaryAddress == stakeNotaryAddress"}
    found: src/PaymentChannels.sol lines 788-788: require(recoveredStakeNotaryAddress == stakeNotaryAddress, "Invalid StakeCommitment: stakeNotaryAddress does not match t
- [ok] unstake-notary-req: unstake requires the stake notary's signature
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 973, "has": "require(recoveredStakeNotaryAddress == stakeNotaryAddress"}
    found: src/PaymentChannels.sol lines 973-973: require(recoveredStakeNotaryAddress == stakeNotaryAddress, "Invalid StakeCommitment: stakeNotaryAddress does not match t
- [ok] claim-notary-req: a claim requires the claim notary's signature
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "line": 1033, "has": "require(recoveredClaimNotaryAddress == claimNotaryAddress"}
    found: src/PaymentChannels.sol lines 1033-1033: require(recoveredClaimNotaryAddress == claimNotaryAddress, "Invalid claim: claimNotaryAddress is not the signer of claim
- [ok] reserve-notary-req: reserve settlement requires the reserve notary's signature
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [1116, 1117], "has": "recoveredReserveNotaryAddress == reserveNotaryAddress"}
    found: src/PaymentChannels.sol lines 1116-1117: require( recoveredReserveNotaryAddress == reserveNotaryAddress,
- [ok] set-stake: the operator replaces the stake notary
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [642, 650], "has": "stakeNotaryAddress = _newStakeNotaryAddress;"}
    found: src/PaymentChannels.sol lines 642-650: function setStakeNotaryAddress( address _newStakeNotaryAddress ) external onlyOperator { emit SetStakeNotaryAddress(stak
- [ok] set-claim: the operator replaces the claim notary
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [663, 671], "has": "claimNotaryAddress = _newClaimNotaryAddress;"}
    found: src/PaymentChannels.sol lines 663-671: function setClaimNotaryAddress( address _newClaimNotaryAddress ) external onlyOperator { emit SetClaimNotaryAddress(clai
- [ok] set-reserve: the operator replaces the reserve notary
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [678, 686], "has": "reserveNotaryAddress = _newReserveNotaryAddress;"}
    found: src/PaymentChannels.sol lines 678-686: function setReserveNotaryAddress( address _newReserveNotaryAddress ) external onlyOperator { emit SetReserveNotaryAddres
- [ok] rotate-voids: commitments co-signed by the old notary must be re-signed after a change
    {"source": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "file": "src/PaymentChannels.sol", "lines": [634, 640], "has": "will not be able to be settled once this change is made"}
    found: src/PaymentChannels.sol lines 634-640: * @dev Only the contract operator can call this function. * @dev Any unsettled commitments co-signed by the old stakeNot
- [ok] operator: the operator role holder at the block
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", 0], "is": "0xa63717a9d0662355cffa2be6ae1badd8fdfb2093"}
    found: 0xa63717a9d0662355cffa2be6ae1badd8fdfb2093
- [ok] operator-count: one account holds the operator role
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"], "is": "1"}
    found: 1
- [ok] operator-code: the operator is an account without code
    {"code": "0xa63717a9d0662355cffa2be6ae1badd8fdfb2093", "is": "empty"}
    found: empty, 0 bytes
- [ok] stake-notary: the stake notary key
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "stakeNotaryAddress()(address)", "is": "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84"}
    found: 0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84
- [ok] claim-notary: the claim notary key is the same
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "claimNotaryAddress()(address)", "is": "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84"}
    found: 0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84
- [ok] reserve-notary: the reserve notary key is the same
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "reserveNotaryAddress()(address)", "is": "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84"}
    found: 0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84
- [ok] notary-code: the notary has no code
    {"code": "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "has": "1626ba7e", "absent": true}
    found: absent in 16,335 bytes
- [ok] eth: the contract's ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd60eea947aae39e507430b30ce11f142304d9cb1"], "is": "3654015715019611819"}
    found: 3654015715019611819
- [ok] claimable: ETH owed to claimers; the rest is stakers' stake and reserve
    {"call": "0xd60eea947aae39e507430b30ce11f142304d9cb1", "fn": "totalClaimableAmount()(uint256)", "is": "3392185098471323937"}
    found: 3392185098471323937
