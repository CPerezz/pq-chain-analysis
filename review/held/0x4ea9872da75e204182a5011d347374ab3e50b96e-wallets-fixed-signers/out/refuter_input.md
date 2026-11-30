# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-2 wallet locks its funds if both owners move to real code

Contract: OwnbitMultiSigProxy 0x4ea9872da75e204182a5011d347374ab3e50b96e · project ownbit
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $65,183, users' funds (this address)
Activity: 10 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x4ea9872da75e204182a5011d347374ab3e50b96e#code)

Why this severity: Nothing breaks unless owners move their accounts to real code, and the owners can move the funds to a new wallet first.

What happens: This Ownbit wallet moves funds only with ECDSA signatures from both owners, set once at deployment. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts): the other spends alone only after 416 days of its inactivity; both lock the funds.

What the team can do: Move this wallet's funds to a new wallet before either of its two owners moves its account to real code.

Evidence:
- [_validSignature](https://etherscan.io/address/0x89e816865646d5a88a8f38518a3964a6c31ae5f4#code) recovers each signature with ecrecover and needs distinct owners, two while both are active.
- [A real spend](https://etherscan.io/tx/0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423) on a copy of this wallet reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x4ea9872da75e204182a5011d347374ab3e50b96e) holds 54,196.58 USDT and 10,834.51 USDC; neither owner has code.

# Sentences of What happens

- what-1: This Ownbit wallet moves funds only with ECDSA signatures from both owners, set once at deployment.  (checks: ecdsa, distinct, minreq, owners, required-call, init-once, const-impl, no-add, no-remove, no-replace, no-change)
- what-2: An owner whose account takes real code stops counting (an EIP-7702 delegation still counts): the other spends alone only after 416 days of its inactivity; both lock the funds.  (checks: replay-code, replay-deleg, inactive, inactive-rule, minreq)

# Other parts and their checks

- evidence-1: checks ecdsa, distinct, minreq, required-call
- evidence-2: checks replay-tx, copy-impl, replay-code, replay-deleg, replay-today
- evidence-3: checks usdt, usdc, owners, code1, code2
- justification: checks ecdsa, spendcall, replay-today
- action: checks owners, required-call, spendcall
- whose (users): checks owners, usdt, usdc
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level executed
- facts the author states beside the tool's: {"project": "ownbit"}

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ecrecover
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "line": 159, "has": "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"}
    found: OwnbitMultiSigImplementation.sol lines 159-159: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
- [ok] distinct: every recovered address must be an owner
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "lines": [175, 179], "has": "if (ownerActiveTimeMap[addrs[i]] == 0) {"}
    found: OwnbitMultiSigImplementation.sol lines 175-179: for (uint i = 0; i < addrs.length; i++) { //> 0 means one of the owner if (ownerActiveTimeMap[addrs[i]] == 0) { return f
- [ok] minreq: a spend needs at least the required count of signatures, lowered for inactive owners
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "line": 154, "has": "require(vs.length >= getRequiredWithoutInactive());"}
    found: OwnbitMultiSigImplementation.sol lines 154-154: require(vs.length >= getRequiredWithoutInactive());
