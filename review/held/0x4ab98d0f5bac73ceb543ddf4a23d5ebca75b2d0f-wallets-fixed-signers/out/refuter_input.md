# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit multisig wallet locks its USDT once all owners take real code

Contract: OwnbitMultiSig 0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $987, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code)

Why this severity: Only ECDSA signatures from three fixed owners move funds; the wallet locks once none can still sign.

What happens: This wallet pays out when enough of its three fixed owners sign with ECDSA; spend() never checks who calls it. All three owners have been inactive over a year, so today just one signature suffices; funds lock only once all three owner accounts take real code.

What the team can do: Because inactivity already dropped the required signatures to one, move the USDT out before all three owners take real code.

Evidence:
- [spend()](https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code) requires getRequiredWithoutInactive() distinct ECDSA signatures and never reads msg.sender.
- [getRequiredWithoutInactive()](https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code) returns 1: all three owners passed MAX_INACTIVE_TIME without a fresh signature.

# Sentences of What happens

- what-1: This wallet pays out when enough of its three fixed owners sign with ECDSA; spend() never checks who calls it.  (checks: spend, ecrec, thr, owners)
- what-2: All three owners have been inactive over a year, so today just one signature suffices; funds lock only once all three owner accounts take real code.  (checks: reqnow, inactive0, inactive1, inactive2, usdt)

# Other parts and their checks

- evidence-1: checks spend, validsig, ecrec
- evidence-2: checks reqnow, inactive0, inactive1, inactive2, now
- justification: checks spend, ecrec, noowners, o0, o1, o2
- action: checks reqnow, inactive0, inactive1, inactive2
- whose (users): checks usdt, owners
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] spend: spend takes signature arrays and has no caller check
    {"source": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "file": "OwnbitMultiSig.sol", "lines": [117, 126], "has": "function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes calldata data) external {"}
    found: OwnbitMultiSig.sol lines 117-126: function spend(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes ca
- [ok] validsig: _validSignature recovers every signature and re-checks the active-owner count
    {"source": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "file": "OwnbitMultiSig.sol", "lines": [157, 175], "has": "function _validSignature(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss, bytes memory data) private returns (bool) {"}
    found: OwnbitMultiSig.sol lines 157-175: function _validSignature(address destination, uint256 value, uint8[] memory vs, bytes32[] memory rs, bytes32[] memory ss
- [ok] ecrec: each signature is recovered with ECDSA
    {"source": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "file": "OwnbitMultiSig.sol", "line": 166, "has": "addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);"}
    found: OwnbitMultiSig.sol lines 166-166: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
- [ok] noowners: getOwners and the neighboring view functions expose owners and required with no setter among them
    {"source": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "file": "OwnbitMultiSig.sol", "lines": [79, 94], "has": "function getOwners() public view returns (address[] memory) {"}
    found: OwnbitMultiSig.sol lines 79-94: function getOwners() public view returns (address[] memory) { return owners; } function getSpendNonce() public view retu
- [ok] reqnow: only 1 signature is required right now
    {"call": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "fn": "getRequiredWithoutInactive()(uint256)", "is": 1}
    found: 1
- [ok] thr: the nominal requirement is 2 of 3 owners
    {"call": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] owners: the three fixed owners
    {"call": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "fn": "getOwners()(address[])", "is": ["0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22", "0xc426d591ea383aaa92027c189ad7ef6efdd03977", "0xcf21c149ab789a4b5ab869bfb73669fe8955faaa"]}
    found: ('0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22', '0xc426d591ea383aaa92027c189ad7ef6efdd03977', '0xcf21c149ab789a4b5ab869bfb73669fe8955faaa')
- [ok] o0: owner 0 has no code
    {"code": "0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22", "is": "empty"}
    found: empty, 0 bytes
- [ok] o1: owner 1 has no code
    {"code": "0xc426d591ea383aaa92027c189ad7ef6efdd03977", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: owner 2 has no code
    {"code": "0xcf21c149ab789a4b5ab869bfb73669fe8955faaa", "is": "empty"}
    found: empty, 0 bytes
- [ok] inactive0: owner 0's last active timestamp
    {"call": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "fn": "getOwnerActiveTime(address)(uint256)", "args": ["0x49dd9f4c0b1d45ef6af5b49f529d719e385fcf22"], "is": 1691562347}
    found: 1691562347
- [ok] inactive1: owner 1's last active timestamp
    {"call": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "fn": "getOwnerActiveTime(address)(uint256)", "args": ["0xc426d591ea383aaa92027c189ad7ef6efdd03977"], "is": 1691562347}
    found: 1691562347
- [ok] inactive2: owner 2's last active timestamp
    {"call": "0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f", "fn": "getOwnerActiveTime(address)(uint256)", "args": ["0xcf21c149ab789a4b5ab869bfb73669fe8955faaa"], "is": 1691134583}
    found: 1691134583
- [ok] now: the block's timestamp, more than MAX_INACTIVE_TIME (35,942,400s) past every owner's last active time
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": 1794969479}
    found: 1794969479
- [ok] usdt: the wallet holds about 988.3 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f"], "is": "988306066"}
    found: 988306066
