# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo WalletSimple locks once all 3 signers move to real code

Contract: WalletSimple 0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $243, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f#code)

Why this severity: Breaks only if signers move to real code; each spend needs one ECDSA co-signer, so it locks once all three do.

What happens: A spend needs one of three fixed signers to call and another to sign with ECDSA; all three have no code today. A signer with real code can still call. Once all three accounts take real code, nobody can co-sign and the 0.1345 ETH locks.

What the team can do: Move the funds to a new wallet before the last signer still on a plain key moves its account to real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f#code) needs a signer as caller and a different signer recovered by ecrecover; signers are set only at creation.

# Sentences of What happens

- what-1: A spend needs one of three fixed signers to call and another to sign with ECDSA; all three have no code today.  (checks: caller, cosign, rec, fixed, len, own0, own1, own2, code0, code1, code2)
- what-2: A signer with real code can still call. Once all three accounts take real code, nobody can co-sign and the 0.1345 ETH locks.  (checks: caller, cosign, bal)

# Other parts and their checks

- evidence-1: checks caller, cosign, rec, fixed
- justification: checks rec, cosign, caller, fixed, len, own0, own1, own2
- action: checks fixed, bal
- whose (users): checks bal, own0, own1, own2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] rec: the co-signer is recovered with ECDSA
    {"source": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "file": "WalletSimple.sol", "line": 265, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 265-265: return ecrecover(operationHash, v, r, s);
- [ok] cosign: the recovered co-signer must be a signer other than the caller
    {"source": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "file": "WalletSimple.sol", "lines": [219, 227], "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 219-227: if (!isSigner(otherSigner)) { // Other signer not on this wallet or operation does not match arguments revert(); } if (o
- [ok] caller: sendMultiSig is called by a signer
    {"source": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "file": "WalletSimple.sol", "lines": [121, 128], "has": "public onlySigner {"}
    found: WalletSimple.sol lines 121-128: function sendMultiSig( address toAddress, uint value, bytes data, uint expireTime, uint sequenceId, bytes signature ) pu
- [ok] fixed: signers are set only in the constructor, exactly three
    {"source": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "file": "WalletSimple.sol", "lines": [59, 65], "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 59-65: function WalletSimple(address[] allowedSigners) public { if (allowedSigners.length != 3) { // Invalid number of signers 
- [ok] len: there is no fourth signer
    {"call": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "fn": "signers(uint256)(address)", "args": ["3"], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] safe: safe mode is off
    {"call": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "fn": "safeMode()(bool)", "is": "false"}
    found: False
- [ok] bal: the wallet holds this ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f"], "is": "134507508907850000"}
    found: 134507508907850000
- [ok] own0: signer 0 is 0x26a688a18cfd7a108be38f63d2b311c3c4bf2894
    {"call": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "fn": "signers(uint256)(address)", "args": ["0"], "is": "0x26a688a18cfd7a108be38f63d2b311c3c4bf2894"}
    found: 0x26a688a18cfd7a108be38f63d2b311c3c4bf2894
- [ok] own1: signer 1 is 0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf
    {"call": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "fn": "signers(uint256)(address)", "args": ["1"], "is": "0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf"}
    found: 0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf
- [ok] own2: signer 2 is 0x3be87ae1ad0631c782ca95a4b377548c70fa5611
    {"call": "0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f", "fn": "signers(uint256)(address)", "args": ["2"], "is": "0x3be87ae1ad0631c782ca95a4b377548c70fa5611"}
    found: 0x3be87ae1ad0631c782ca95a4b377548c70fa5611
- [ok] code0: owner 0x26a688a18cfd7a108be38f63d2b311c3c4bf2894 has no code at the block
    {"code": "0x26a688a18cfd7a108be38f63d2b311c3c4bf2894", "is": "empty"}
    found: empty, 0 bytes
- [ok] code1: owner 0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf has no code at the block
    {"code": "0x9c7722e1cff8d705c5ae2f98ce611c3ac399dccf", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: owner 0x3be87ae1ad0631c782ca95a4b377548c70fa5611 has no code at the block
    {"code": "0x3be87ae1ad0631c782ca95a4b377548c70fa5611", "is": "empty"}
    found: empty, 0 bytes
