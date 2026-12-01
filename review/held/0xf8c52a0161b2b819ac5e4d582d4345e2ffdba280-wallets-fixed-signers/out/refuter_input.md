# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks once either fixed owner takes real code

Contract: OwnbitMultiSig 0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $504, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280#code)

Why this severity: Nothing breaks unless an owner moves its account to real code; the owners are fixed, so the funds must move out first.

What happens: This wallet spends only when both of its 2 fixed owners sign with ECDSA; anyone may submit the signatures. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. One such owner locks the 0.28 ETH it holds for good.

What the team can do: Move the ETH out with a signed spend before either owner moves its account to real code.

Evidence:
- [spend](https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A relayed spend](https://etherscan.io/tx/0xa99873d02c2e08d78a74f7d107af3fe721957fca2ff089035d09f6109d7ec7b2) succeeded; neither owner has sent a transaction or holds code.
- [The wallet](https://etherscan.io/address/0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280) holds 0.2792 ETH.

# Sentences of What happens

- what-1: This wallet spends only when both of its 2 fixed owners sign with ECDSA; anyone may submit the signatures.  (checks: ctor, rec, match, need, max, required, owners, tx1)
- what-2: An owner whose account takes real code no longer counts; an EIP-7702 delegation still does.  (checks: rec, match)
- what-3: One such owner locks the 0.28 ETH it holds for good.  (checks: need, max, required, owners, bal)

# Other parts and their checks

- evidence-1: checks spend, rec, match
- evidence-2: checks tx1, n1, n2, c1, c2
- evidence-3: checks bal
- justification: checks ctor, rec, match, required
- action: checks spend, required, owners
- whose (users): checks owners, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ctor: the constructor stores the owners and the required count
    {"source": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "file": "OwnbitMultiSig.sol", "lines": [77, 87], "has": "owners = _owners;"}
    found: OwnbitMultiSig.sol lines 77-87: constructor(address[] _owners, uint _required) public validRequirement(_owners.length, _required) { for (uint i=0; i<_ow
- [ok] spend: spend moves ETH only after the signature check
    {"source": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "file": "OwnbitMultiSig.sol", "lines": [125, 132], "has": "require(_validSignature(0x0000000000000000000000000000000000000000, destination, value, vs, rs, ss));"}
    found: OwnbitMultiSig.sol lines 125-132: function spend(address destination, uint256 value, uint8[] vs, bytes32[] rs, bytes32[] ss) public { // This require is h
- [ok] need: a spend needs at least required signatures
    {"source": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "file": "OwnbitMultiSig.sol", "line": 218, "has": "require(vs.length >= required);"}
    found: OwnbitMultiSig.sol lines 218-218: require(vs.length >= required);
- [ok] max: a spend carries no more signatures than there are owners
    {"source": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "file": "OwnbitMultiSig.sol", "line": 217, "has": "require(vs.length <= owners.length);"}
    found: OwnbitMultiSig.sol lines 217-217: require(vs.length <= owners.length);
- [ok] rec: each signature is recovered with ECDSA
    {"source": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "file": "OwnbitMultiSig.sol", "line": 223, "has": "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"}
    found: OwnbitMultiSig.sol lines 223-223: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
- [ok] match: every recovered address must be a distinct stored owner
    {"source": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "file": "OwnbitMultiSig.sol", "lines": [235, 242], "has": "if (!isOwner[addrs[i]]) {"}
    found: OwnbitMultiSig.sol lines 235-242: if (!isOwner[addrs[i]]) { return false; } //address should be distinct for (uint j = 0; j < i; j++) { if (addrs[i] == ad
- [ok] required: two signatures are required
    {"call": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "fn": "getRequired()(uint256)", "is": "2"}
    found: 2
- [ok] owners: the wallet has two owners
    {"call": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "fn": "getOwners()(address[])", "is": ["0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88", "0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6"]}
    found: ('0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88', '0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6')
- [ok] c1: owner 1 holds no code
    {"code": "0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 holds no code
    {"code": "0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: owner 1 has never sent a transaction
    {"nonce": "0xe667d8bb594bc18ba9f8930f8885ab2a05c7dc88", "is": 0}
    found: 0
- [ok] n2: owner 2 has never sent a transaction
    {"nonce": "0x546732c184fba1615c0ae9c4bf7f20a3dd07d7e6", "is": 0}
    found: 0
- [ok] bal: the wallet holds 0.2792 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280"], "is": "279213225200572505"}
    found: 279213225200572505
- [ok] tx1: a real signed call on this wallet succeeded
    {"tx": "0xa99873d02c2e08d78a74f7d107af3fe721957fca2ff089035d09f6109d7ec7b2", "to": "0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280", "ok": true}
    found: block 11,216,030, to 0xf8c52a0161b2b819ac5e4d582d4345e2ffdba280, succeeded
