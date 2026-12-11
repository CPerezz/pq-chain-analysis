# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LuckyElephantDAO members lose their vote once their accounts take real code

Contract: LuckyElephantDAO 0x28cb27e0039a2f85821e4ba3498679528c9ddbfa
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $7, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x28cb27e0039a2f85821e4ba3498679528c9ddbfa#code)

Why this severity: A vote counts only with the voter's own ECDSA signature; a member that moves to real code loses it.

What happens: LuckyElephantDAO lets Lucky Elephant Club NFT holders vote, and a vote counts only with an ECDSA signature that recovers to the voter. A member whose account takes real code cannot vote; an EIP-7702 delegation keeps working. No proposal is open; the last closed in October 2024.

What the team can do: Warn members that an account moved to real code cannot vote here; an EIP-7702 delegation still votes.

Evidence:
- [submitSignedVote](https://etherscan.io/address/0x28cb27e0039a2f85821e4ba3498679528c9ddbfa#code) hashes the vote with the caller's address and requires the recovered signer to be the caller.

# Sentences of What happens

- what-1: LuckyElephantDAO lets Lucky Elephant Club NFT holders vote, and a vote counts only with an ECDSA signature that recovers to the voter.  (checks: collection0, collection1, nft-name, member, sigcheck, only-votes, no-proxy)
- what-2: A member whose account takes real code cannot vote; an EIP-7702 delegation keeps working.  (checks: sigcheck, ecrecover)
- what-3: No proposal is open; the last closed in October 2024.  (checks: numprop, last-prop, duration, not-paused, fee, owner, owner-live)

# Other parts and their checks

- evidence-1: checks msghash, sigcheck
- justification: checks sigcheck, only-votes
- action: checks sigcheck, ecrecover
- whose (operator): checks withdraw, fee-paid
- pattern PQ-16, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] msghash: the signed vote message includes the caller's address
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "line": 739, "has": "bytes32 messageHash = keccak256(abi.encodePacked(proposalIndex, voteType, numVotes, msg.sender));"}
    found: LuckyElephantDAO.sol lines 739-739: bytes32 messageHash = keccak256(abi.encodePacked(proposalIndex, voteType, numVotes, msg.sender));
- [ok] sigcheck: the recovered signer must be the caller
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "lines": [742, 745], "has": "require(recoveredSigner == msg.sender, \"Invalid signature\");"}
    found: LuckyElephantDAO.sol lines 742-745: address recoveredSigner = recoverSigner(messageHash, signature); // Ensure the recovered signer is the msg.sender (the v
- [ok] ecrecover: recoverSigner uses ecrecover with no ERC-1271 alternative
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "line": 771, "has": "return ecrecover(ethSignedMessageHash, v, r, s);"}
    found: LuckyElephantDAO.sol lines 771-771: return ecrecover(ethSignedMessageHash, v, r, s);
- [ok] only-votes: votes are added only after the signature check in submitSignedVote
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "lines": [747, 752], "has": "proposal.yayVotes += numVotes; } else { proposal.nayVotes += numVotes;"}
    found: LuckyElephantDAO.sol lines 747-752: // Process the vote if (voteType == Vote.YAY) { proposal.yayVotes += numVotes; } else { proposal.nayVotes += numVotes; }
- [ok] member: only holders of a listed NFT collection may call the member functions
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "line": 643, "has": "require(isNFTHolder(msg.sender), \"NOT_A_DAO_MEMBER\");"}
    found: LuckyElephantDAO.sol lines 643-643: require(isNFTHolder(msg.sender), "NOT_A_DAO_MEMBER");
- [ok] collection0: the first listed collection is 0x42de23cc
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "nftCollections(uint256)(address)", "args": [0], "is": "0x42de23cc51a8425c248c9801395dd47bd1996152"}
    found: 0x42de23cc51a8425c248c9801395dd47bd1996152
- [ok] collection1: only one collection is listed
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "nftCollections(uint256)(address)", "args": [1], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] nft-name: the listed collection is the Lucky Elephant Club NFT
    {"call": "0x42de23cc51a8425c248c9801395dd47bd1996152", "fn": "name()(string)", "is": "Lucky Elephant Club"}
    found: Lucky Elephant Club
- [ok] numprop: nine proposals were created
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "numProposals()(uint256)", "is": 9}
    found: 9
- [ok] last-prop: the last proposal's deadline was 1728006047 (2024-10-04) and it received no votes
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "proposals(uint256)(string,uint256,uint256,uint256,bool,bool,uint8,address,bytes32)", "args": [8], "is": ["My proposal is for us to build the metaverse on ethereum with project called XYZ.\n\nHere is there contract address:\n0x42de23cc51A8425C248C9801395DD47BD1996152 ", 1728006047, 0, 0, false, false, 0, "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "0x0000000000000000000000000000000000000000000000000000000000000000"]}
    found: My proposal is for us to build the metaverse on ethereum with project called XYZ.

Here is there contract address:
0x42de23cc51A8425C248C9801395DD47BD1996152 , 1728006047, 0, 0, False, False, 0, 0x28c
- [ok] duration: a proposal is open for five minutes
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "line": 676, "has": "proposal.deadline = block.timestamp + 5 minutes;"}
    found: LuckyElephantDAO.sol lines 676-676: proposal.deadline = block.timestamp + 5 minutes;
- [ok] not-paused: the contract is not paused, so members can open proposals
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] fee: opening a proposal costs nothing at the block
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "proposalFee()(uint256)", "is": 0}
    found: 0
- [ok] withdraw: the ETH held goes only to the community wallet, by the owner
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "lines": [818, 819], "has": "payable(communityWallet).transfer(address(this).balance);"}
    found: LuckyElephantDAO.sol lines 818-819: function withdrawFunds() external onlyOwner { payable(communityWallet).transfer(address(this).balance);
- [ok] fee-paid: the ETH held comes from proposal fees
    {"source": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "file": "LuckyElephantDAO.sol", "line": 672, "has": "require(msg.value >= proposalFee, \"INSUFFICIENT_PROPOSAL_FEE\");"}
    found: LuckyElephantDAO.sol lines 672-672: require(msg.value >= proposalFee, "INSUFFICIENT_PROPOSAL_FEE");
- [ok] owner: the owner at the block
    {"call": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "fn": "owner()(address)", "is": "0x32e3516dd27f67ba73d06aa4c07f8dab552f7599"}
    found: 0x32e3516dd27f67ba73d06aa4c07f8dab552f7599
- [ok] owner-live: the owner has sent transactions
    {"nonce": "0x32e3516dd27f67ba73d06aa4c07f8dab552f7599", "min": 283}
    found: 283
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x28cb27e0039a2f85821e4ba3498679528c9ddbfa", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
