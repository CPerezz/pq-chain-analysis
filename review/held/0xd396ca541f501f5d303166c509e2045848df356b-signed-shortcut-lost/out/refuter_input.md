# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LandToken holders whose accounts take real code lose signed vote delegation

Contract: LandToken 0xd396ca541f501f5d303166c509e2045848df356b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 256 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code)

Why this severity: A holder loses only the signed way to delegate, and only by moving to real code; the direct call still works.

What happens: The land token is a 4,444-piece NFT collection held by third parties, one vote per token. A holder delegates votes by ECDSA signature or by a direct delegate call. Under EIP-8151 a holder whose account takes real code loses the signature; an EIP-7702 delegation still works, as does a direct call.

What the team can do: Tell holders to delegate before moving their account to real code, or to call delegate directly afterwards.

Evidence:
- [delegateBySig](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code) delegates the caller's own votes with no signature.
- The [Wilder Land: The Island](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#readContract) collection has 4,444 voting units, minted against Merkle proofs; neither the contract nor its owner holds one.

# Sentences of What happens

- what-1: The land token is a 4,444-piece NFT collection held by third parties, one vote per token.  (checks: supply, holds-none, owner-holds-none, units, claim)
- what-2: A holder delegates votes by ECDSA signature or by a direct delegate call.  (checks: bysig-fn, bysig-recover, bysig-delegates, bysig-live, delegate-fn, delegate-direct, delegate-live)
- what-3: Under EIP-8151 a holder whose account takes real code loses the signature; an EIP-7702 delegation still works, as does a direct call.  (checks: bysig-empty, ecdsa-empty, no-1271, no-1271-legacy, delegate-direct)

# Other parts and their checks

- evidence-1: checks bysig-recover, bysig-delegates, no-1271, no-1271-legacy
- evidence-2: checks delegate-direct, delegate-fn, delegate-live
- evidence-3: checks token-name, supply, claim, units, holds-none, owner-holds-none
- justification: checks bysig-recover, bysig-delegates, delegate-direct
- action: checks bysig-empty, delegate-direct
- whose (users): checks supply, holds-none, owner-holds-none, eth
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] token-name: the token's own name is Wilder Land: The Island
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "name()(string)", "is": "Wilder Land: The Island"}
    found: Wilder Land: The Island
- [ok] claim: the public claim mints a token to the recipient named in a Merkle proof
    {"source": "0xd396ca541f501f5d303166c509e2045848df356b", "file": "contracts/land/LandToken.sol", "lines": [92, 102], "has": "MerkleProof.verify(proof, root, leaf)"}
    found: contracts/land/LandToken.sol lines 92-102: function claim(bytes32[] memory proof, address recipient, uint256 tokenId) public override { bytes32 leaf = keccak256(by
- [ok] units: an account's voting units are its token balance: one token, one vote
    {"source": "0xd396ca541f501f5d303166c509e2045848df356b", "file": "@openzeppelin/contracts/token/ERC721/extensions/ERC721Votes.sol", "lines": [40, 42], "has": "return balanceOf(account);"}
    found: @openzeppelin/contracts/token/ERC721/extensions/ERC721Votes.sol lines 40-42: function _getVotingUnits(address account) internal view virtual override returns (uint256) { return balanceOf(account); 
- [ok] supply: 4,444 voting units, one per token, were in circulation at the block
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "getPastTotalSupply(uint256)(uint256)", "args": [26438998], "is": 4444}
    found: 4444
- [ok] holds-none: the contract holds none of its own tokens
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "balanceOf(address)(uint256)", "args": ["0xd396ca541f501f5d303166c509e2045848df356b"], "is": 0}
    found: 0
- [ok] owner-holds-none: the owner holds none of the tokens
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "balanceOf(address)(uint256)", "args": ["0x1a1d3644fc9906b1ee3d35842789a83d33e99943"], "is": 0}
    found: 0
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd396ca541f501f5d303166c509e2045848df356b"], "is": 0}
    found: 0
- [ok] bysig-fn: the runtime code has delegateBySig
    {"selector": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xc3cda520 present
- [ok] bysig-recover: delegateBySig recovers the signer from the ECDSA signature
    {"source": "0xd396ca541f501f5d303166c509e2045848df356b", "file": "@openzeppelin/contracts/governance/utils/Votes.sol", "line": 137, "has": "address signer = ECDSA.recover("}
    found: @openzeppelin/contracts/governance/utils/Votes.sol lines 137-137: address signer = ECDSA.recover(
- [ok] bysig-delegates: the recovered signer's own votes are delegated
    {"source": "0xd396ca541f501f5d303166c509e2045848df356b", "file": "@openzeppelin/contracts/governance/utils/Votes.sol", "line": 144, "has": "_delegate(signer, delegatee);"}
    found: @openzeppelin/contracts/governance/utils/Votes.sol lines 144-144: _delegate(signer, delegatee);
- [ok] bysig-live: a valid signature from a key with no code is accepted at the block
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x000000000000000000000000000000000000dEaD", 0, 2000000000, 27, "0xcac5f8db7b8cd9123f0f33d6f0f2d4ad71e77d3b3c4208527f54effc4d72767e", "0x420e1516720c14437be35fa7b5f572f4932162ee551a78f08fe335e6cbfe7ff9"], "from": "0x63a840F4bbeCeE0bCE03aBC98c3F3278A0469bB4", "reverts": false, "is": []}
    found: 
- [ok] bysig-empty: an empty recovery is refused: the call reverts with ECDSA: invalid signature
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x000000000000000000000000000000000000dEaD", 0, 2000000000, 27, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"], "reverts_with": "ECDSA: invalid signature"}
    found: reverted (eth_call: {'message': 'execution reverted: ECDSA: invalid signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] ecdsa-empty: an empty answer from the precompile is treated as an invalid signature
    {"source": "0xd396ca541f501f5d303166c509e2045848df356b", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [139, 142], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-142: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] no-1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0xd396ca541f501f5d303166c509e2045848df356b", "has": "1626ba7e", "absent": true}
    found: absent in 18,392 bytes
- [ok] no-1271-legacy: the code has no legacy isValidSignature selector
    {"bytecode": "0xd396ca541f501f5d303166c509e2045848df356b", "has": "20c13b0b", "absent": true}
    found: absent in 18,392 bytes
- [ok] delegate-fn: the runtime code has a direct delegate
    {"selector": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "delegate(address)"}
    found: 0x5c19a95c present
- [ok] delegate-direct: delegate delegates the caller's own votes with no signature
    {"source": "0xd396ca541f501f5d303166c509e2045848df356b", "file": "@openzeppelin/contracts/governance/utils/Votes.sol", "lines": [120, 122], "has": "address account = _msgSender();"}
    found: @openzeppelin/contracts/governance/utils/Votes.sol lines 120-122: function delegate(address delegatee) public virtual override { address account = _msgSender(); _delegate(account, delega
- [ok] delegate-live: a direct delegate call from an account succeeds at the block
    {"call": "0xd396ca541f501f5d303166c509e2045848df356b", "fn": "delegate(address)()", "args": ["0x000000000000000000000000000000000000dEaD"], "from": "0x63a840F4bbeCeE0bCE03aBC98c3F3278A0469bB4", "reverts": false, "is": []}
    found: 
