# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-3 wallet holding 9,845 USDT locks once all fixed owners take code

Contract: OwnbitMultiSig 0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $10,053, users' funds (this address)
Activity: 5 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057#code)

Why this severity: Nothing breaks unless owners migrate; owners are fixed at deployment, so funds must move first.

What happens: This wallet spends when 2 of its 3 fixed owners sign with ECDSA. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners stop spends until they are inactive 3,000,000 blocks (about 416 days); all three lock the funds.

What the team can do: Before a second owner takes real code, move this wallet's funds to one whose owners can be changed.

Evidence:
- [spend](https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A relayed spend](https://etherscan.io/tx/0x5357b2a13a5aca0a8b8e9155702d2eff18a995149eb2e94933827f4ff7b18c52) succeeded; none of the three owners has sent a transaction or holds code.
- [The wallet](https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057) holds 9,844.99 USDT.

# Sentences of What happens

- what-1: This wallet spends when 2 of its 3 fixed owners sign with ECDSA.  (checks: ctor, rec, match, need, required, owners, tx1)
- what-2: An owner whose account takes real code no longer counts; an EIP-7702 delegation still does.  (checks: rec, match)
- what-3: Two such owners stop spends until they are inactive 3,000,000 blocks (about 416 days); all three lock the funds.  (checks: inactive, fewer, need, required)

# Other parts and their checks

- evidence-1: checks spend, rec, match
- evidence-2: checks tx1, n1, n2, n3, c1, c2, c3
- evidence-3: checks bal
- justification: checks ctor, match
- action: checks ctor, required, owners
- whose (users): checks owners, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ctor: the constructor stores the owners and the required count
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "lines": [59, 69], "has": "owners = _owners;"}
    found: OwnbitMultiSig.sol lines 59-69: constructor(address[] memory _owners, uint _required) validRequirement(_owners.length, _required) { for (uint i = 0; i <
- [ok] spend: spend moves funds only after the signature check
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "lines": [118, 120], "has": "require(_validSignature(destination, value, vs, rs, ss, data), \"invalid signatures\");"}
    found: OwnbitMultiSig.sol lines 118-120: function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes ca
- [ok] rec: each signature is recovered with ECDSA
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "line": 167, "has": "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"}
    found: OwnbitMultiSig.sol lines 167-167: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
- [ok] match: a recovered address that is not a stored owner fails the check
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "line": 185, "has": "if (ownerBlockMap[addrs[i]] == 0) {"}
    found: OwnbitMultiSig.sol lines 185-185: if (ownerBlockMap[addrs[i]] == 0) {
- [ok] need: a spend needs as many signatures as the active threshold
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "line": 162, "has": "require(vs.length >= getRequiredWithoutInactive());"}
    found: OwnbitMultiSig.sol lines 162-162: require(vs.length >= getRequiredWithoutInactive());
- [ok] inactive: only owners active within MAX_INACTIVE_BLOCKNUMBER count
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "line": 140, "has": "if (ownerBlockMap[owners[i]] + MAX_INACTIVE_BLOCKNUMBER >= block.number) {"}
    found: OwnbitMultiSig.sol lines 140-140: if (ownerBlockMap[owners[i]] + MAX_INACTIVE_BLOCKNUMBER >= block.number) {
- [ok] fewer: with fewer active owners than required, only the active ones (at least one) must sign
    {"source": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "file": "OwnbitMultiSig.sol", "lines": [149, 153], "has": "return activeOwner;"}
    found: OwnbitMultiSig.sol lines 149-153: if (activeOwner >= 1) { return activeOwner; } //at least needs one signature. return 1;
- [ok] maxinact: an owner counts as inactive after 3,000,000 blocks
    {"call": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "fn": "MAX_INACTIVE_BLOCKNUMBER()(uint256)", "is": "3000000"}
    found: 3000000
- [ok] required: two signatures are required
    {"call": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "fn": "getRequired()(uint256)", "is": "2"}
    found: 2
- [ok] owners: the wallet has three owners
    {"call": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "fn": "getOwners()(address[])", "is": ["0xe243013a6d50a68c97150172447ed481d801d237", "0xf95cdd428fb62fe619743991f6bc6064de25f7a4", "0x8d90dc3a151f14109b94e7bb23d8818a69882be6"]}
    found: ('0xe243013a6d50a68c97150172447ed481d801d237', '0xf95cdd428fb62fe619743991f6bc6064de25f7a4', '0x8d90dc3a151f14109b94e7bb23d8818a69882be6')
- [ok] c1: owner 1 holds no code
    {"code": "0xe243013a6d50a68c97150172447ed481d801d237", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 holds no code
    {"code": "0xf95cdd428fb62fe619743991f6bc6064de25f7a4", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: owner 3 holds no code
    {"code": "0x8d90dc3a151f14109b94e7bb23d8818a69882be6", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 1 has never sent a transaction
    {"nonce": "0xe243013a6d50a68c97150172447ed481d801d237", "is": 0}
    found: 0
- [ok] n2: owner 2 has never sent a transaction
    {"nonce": "0xf95cdd428fb62fe619743991f6bc6064de25f7a4", "is": 0}
    found: 0
- [ok] n3: owner 3 has never sent a transaction
    {"nonce": "0x8d90dc3a151f14109b94e7bb23d8818a69882be6", "is": 0}
    found: 0
- [ok] bal: the wallet holds 9,844.99 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057"], "is": "9844987094"}
    found: 9844987094
- [ok] tx1: a real spend on this wallet succeeded
    {"tx": "0x5357b2a13a5aca0a8b8e9155702d2eff18a995149eb2e94933827f4ff7b18c52", "to": "0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057", "ok": true}
    found: block 25,897,535, to 0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057, succeeded
