# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo-style wallet locks only if all three signers take real code

Contract: SmartWallet 0x9c91c5f24fd494487d09c42f7a81818f8f558761
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $45, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9c91c5f24fd494487d09c42f7a81818f8f558761#code)

Why this severity: Breaks only if signers move to real code; the three signers are fixed, and funds lock once all three have.

What happens: Each send needs one signer to call and a different signer's ECDSA signature; the three signers, keys with no code today, are fixed. A signer with real code can still call but not sign, so the 0.012 ETH it holds locks once all three signers have real code.

What the team can do: Move the funds to a new wallet before the last signer key moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0x9c91c5f24fd494487d09c42f7a81818f8f558761#code) needs a signer caller and an ECDSA co-signer; signers are set once by init.
- [init](https://etherscan.io/tx/0x452e1fbbbe19f7d16e794647898922c68f79fe0b88f969ba30a79aa42a3cee59) set the three signers.

# Sentences of What happens

- what-1: Each send needs one signer to call and a different signer's ECDSA signature; the three signers, keys with no code today, are fixed.  (checks: caller, rec, other, init, fixed, s0, s1, s2, c0, c1, c2)
- what-2: A signer with real code can still call but not sign, so the 0.012 ETH it holds locks once all three signers have real code.  (checks: caller, rec, other, bal)

# Other parts and their checks

- evidence-1: checks caller, rec, other, init
- evidence-2: checks inittx
- justification: checks init, fixed, caller, rec, other, inittx
- action: checks fixed, other, bal
- whose (users): checks bal, inittx, s0, s1, s2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] init: init writes exactly three signers, once
    {"source": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "file": "contracts/SmartWallet.sol", "lines": [78, 90], "has": "require(allowedSigners.length == 3, 'Invalid number of signers');"}
    found: contracts/SmartWallet.sol lines 78-90: function init(address[] calldata allowedSigners) external onlyUninitialized { require(allowedSigners.length == 3, 'Inval
- [ok] fixed: the only write to the signers mapping, inside init
    {"source": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "file": "contracts/SmartWallet.sol", "line": 86, "has": "signers[allowedSigners[i]] = true;"}
    found: contracts/SmartWallet.sol lines 86-86: signers[allowedSigners[i]] = true;
- [ok] caller: the caller must be a signer
    {"source": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "file": "contracts/SmartWallet.sol", "lines": [140, 143], "has": "require(isSigner(msg.sender), 'Non-signer in onlySigner method');"}
    found: contracts/SmartWallet.sol lines 140-143: modifier onlySigner() { require(isSigner(msg.sender), 'Non-signer in onlySigner method'); _; }
- [ok] rec: the co-signer is recovered with ECDSA
    {"source": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "file": "contracts/SmartWallet.sol", "line": 577, "has": "return ecrecover(operationHash, v, r, s);"}
    found: contracts/SmartWallet.sol lines 577-577: return ecrecover(operationHash, v, r, s);
- [ok] other: the recovered co-signer must be a signer other than the caller
    {"source": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "file": "contracts/SmartWallet.sol", "lines": [470, 472], "has": "require(otherSigner != msg.sender, 'Signers cannot be equal');"}
    found: contracts/SmartWallet.sol lines 470-472: require(isSigner(otherSigner), 'Invalid signer'); require(otherSigner != msg.sender, 'Signers cannot be equal');
- [ok] inittx: the init call that stored the three signers
    {"tx": "0x452e1fbbbe19f7d16e794647898922c68f79fe0b88f969ba30a79aa42a3cee59", "to": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "ok": true}
    found: block 15,804,061, to 0x9c91c5f24fd494487d09c42f7a81818f8f558761, succeeded
- [ok] bal: the wallet holds 0.012 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9c91c5f24fd494487d09c42f7a81818f8f558761"], "is": "12358705222956259"}
    found: 12358705222956259
- [ok] s0: 0xd189eae04247049bddea951d47fa5b58f73e111f is a signer
    {"call": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "fn": "isSigner(address)(bool)", "args": ["0xd189eae04247049bddea951d47fa5b58f73e111f"], "is": "true"}
    found: True
- [ok] s1: 0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7 is a signer
    {"call": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "fn": "isSigner(address)(bool)", "args": ["0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7"], "is": "true"}
    found: True
- [ok] s2: 0xf2dd86bc72d8bc7db1600da2a61739127efd51a4 is a signer
    {"call": "0x9c91c5f24fd494487d09c42f7a81818f8f558761", "fn": "isSigner(address)(bool)", "args": ["0xf2dd86bc72d8bc7db1600da2a61739127efd51a4"], "is": "true"}
    found: True
- [ok] c0: signer 0 has no code
    {"code": "0xd189eae04247049bddea951d47fa5b58f73e111f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0xf2dd86bc72d8bc7db1600da2a61739127efd51a4", "is": "empty"}
    found: empty, 0 bytes
