# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
2-of-3 wallet clone locks its USDT if all its owners move to real code

Contract: WalletSimple 0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $24,965, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xdcd6f2f38823977c2a1e949daadd09947dfc024a#code)

Why this severity: A migrated owner still approves by calling directly; funds lock only once every owner has real code.

What happens: This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. Its owners are set once, at creation. An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

What the team can do: Have any owner move the USDT to a wallet with changeable owners before every owner account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xdcd6f2f38823977c2a1e949daadd09947dfc024a#code) lets a listed owner call directly and checks a second owner's signature with ECDSA.
- [A known owner](https://etherscan.io/address/0x74a6a30200b700edd686b5b314eb0ab21136d896) holds no code; the wallet holds 24,990 USDT.

# Sentences of What happens

- what-1: This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. Its owners are set once, at creation.  (checks: callergate, sendeth, sendtoken, ecdsa, notself, initonce, initdone)
- what-2: An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.  (checks: callergate, ecdsa, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecdsa, notself
- evidence-2: checks known, oknown, usdt
- justification: checks callergate, sendtoken, ecdsa, notself
- action: checks initonce, initdone, known, oknown
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ecdsa: the second approver is recovered with plain ECDSA
    {"source": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "file": "browser/WalletSimple.sol", "line": 422, "has": "return ecrecover(operationHash, v, r, s);"}
    found: browser/WalletSimple.sol lines 422-422: return ecrecover(operationHash, v, r, s);
- [ok] initonce: init sets three non-zero signers, the only write to the signer mapping
    {"source": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "file": "browser/WalletSimple.sol", "lines": [71, 79], "has": "signers[allowedSigners[i]] = true;"}
    found: browser/WalletSimple.sol lines 71-79: function init(address[] calldata allowedSigners) external onlyUninitialized { require(allowedSigners.length == 3, "Inval
- [ok] initdone: init has run, so it cannot run again
    {"call": "0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] callergate: the caller must be a signer, checked by address only
    {"source": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "file": "browser/WalletSimple.sol", "line": 130, "has": "require(isSigner(msg.sender), \"Non-signer in onlySigner method\");"}
    found: browser/WalletSimple.sol lines 130-130: require(isSigner(msg.sender), "Non-signer in onlySigner method");
- [ok] sendeth: sendMultiSig needs a signer as caller
    {"source": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "file": "browser/WalletSimple.sol", "line": 180, "has": ") external onlySigner {"}
    found: browser/WalletSimple.sol lines 180-180: ) external onlySigner {
- [ok] sendtoken: sendMultiSigToken needs a signer as caller
    {"source": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "file": "browser/WalletSimple.sol", "line": 305, "has": ") external onlySigner {"}
    found: browser/WalletSimple.sol lines 305-305: ) external onlySigner {
- [ok] notself: the recovered approver must be a signer and differ from the caller
    {"source": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "file": "browser/WalletSimple.sol", "lines": [372, 374], "has": "require(otherSigner != msg.sender, \"Signers cannot be equal\");"}
    found: browser/WalletSimple.sol lines 372-374: require(isSigner(otherSigner), "Invalid signer"); require(otherSigner != msg.sender, "Signers cannot be equal");
- [ok] no1271a: no ERC-1271 path
    {"selector": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: no legacy ERC-1271 path
    {"selector": "0xdcd6f2f38823977c2a1e949daadd09947dfc024a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] known: 0x74a6a302 is a signer of this wallet
    {"call": "0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5", "fn": "isSigner(address)(bool)", "args": ["0x74a6a30200b700edd686b5b314eb0ab21136d896"], "is": true}
    found: True
- [ok] oknown: that signer has no code
    {"code": "0x74a6a30200b700edd686b5b314eb0ab21136d896", "is": "empty"}
    found: empty, 0 bytes
- [ok] safemode: safe mode is off
    {"call": "0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] usdt: the wallet holds 24,990 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5"], "is": "24990000000"}
    found: 24990000000
