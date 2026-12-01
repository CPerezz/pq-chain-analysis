# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Trezor 2-of-3 multisig locks if two owners move their accounts to real code

Contract: TrezorMultiSig2of3 0x05aa241faebac082d03528e2045152caf44a9776
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $180, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x05aa241faebac082d03528e2045152caf44a9776#code)

Why this severity: Breaks only if owners move to real code; the three owners are fixed, so funds lock once two of them do.

What happens: This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today. Owners cannot change. Once two owners' accounts take real code, the 0.1 ETH it holds locks for good.

What the team can do: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [spend](https://etherscan.io/address/0x05aa241faebac082d03528e2045152caf44a9776#code) recovers two signatures and requires two distinct owners; the owners are written only in the constructor.

# Sentences of What happens

- what-1: This wallet spends only with ECDSA signatures from two of its three fixed owners, all keys with no code today.  (checks: rec, distinct, fixed, spend, own0, own1, own2, code0, code1, code2)
- what-2: Owners cannot change. Once two owners' accounts take real code, the 0.1 ETH it holds locks for good.  (checks: fixed, bal)

# Other parts and their checks

- evidence-1: checks rec, distinct, fixed
- justification: checks rec, distinct, fixed, own0, own1, own2
- action: checks fixed, spend, bal
- whose (users): checks bal, own0, own1, own2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] rec: spend recovers two ECDSA signatures
    {"source": "0x05aa241faebac082d03528e2045152caf44a9776", "file": "TrezorMultiSig2of3.sol", "lines": [96, 98], "has": "address addr1   = ecrecover(message, v1+27, r1, s1);"}
    found: TrezorMultiSig2of3.sol lines 96-98: address addr1 = ecrecover(message, v1+27, r1, s1); address addr2 = ecrecover(message, v2+27, r2, s2); require(_distinctO
- [ok] distinct: both recovered addresses must be distinct owners
    {"source": "0x05aa241faebac082d03528e2045152caf44a9776", "file": "TrezorMultiSig2of3.sol", "lines": [120, 126], "has": "require(owners[addr2]);"}
    found: TrezorMultiSig2of3.sol lines 120-126: function _distinctOwners(address addr1, address addr2) private constant returns (bool) { // Check that both addresses ar
- [ok] fixed: exactly three owners are written, only in the constructor
    {"source": "0x05aa241faebac082d03528e2045152caf44a9776", "file": "TrezorMultiSig2of3.sol", "lines": [48, 62], "has": "owners[owner3] = true;"}
    found: TrezorMultiSig2of3.sol lines 48-62: function TrezorMultiSig2of3(address owner1, address owner2, address owner3) public { address zeroAddress = 0x0; require(
- [ok] spend: spend is the only outflow and needs the two signatures
    {"source": "0x05aa241faebac082d03528e2045152caf44a9776", "file": "TrezorMultiSig2of3.sol", "lines": [81, 89], "has": "destination.transfer(value);"}
    found: TrezorMultiSig2of3.sol lines 81-89: function spend(address destination, uint256 value, uint8 v1, bytes32 r1, bytes32 s1, uint8 v2, bytes32 r2, bytes32 s2) p
- [ok] bal: the wallet holds this ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x05aa241faebac082d03528e2045152caf44a9776"], "is": "100000000000000000"}
    found: 100000000000000000
- [ok] own0: 0x836e58c7aafcc28ba2d495a4d93ee7a06cd7452b is an owner
    {"storage": "0x05aa241faebac082d03528e2045152caf44a9776", "slot": "0x2b39052376fec541bb56720f7b72c915f0f5f326ccce6047d08439e6fc7fb75f", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] own1: 0xb127b6890d965c3a6f3c0db9018fcfcd1dbb66ae is an owner
    {"storage": "0x05aa241faebac082d03528e2045152caf44a9776", "slot": "0xd103867a7a38f5b61139a25404dd630448b244c1738028c0fffc7eb9810ab7f1", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] own2: 0xb0342e7bdde453aabe94194a7e88012b58559cfa is an owner
    {"storage": "0x05aa241faebac082d03528e2045152caf44a9776", "slot": "0xbe2afcdf060a62d590a0795590a9e92b331783a4fa5572b27f33c774ed746c4f", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] code0: owner 0x836e58c7aafcc28ba2d495a4d93ee7a06cd7452b has no code at the block
    {"code": "0x836e58c7aafcc28ba2d495a4d93ee7a06cd7452b", "is": "empty"}
    found: empty, 0 bytes
- [ok] code1: owner 0xb127b6890d965c3a6f3c0db9018fcfcd1dbb66ae has no code at the block
    {"code": "0xb127b6890d965c3a6f3c0db9018fcfcd1dbb66ae", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: owner 0xb0342e7bdde453aabe94194a7e88012b58559cfa has no code at the block
    {"code": "0xb0342e7bdde453aabe94194a7e88012b58559cfa", "is": "empty"}
    found: empty, 0 bytes
