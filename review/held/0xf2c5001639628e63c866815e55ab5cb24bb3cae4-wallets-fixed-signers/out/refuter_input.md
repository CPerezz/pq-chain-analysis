# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks its funds if either owner moves to real code

Contract: OwnbitMultiSigProxy 0xf2c5001639628e63c866815e55ab5cb24bb3cae4 · project ownbit
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $252,280, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf2c5001639628e63c866815e55ab5cb24bb3cae4#code)

Why this severity: Nothing breaks unless an owner moves to real code, and the owners can move the funds to a new wallet first.

What happens: This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners; owners and threshold are set once, at deployment, and anyone may relay a signed spend. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so one such owner locks it.

What the team can do: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.

Evidence:
- [_validSignature](https://etherscan.io/address/0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a#code) recovers each signature with ecrecover and accepts only distinct owners, at least two of them.
- [The wallet](https://etherscan.io/address/0xf2c5001639628e63c866815e55ab5cb24bb3cae4#readProxyContract) holds 91,389.00 USDT, 161,005.88 USDC and 0.009 ETH; its two owners have no code.

# Sentences of What happens

- what-1: This Ownbit wallet moves funds only with ECDSA signatures from both of its two owners; owners and threshold are set once, at deployment, and anyone may relay a signed spend.  (checks: ecdsa, isowner, required, owners, required-call, init-once, const-impl, no-add, no-remove, no-replace, no-change)
- what-2: An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so one such owner locks it.  (checks: ecdsa, isowner)

# Other parts and their checks

- evidence-1: checks ecdsa, isowner, required, required-call
- evidence-2: checks usdt, usdc, eth, owners, code1, code2
- justification: checks ecdsa, spendcall
- action: checks owners, required-call, spendcall
- whose (users): checks owners, usdt, usdc
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source
- facts the author states beside the tool's: {"project": "ownbit"}

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ecrecover
    {"source": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "file": "OwnbitMultiSig_Standard.sol", "line": 131, "has": "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"}
    found: OwnbitMultiSig_Standard.sol lines 131-131: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
- [ok] isowner: every recovered address must be an owner, or the signatures are refused
    {"source": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "file": "OwnbitMultiSig_Standard.sol", "lines": [142, 145], "has": "if (!isOwner[addrs[i]]) {"}
    found: OwnbitMultiSig_Standard.sol lines 142-145: for (uint i = 0; i < addrs.length; i++) { if (!isOwner[addrs[i]]) { return false; }
- [ok] required: at least `required` signatures are needed
    {"source": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "file": "OwnbitMultiSig_Standard.sol", "line": 126, "has": "require(vs.length >= required);"}
    found: OwnbitMultiSig_Standard.sol lines 126-126: require(vs.length >= required);
- [ok] init-once: initialize sets owners and threshold and refuses once owners exist
    {"source": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "file": "OwnbitMultiSig_Standard.sol", "lines": [51, 62], "has": "require(owners.length == 0, \"Already initialized\");"}
    found: OwnbitMultiSig_Standard.sol lines 51-62: function initialize(address[] memory _owners, uint _required) public validRequirement(_owners.length, _required) { requi
- [ok] spendcall: a spend signed by enough owners can send any value or token call to any other address
    {"source": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "file": "OwnbitMultiSig_Standard.sol", "lines": [107, 118], "has": "(bool sent, bytes memory ret) = destination.call{value: value}(data);"}
    found: OwnbitMultiSig_Standard.sol lines 107-118: function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes ca
- [ok] const-impl: the proxy's implementation is a constant
    {"source": "0xf2c5001639628e63c866815e55ab5cb24bb3cae4", "file": "OwnbitMultiSigV10(Proxy).sol", "line": 5, "has": "address public constant implementation = 0x8ff6eBD112577E471530D175Ce151F1DcBDC4B8a;"}
    found: OwnbitMultiSigV10(Proxy).sol lines 5-5: address public constant implementation = 0x8ff6eBD112577E471530D175Ce151F1DcBDC4B8a; //ETH,BSC,BASE,ARB v10
- [ok] impl-call: the proxy runs the Ownbit v10 implementation
    {"call": "0xf2c5001639628e63c866815e55ab5cb24bb3cae4", "fn": "implementation()(address)", "is": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a"}
    found: 0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a
- [ok] owners: the wallet has two owners
    {"call": "0xf2c5001639628e63c866815e55ab5cb24bb3cae4", "fn": "getOwners()(address[])", "is": ["0x93fc850df54c07faebfdb325f265379a68efdea5", "0x6dee98b1830066668eb7727c9b0bbb47e17fb8c6"]}
    found: ('0x93fc850df54c07faebfdb325f265379a68efdea5', '0x6dee98b1830066668eb7727c9b0bbb47e17fb8c6')
- [ok] required-call: two owner signatures are required
    {"call": "0xf2c5001639628e63c866815e55ab5cb24bb3cae4", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] spendnonce: the wallet has made six spends
    {"call": "0xf2c5001639628e63c866815e55ab5cb24bb3cae4", "fn": "getSpendNonce()(uint256)", "is": 6}
    found: 6
- [ok] code1: the first owner has no code
    {"code": "0x93fc850df54c07faebfdb325f265379a68efdea5", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: the second owner has no code
    {"code": "0x6dee98b1830066668eb7727c9b0bbb47e17fb8c6", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-add: there is no addOwner function
    {"selector": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "fn": "addOwner(address)", "absent": true}
    found: 0x7065cb48 absent
- [ok] no-remove: there is no removeOwner function
    {"selector": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "fn": "removeOwner(address)", "absent": true}
    found: 0x173825d9 absent
- [ok] no-replace: there is no replaceOwner function
    {"selector": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "fn": "replaceOwner(address,address)", "absent": true}
    found: 0xe20056e6 absent
- [ok] no-change: there is no changeRequirement function
    {"selector": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "fn": "changeRequirement(uint256)", "absent": true}
    found: 0xba51a6df absent
- [ok] recover1271: the wallet's own ERC-1271 answer also requires ecrecover of owners
    {"source": "0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a", "file": "OwnbitMultiSig_Standard.sol", "lines": [245, 247], "has": "if (a == address(0) || !isOwner[a]) return false;"}
    found: OwnbitMultiSig_Standard.sol lines 245-247: for (uint i = 0; i < sigCount; i++) { address a = _recoverPacked(signingHash, signatures, i * 65); if (a == address(0) |
- [ok] usdt: the wallet holds 91,389.00 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xf2c5001639628e63c866815e55ab5cb24bb3cae4"], "is": 91389000508}
    found: 91389000508
- [ok] usdc: the wallet holds 161,005.88 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xf2c5001639628e63c866815e55ab5cb24bb3cae4"], "is": 161005876602}
    found: 161005876602
- [ok] eth: the wallet holds 0.009 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf2c5001639628e63c866815e55ab5cb24bb3cae4"], "is": 9000000000000000}
    found: 9000000000000000
