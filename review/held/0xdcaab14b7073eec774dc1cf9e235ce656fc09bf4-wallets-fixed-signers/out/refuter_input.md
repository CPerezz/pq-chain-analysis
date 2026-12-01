# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unchained 2-of-3 multisig locks if two owners move their accounts to real code

Contract: MultiSig2of3 0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $18, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4#code)

Why this severity: Breaks only if owners move to real code; the three owners are fixed, so funds lock once two of them do.

What happens: This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today. Owners cannot change. Once two owners' accounts take real code, the 0.01 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [spend](https://etherscan.io/address/0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4#code) recovers two signatures and requires two distinct owners; owners are written only in the constructor.
- [Deployment](https://etherscan.io/tx/0xa42119bdc970816da8bc57588a118368886b7abe37d29a3dedd22e15d79c6a1b) set the three owners.

# Sentences of What happens

- what-1: This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today.  (checks: rec, distinct, fixed, spend, o0, o1, o2, c0, c1, c2)
- what-2: Owners cannot change. Once two owners' accounts take real code, the 0.01 ETH it holds locks for good.  (checks: fixed, spend, bal)

# Other parts and their checks

- evidence-1: checks rec, distinct, fixed
- evidence-2: checks deploy
- justification: checks rec, distinct, fixed, deploy, o0, o1, o2
- action: checks fixed, spend, bal
- whose (users): checks bal, deploy, o0, o1, o2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] rec: spend recovers two ECDSA signatures
    {"source": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "file": "MultiSig2of3.sol", "lines": [151, 158], "has": "address addr1 = ecrecover("}
    found: MultiSig2of3.sol lines 151-158: address addr1 = ecrecover( message, v1+27, r1, s1 ); address addr2 = ecrecover( message, v2+27, r2, s2 );
- [ok] distinct: both recovered addresses must be distinct owners
    {"source": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "file": "MultiSig2of3.sol", "lines": [191, 203], "has": "require(owners[addr2], \"5\");"}
    found: MultiSig2of3.sol lines 191-203: function _distinctOwners( address addr1, address addr2 ) private view returns (bool) { // Check that both addresses are 
- [ok] fixed: exactly three owners are written, only in the constructor
    {"source": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "file": "MultiSig2of3.sol", "lines": [65, 79], "has": "owners[owner3] = true;"}
    found: MultiSig2of3.sol lines 65-79: constructor(address owner1, address owner2, address owner3) public { address zeroAddress = 0x0; require(owner1 != zeroAd
- [ok] spend: spend is the only outflow and needs the two signatures
    {"source": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "file": "MultiSig2of3.sol", "lines": [111, 137], "has": "destination.transfer(value);"}
    found: MultiSig2of3.sol lines 111-137: function spend( address destination, uint256 value, uint8 v1, bytes32 r1, bytes32 s1, uint8 v2, bytes32 r2, bytes32 s2 )
- [ok] deploy: the deployment that passed the three owners to the constructor
    {"tx": "0xa42119bdc970816da8bc57588a118368886b7abe37d29a3dedd22e15d79c6a1b", "ok": true}
    found: block 6,604,244, to None, succeeded
- [ok] bal: the wallet holds 0.01 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4"], "is": "10000000000000000"}
    found: 10000000000000000
- [ok] o0: 0x4094a7737772767a3f4026a919d707ffdb1927a6 is an owner
    {"storage": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "slot": "0xf4db2a5cd5635c842a25de1f2b2c7c1db749bcea877dc9ec759f7f39b7c2ba6a", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o1: 0x1a57b4b16c22f1ddfbe277e192c9276701db1e8e is an owner
    {"storage": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "slot": "0x0aced09d6c37af0f64f3d516667960047fb187370e2af52687a775b4aee67d9d", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] o2: 0x9d70d9c3354bc372c6eb41a9d2a7a9d2deb6f63e is an owner
    {"storage": "0xdcaab14b7073eec774dc1cf9e235ce656fc09bf4", "slot": "0x66ab3885b94a5915f9d33a15b2d6577ccc13da15cee6a5ee7c553f03fcb204af", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: owner 0 has no code
    {"code": "0x4094a7737772767a3f4026a919d707ffdb1927a6", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x1a57b4b16c22f1ddfbe277e192c9276701db1e8e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0x9d70d9c3354bc372c6eb41a9d2a7a9d2deb6f63e", "is": "empty"}
    found: empty, 0 bytes
