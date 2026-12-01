# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH if all three signers move to real code

Contract: WalletSimple 0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38 · DeFiato: Wallet 2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $529, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38#code)

Why this severity: Works until a signer calls the wallet directly instead of signing; locks only once all three migrate.

What happens: This wallet holds 0.22 ETH and pays out when one of its three fixed signers calls it and a second signer approves with an ECDSA signature. A signer whose account takes real code can still be the caller; funds lock only once all three signers take real code. An EIP-7702 delegation keeps working.

What the team can do: Have two signers move the wallet's funds to a wallet whose signers can change before all three signer accounts take real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38#code) requires the caller to be a signer and recovers a different second signer with ecrecover.

# Sentences of What happens

- what-1: This wallet holds 0.22 ETH and pays out when one of its three fixed signers calls it and a second signer approves with an ECDSA signature.  (checks: eth, s0, s1, s2, s3, fixed-signers, onlysigner, ecdsa)
- what-2: A signer whose account takes real code can still be the caller; funds lock only once all three signers take real code. An EIP-7702 delegation keeps working.  (checks: onlysigner, ecdsa, notself, c0, c1, c2)

# Other parts and their checks

- evidence-1: checks onlysigner, ecdsa, notself
- justification: checks onlysigner, ecdsa, notself, fixed-signers
- action: checks s0, s1, s2, s3, fixed-signers
- whose (users): checks s0, s1, s2, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source
- facts the author states beside the tool's: {"label": "DeFiato: Wallet 2"}

# The author's checks, as run

- [ok] fixed-signers: the signers are set once, in the constructor
    {"source": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "file": "WalletSimple.sol", "line": 134, "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 134-134: signers = allowedSigners;
- [ok] onlysigner: sending requires the caller to be a signer
    {"source": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "file": "WalletSimple.sol", "lines": [155, 160], "has": "if (!isSigner(msg.sender)) {"}
    found: WalletSimple.sol lines 155-160: modifier onlySigner { if (!isSigner(msg.sender)) { revert(); } _; }
- [ok] ecdsa: the second signer is recovered with ecrecover
    {"source": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "file": "WalletSimple.sol", "line": 335, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 335-335: return ecrecover(operationHash, v, r, s);
- [ok] notself: the recovered signer must differ from the caller
    {"source": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "file": "WalletSimple.sol", "lines": [294, 297], "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 294-297: if (otherSigner == msg.sender) { // Cannot approve own transaction revert(); }
- [ok] s0: signer 1
    {"call": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "fn": "signers(uint256)(address)", "args": [0], "is": "0x6fc1b26473badf8876220ac68991a8bdbec445de"}
    found: 0x6fc1b26473badf8876220ac68991a8bdbec445de
- [ok] s1: signer 2
    {"call": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "fn": "signers(uint256)(address)", "args": [1], "is": "0x978a1a2843f1f13b91a63a5e32ada00c9c928785"}
    found: 0x978a1a2843f1f13b91a63a5e32ada00c9c928785
- [ok] s2: signer 3
    {"call": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "fn": "signers(uint256)(address)", "args": [2], "is": "0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9"}
    found: 0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9
- [ok] s3: there is no fourth signer
    {"call": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 1 has no code
    {"code": "0x6fc1b26473badf8876220ac68991a8bdbec445de", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 has no code
    {"code": "0x978a1a2843f1f13b91a63a5e32ada00c9c928785", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 has no code
    {"code": "0x4c6f5638dd85f5fee01313d2fb1ea970a370daa9", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"bytecode": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "has": "1626ba7e", "absent": true}
    found: absent in 3,494 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38", "has": "20c13b0b", "absent": true}
    found: absent in 3,494 bytes
- [ok] eth: the wallet holds 0.22 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd2ddb846a0ee31eb1f7150bfc31d324a4c674c38"], "is": "220997745609828044"}
    found: 220997745609828044