- [ok] inactive-rule: owners inactive past the limit stop counting toward the required number, which never drops below one
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "lines": [128, 146], "has": "if (ownerActiveTimeMap[owners[i]] + MAX_INACTIVE_TIME >= block.timestamp) {"}
    found: OwnbitMultiSigImplementation.sol lines 128-146: function getRequiredWithoutInactive() public view returns (uint) { uint activeOwner = 0; for (uint i = 0; i < owners.len
- [ok] inactive: the inactivity limit is 416 days
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "line": 37, "has": "uint constant public MAX_INACTIVE_TIME = 416 days;"}
    found: OwnbitMultiSigImplementation.sol lines 37-37: uint constant public MAX_INACTIVE_TIME = 416 days;
- [ok] init-once: initialize sets owners and threshold and refuses once owners exist
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "lines": [53, 64], "has": "require(owners.length == 0, \"Already initialized\");"}
    found: OwnbitMultiSigImplementation.sol lines 53-64: function initialize(address[] memory _owners, uint _required) public validRequirement(_owners.length, _required) { requi
- [ok] spendcall: a signed spend can send any value or token call to any other address
    {"source": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "file": "OwnbitMultiSigImplementation.sol", "lines": [110, 119], "has": "(bool sent,) = destination.call{value: value}(data);"}
    found: OwnbitMultiSigImplementation.sol lines 110-119: function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes ca
- [ok] const-impl: the proxy's implementation is a constant
    {"source": "0x4ea9872da75e204182a5011d347374ab3e50b96e", "file": "OwnbitMultiSigProxy.sol", "line": 5, "has": "address public constant implementation = 0x89e816865646d5a88a8F38518a3964a6C31ae5F4;"}
    found: OwnbitMultiSigProxy.sol lines 5-5: address public constant implementation = 0x89e816865646d5a88a8F38518a3964a6C31ae5F4; //ETH v8
- [ok] owners: the wallet has two owners
    {"call": "0x4ea9872da75e204182a5011d347374ab3e50b96e", "fn": "getOwners()(address[])", "is": ["0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d", "0xde0b2ee7a3b242e818ebf523fa3a9f7d24758ccc"]}
    found: ('0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d', '0xde0b2ee7a3b242e818ebf523fa3a9f7d24758ccc')
- [ok] required-call: two owner signatures are required
    {"call": "0x4ea9872da75e204182a5011d347374ab3e50b96e", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] code1: the first owner has no code
    {"code": "0x4de8b15eda0534d3a8058c58eb8a0129cc37c08d", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: the second owner has no code
    {"code": "0xde0b2ee7a3b242e818ebf523fa3a9f7d24758ccc", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-add: there is no addOwner function
    {"selector": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "fn": "addOwner(address)", "absent": true}
    found: 0x7065cb48 absent
- [ok] no-remove: there is no removeOwner function
    {"selector": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "fn": "removeOwner(address)", "absent": true}
    found: 0x173825d9 absent
- [ok] no-replace: there is no replaceOwner function
    {"selector": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "fn": "replaceOwner(address,address)", "absent": true}
    found: 0xe20056e6 absent
- [ok] no-change: there is no changeRequirement function
    {"selector": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "fn": "changeRequirement(uint256)", "absent": true}
    found: 0xba51a6df absent
- [ok] no-1271: the implementation has no ERC-1271 function
    {"selector": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] replay-tx: the replayed spend is a direct call to a copy of this wallet
    {"tx": "0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423", "to": "0x41f8c7151af6bde5d3195eb1677a96ea6c6db8e0", "ok": true}
    found: block 26,339,464, to 0x41f8c7151af6bde5d3195eb1677a96ea6c6db8e0, succeeded
- [ok] copy-impl: that copy runs the same implementation
    {"call": "0x41f8c7151af6bde5d3195eb1677a96ea6c6db8e0", "fn": "implementation()(address)", "is": "0x89e816865646d5a88a8f38518a3964a6c31ae5f4"}
    found: 0x89e816865646d5a88a8f38518a3964a6c31ae5f4
- [ok] replay-code: the real spend reverts under EIP-8151 when the signer has real code
    {"replay": "0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: the same spend passes when the signer has an EIP-7702 delegation
    {"replay": "0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] replay-today: the same spend passes under EIP-8151 when nobody migrates
    {"replay": "0xc45cb92ac6c7c3dac83cf76ed4b7c71858f972cb70a33624e01ee0a581ab0423", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] usdt: the wallet holds 54,196.58 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x4ea9872da75e204182a5011d347374ab3e50b96e"], "is": 54196581020}
    found: 54196581020
- [ok] usdc: the wallet holds 10,834.51 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x4ea9872da75e204182a5011d347374ab3e50b96e"], "is": 10834510000}
    found: 10834510000
