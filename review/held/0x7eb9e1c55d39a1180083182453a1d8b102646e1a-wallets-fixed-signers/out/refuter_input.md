# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo wallet locks its funds only once all three signers take real code

Contract: WalletSimple 0x7eb9e1c55d39a1180083182453a1d8b102646e1a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7eb9e1c55d39a1180083182453a1d8b102646e1a#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.003 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [verifyMultiSig](https://etherscan.io/address/0x7eb9e1c55d39a1180083182453a1d8b102646e1a#code) recovers a second signer with ecrecover and requires it to be a signer other than the caller.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: send, onlysigner, verify, ecrec, init, inittx)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: onlysigner, ecrec, no1271a, no1271b)
- what-3: Its 0.003 ETH locks only once all three signers have real code.  (checks: bal, onlysigner, verify, s0, s1, s2)

# Other parts and their checks

- evidence-1: checks verify, ecrec
- justification: checks onlysigner, verify, ecrec, init
- action: checks inittx, s0, s1, s2, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] init: init stores three signers once; no other function writes the signers
    {"source": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "file": "contracts/WalletSimple.sol", "lines": [77, 86], "has": "require(allowedSigners.length == 3, 'Invalid number of signers');"}
    found: contracts/WalletSimple.sol lines 77-86: function init(address[] calldata allowedSigners) external onlyUninitialized { require(allowedSigners.length == 3, 'Inval
- [ok] onlysigner: the caller must be a signer
    {"source": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "file": "contracts/WalletSimple.sol", "lines": [136, 139], "has": "require(isSigner(msg.sender), 'Non-signer in onlySigner method');"}
    found: contracts/WalletSimple.sol lines 136-139: modifier onlySigner() { require(isSigner(msg.sender), 'Non-signer in onlySigner method'); _; }
- [ok] verify: the recovered second signer must be a signer and differ from the caller
    {"source": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "file": "contracts/WalletSimple.sol", "lines": [431, 454], "has": "require(otherSigner != msg.sender, 'Signers cannot be equal');"}
    found: contracts/WalletSimple.sol lines 431-454: function verifyMultiSig( address toAddress, bytes32 operationHash, bytes calldata signature, uint256 expireTime, uint256
- [ok] ecrec: the second signer is recovered with ecrecover
    {"source": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "file": "contracts/WalletSimple.sol", "line": 546, "has": "return ecrecover(operationHash, v, r, s);"}
    found: contracts/WalletSimple.sol lines 546-546: return ecrecover(operationHash, v, r, s);
- [ok] send: sendMultiSig needs a signer caller and verifyMultiSig before it pays
    {"source": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "file": "contracts/WalletSimple.sol", "lines": [181, 212], "has": ") external onlySigner {"}
    found: contracts/WalletSimple.sol lines 181-212: function sendMultiSig( address toAddress, uint256 value, bytes calldata data, uint256 expireTime, uint256 sequenceId, by
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] inittx: the init call that stored the three signers
    {"tx": "0x20d50da32273f9239507ab4e39ef53e1be58a0da6b6b8abf9f5b99e46c28b4f9", "to": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "ok": true}
    found: block 18,452,690, to 0x7eb9e1c55d39a1180083182453a1d8b102646e1a, succeeded
- [ok] s0: signer 0 from the init call
    {"call": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "fn": "isSigner(address)(bool)", "args": ["0x8bcd49786f90181cd67e35654246b395b47a2891"], "is": true}
    found: True
- [ok] s1: signer 1 from the init call
    {"call": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "fn": "isSigner(address)(bool)", "args": ["0x3cd99b9fa90caa93d754cdbedfa26de7b003b37f"], "is": true}
    found: True
- [ok] s2: signer 2 from the init call
    {"call": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "fn": "isSigner(address)(bool)", "args": ["0x857c723921a799bc86437b9366602a38a44529df"], "is": true}
    found: True
- [ok] c0: signer 0 has no code
    {"code": "0x8bcd49786f90181cd67e35654246b395b47a2891", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x3cd99b9fa90caa93d754cdbedfa26de7b003b37f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x857c723921a799bc86437b9366602a38a44529df", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe: safe mode is off
    {"call": "0x7eb9e1c55d39a1180083182453a1d8b102646e1a", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.003 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7eb9e1c55d39a1180083182453a1d8b102646e1a"], "is": "3000000000000000"}
    found: 3000000000000000
