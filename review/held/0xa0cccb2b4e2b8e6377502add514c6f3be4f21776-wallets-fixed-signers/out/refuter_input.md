# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo-style wallet locks if all three signers move to real code

Contract: WalletSimple 0xa0cccb2b4e2b8e6377502add514c6f3be4f21776
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa0cccb2b4e2b8e6377502add514c6f3be4f21776#code)

Why this severity: A signer whose account takes real code still sends as the caller; funds lock only once all three signers have real code.

What happens: This wallet, still in use but holding almost no ETH, pays out when one of three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still be the caller; funds lock only once all three signer accounts take real code. An EIP-7702 delegation keeps working.

What the team can do: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0xa0cccb2b4e2b8e6377502add514c6f3be4f21776#code) requires the caller to be a signer and recovers a second signer with ecrecover.

# Sentences of What happens

- what-1: This wallet, still in use but holding almost no ETH, pays out when one of three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: eth, fixed-signers, onlysigner, ecdsa)
- what-2: A signer with real code can still be the caller; funds lock only once all three signer accounts take real code. An EIP-7702 delegation keeps working.  (checks: onlysigner, notself, s0, s1, s2, c0, c1, c2)

# Other parts and their checks

- evidence-1: checks onlysigner, ecdsa, notself
- justification: checks onlysigner, ecdsa, notself, fixed-signers
- action: checks s0, s1, s2, fixed-signers
- whose (users): checks s0, s1, s2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] fixed-signers: the signers are set once in the constructor
    {"source": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "file": "WalletSimple.sol", "line": 136, "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 136-136: signers = allowedSigners;
- [ok] onlysigner: sending requires the caller to be a signer
    {"source": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "file": "WalletSimple.sol", "lines": [157, 160], "has": "if (!isSigner(msg.sender)) {"}
    found: WalletSimple.sol lines 157-160: modifier onlySigner { if (!isSigner(msg.sender)) { revert(); }
- [ok] ecdsa: the second signer is recovered with ecrecover
    {"source": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "file": "WalletSimple.sol", "line": 337, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 337-337: return ecrecover(operationHash, v, r, s);
- [ok] notself: the recovered signer must differ from the caller
    {"source": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "file": "WalletSimple.sol", "line": 296, "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 296-296: if (otherSigner == msg.sender) {
- [ok] s0: signer 1
    {"call": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "fn": "signers(uint256)(address)", "args": [0], "is": "0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f"}
    found: 0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f
- [ok] s1: signer 2
    {"call": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "fn": "signers(uint256)(address)", "args": [1], "is": "0x0c3335265c25e85ca30da24d2d07f24c713a6fce"}
    found: 0x0c3335265c25e85ca30da24d2d07f24c713a6fce
- [ok] s2: signer 3
    {"call": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "fn": "signers(uint256)(address)", "args": [2], "is": "0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9"}
    found: 0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9
- [ok] s3: there is no fourth signer
    {"call": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 1 has no code
    {"code": "0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 has no code
    {"code": "0x0c3335265c25e85ca30da24d2d07f24c713a6fce", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 has no code
    {"code": "0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xa0cccb2b4e2b8e6377502add514c6f3be4f21776", "has": "1626ba7e", "absent": true}
    found: absent in 3,494 bytes
- [ok] eth: the wallet holds 1,000 wei
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa0cccb2b4e2b8e6377502add514c6f3be4f21776"], "is": "1000"}
    found: 1000
