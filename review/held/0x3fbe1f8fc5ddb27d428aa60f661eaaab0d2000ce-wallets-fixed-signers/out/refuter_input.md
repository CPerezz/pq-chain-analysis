# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old 2-of-3 wallet locks its ETH if all three owners move to real code

Contract: WalletSimple 0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce · Bithumb: Contract 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $29,943, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce#code)

Why this severity: A migrated owner still approves by calling directly; funds lock only once all three have real code.

What happens: This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. The three owners are fixed at deployment. An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

What the team can do: Have any owner move the funds to a wallet with changeable owners before all three owner accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce#code) lets a listed owner call directly and checks a second owner's signature with ECDSA.
- [The three owners](https://etherscan.io/address/0x8fa8af91c675452200e49b4683a33ca2e1a34e42) hold no code; one has sent 43,381 transactions; the wallet holds 16.59 ETH.

# Sentences of What happens

- what-1: This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. The three owners are fixed at deployment.  (checks: callergate, sendeth, sendtoken, ecdsa, notself, fixedsigners)
- what-2: An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.  (checks: callergate, ecdsa, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecdsa, notself
- evidence-2: checks o0, o1, o2, callernonce, balance
- justification: checks callergate, sendeth, ecdsa, notself
- action: checks sig0, sig1, sig2, o0, o1, o2, fixedsigners
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source
- facts the author states beside the tool's: {"label": "Bithumb: Contract 1"}

# The author's checks, as run

- [ok] ecdsa: the second approver is recovered with plain ECDSA
    {"source": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "file": "WalletSimple.sol", "line": 265, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 265-265: return ecrecover(operationHash, v, r, s);
- [ok] fixedsigners: the constructor writes exactly three signers; nothing else writes them
    {"source": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "file": "WalletSimple.sol", "lines": [59, 64], "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 59-64: function WalletSimple(address[] allowedSigners) public { if (allowedSigners.length != 3) { // Invalid number of signers 
- [ok] callergate: the caller must be a signer, checked by address only
    {"source": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "file": "WalletSimple.sol", "line": 86, "has": "if (!isSigner(msg.sender)) {"}
    found: WalletSimple.sol lines 86-86: if (!isSigner(msg.sender)) {
- [ok] sendeth: sendMultiSig needs a signer as caller
    {"source": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "file": "WalletSimple.sol", "line": 128, "has": ") public onlySigner {"}
    found: WalletSimple.sol lines 128-128: ) public onlySigner {
- [ok] sendtoken: sendMultiSigToken needs a signer as caller
    {"source": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "file": "WalletSimple.sol", "line": 160, "has": ") public onlySigner {"}
    found: WalletSimple.sol lines 160-160: ) public onlySigner {
- [ok] notself: the recovered approver must differ from the caller
    {"source": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "file": "WalletSimple.sol", "line": 224, "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 224-224: if (otherSigner == msg.sender) {
- [ok] no1271a: no ERC-1271 path
    {"selector": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: no legacy ERC-1271 path
    {"selector": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] sig0: first signer
    {"call": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "signers(uint256)(address)", "args": [0], "is": "0x7c79db6fb5529c2c05919da2cac1735956f8cfb2"}
    found: 0x7c79db6fb5529c2c05919da2cac1735956f8cfb2
- [ok] sig1: second signer
    {"call": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "signers(uint256)(address)", "args": [1], "is": "0x8fa8af91c675452200e49b4683a33ca2e1a34e42"}
    found: 0x8fa8af91c675452200e49b4683a33ca2e1a34e42
- [ok] sig2: third signer
    {"call": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "signers(uint256)(address)", "args": [2], "is": "0xa44b6fb86564d8c630092cff78b0b15b6c730fbc"}
    found: 0xa44b6fb86564d8c630092cff78b0b15b6c730fbc
- [ok] o0: first signer has no code
    {"code": "0x7c79db6fb5529c2c05919da2cac1735956f8cfb2", "is": "empty"}
    found: empty, 0 bytes
- [ok] o1: second signer has no code
    {"code": "0x8fa8af91c675452200e49b4683a33ca2e1a34e42", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: third signer has no code
    {"code": "0xa44b6fb86564d8c630092cff78b0b15b6c730fbc", "is": "empty"}
    found: empty, 0 bytes
- [ok] callernonce: the second signer has sent 43,381 transactions
    {"nonce": "0x8fa8af91c675452200e49b4683a33ca2e1a34e42", "is": 43381}
    found: 43381
- [ok] safemode: safe mode is off
    {"call": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] seqid: the next sequence id
    {"call": "0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce", "fn": "getNextSequenceId()(uint256)", "is": 43387}
    found: 43387
- [ok] balance: the wallet holds 16.59 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce"], "is": "16593203715999906176"}
    found: 16593203715999906176
