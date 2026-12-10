# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Salty.io Airdrop 2 sign-ups stop if the fixed signer's account takes real code

Contract: BootstrapBallot 0x1be728c969142beea30201a609df9f3fa4caeef0 · project salty-io
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1be728c969142beea30201a609df9f3fa4caeef0#code)

Why this severity: Nothing breaks unless the one signer key, fixed in the code, moves to real code; it can finish first.

What happens: This ballot adds wallets to Salty.io's Airdrop 2, which holds 3 million SALT, only with a signature from one key fixed in its code. Airdrop 2's claims are not open yet. If that key's account takes real code, no new wallet can be added; an EIP-7702 delegation keeps working.

What the team can do: Authorize every remaining Airdrop 2 wallet, or open its claims, before moving the airdrop signer's account to real code.

Evidence:
- [authorizeAirdrop2](https://etherscan.io/address/0x1be728c969142beea30201a609df9f3fa4caeef0#code) requires a signature that recovers to a constant signer before it authorizes the caller in Airdrop 2.
- [Airdrop 2](https://etherscan.io/address/0x6aa7751a2d83c37ae38aeade340296d612c5f1ed#code) accepts new wallets only from this ballot and only until claiming starts, which it has not.

# Sentences of What happens

- what-1: This ballot adds wallets to Salty.io's Airdrop 2, which holds 3 million SALT, only with a signature from one key fixed in its code.  (checks: authorize, signer, compare, held, ad2, ballot)
- what-2: Airdrop 2's claims are not open yet. If that key's account takes real code, no new wallet can be added; an EIP-7702 delegation keeps working.  (checks: notstarted, gate, signer, immutable)

# Other parts and their checks

- evidence-1: checks authorize, recover, signer, compare
- evidence-2: checks onlyballot, gate, ballot, notstarted
- justification: checks signer, compare, nocode
- action: checks authorize, finalize, gate
- whose (users): checks authorize, held
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "salty-io"}

# The author's checks, as run

- [ok] recover: the signature is recovered with ECDSA
    {"source": "0x1be728c969142beea30201a609df9f3fa4caeef0", "file": "src/SigningTools.sol", "line": 26, "has": "address recoveredAddress = ECDSA.recover(messageHash, v, r, s);"}
    found: src/SigningTools.sol lines 26-26: address recoveredAddress = ECDSA.recover(messageHash, v, r, s);
- [ok] signer: the trusted signer is a constant in the code
    {"source": "0x1be728c969142beea30201a609df9f3fa4caeef0", "file": "src/SigningTools.sol", "line": 9, "has": "address constant public EXPECTED_SIGNER = 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa;"}
    found: src/SigningTools.sol lines 9-9: address constant public EXPECTED_SIGNER = 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa;
- [ok] compare: the recovered address must equal the constant signer
    {"source": "0x1be728c969142beea30201a609df9f3fa4caeef0", "file": "src/SigningTools.sol", "line": 28, "has": "return (recoveredAddress == EXPECTED_SIGNER);"}
    found: src/SigningTools.sol lines 28-28: return (recoveredAddress == EXPECTED_SIGNER);
- [ok] authorize: authorizeAirdrop2 checks the signature and then authorizes the caller in Airdrop 2
    {"source": "0x1be728c969142beea30201a609df9f3fa4caeef0", "file": "src/launch/BootstrapBallot.sol", "lines": [112, 122], "has": "airdrop2.authorizeWallet(msg.sender, saltAmount);"}
    found: src/launch/BootstrapBallot.sol lines 112-122: function authorizeAirdrop2( uint256 saltAmount, bytes calldata signature ) external nonReentrant { require( saltAmount !
- [ok] finalize: finalizeAirdrop2 opens Airdrop 2 claims, with no caller restriction
    {"source": "0x1be728c969142beea30201a609df9f3fa4caeef0", "file": "src/launch/BootstrapBallot.sol", "lines": [126, 131], "has": "airdrop2.allowClaiming();"}
    found: src/launch/BootstrapBallot.sol lines 126-131: function finalizeAirdrop2() external nonReentrant { require( block.timestamp >= claimableTimestamp2, "Airdrop 2 cannot b
- [ok] ad2: this ballot's Airdrop 2 contract
    {"call": "0x1be728c969142beea30201a609df9f3fa4caeef0", "fn": "airdrop2()(address)", "args": [], "is": "0x6AA7751A2D83C37Ae38aEade340296d612C5f1ED"}
    found: 0x6aa7751a2d83c37ae38aeade340296d612c5f1ed
- [ok] ballot: the InitialDistribution names this address as the ballot Airdrop 2 accepts
    {"call": "0x0576f30aac1277c14bd662e03a1ff29816bbe7c5", "fn": "bootstrapBallot()(address)", "args": [], "is": "0x1Be728c969142bEEa30201A609Df9f3FA4cAEEf0"}
    found: 0x1be728c969142beea30201a609df9f3fa4caeef0
- [ok] immutable: the ballot address is immutable in InitialDistribution
    {"source": "0x0576f30aac1277c14bd662e03a1ff29816bbe7c5", "file": "src/launch/InitialDistribution.sol", "line": 24, "has": "IBootstrapBallot immutable public bootstrapBallot;"}
    found: src/launch/InitialDistribution.sol lines 24-24: IBootstrapBallot immutable public bootstrapBallot;
- [ok] onlyballot: Airdrop 2 accepts authorizeWallet only from the ballot
    {"source": "0x6aa7751a2d83c37ae38aeade340296d612c5f1ed", "file": "src/launch/Airdrop.sol", "line": 48, "has": "require( msg.sender == address(exchangeConfig.initialDistribution().bootstrapBallot())"}
    found: src/launch/Airdrop.sol lines 48-48: require( msg.sender == address(exchangeConfig.initialDistribution().bootstrapBallot()), "Only the BootstrapBallot can ca
- [ok] gate: no wallet can be authorized once claiming starts
    {"source": "0x6aa7751a2d83c37ae38aeade340296d612c5f1ed", "file": "src/launch/Airdrop.sol", "line": 49, "has": "require( claimingStartTimestamp == 0, \"Cannot authorize after claiming is allowed\" );"}
    found: src/launch/Airdrop.sol lines 49-49: require( claimingStartTimestamp == 0, "Cannot authorize after claiming is allowed" );
- [ok] notstarted: Airdrop 2 claiming has not started at the block
    {"call": "0x6aa7751a2d83c37ae38aeade340296d612c5f1ed", "fn": "claimingStartTimestamp()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] held: Airdrop 2 holds 3,000,000 SALT
    {"call": "0xe09f1b2b5e4cda876785ef02f2db95f5eee69d38", "fn": "balanceOf(address)(uint256)", "args": ["0x6AA7751A2D83C37Ae38aEade340296d612C5f1ED"], "is": "3000000000000000000000000"}
    found: 3000000000000000000000000
- [ok] nocode: the signer account has no code at the block
    {"code": "0x1234519dca2ef23207e1ca7fd70b96f281893baa", "is": "empty"}
    found: empty, 0 bytes
