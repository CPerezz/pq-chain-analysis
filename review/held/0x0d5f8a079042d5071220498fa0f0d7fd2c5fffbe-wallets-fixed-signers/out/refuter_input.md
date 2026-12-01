# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH if all three signers move to real code

Contract: WalletSimple 0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5,107, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe#code)

Why this severity: A migrated signer still approves by calling directly; funds lock only once all three signers have real code.

What happens: This wallet holds 2.82 ETH and pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves. A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.

What the team can do: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe#code) requires msg.sender to be a signer and recovers a second signer with ecrecover.

# Sentences of What happens

- what-1: This wallet holds 2.82 ETH and pays out when one of three fixed signers calls directly and a second signer's ECDSA signature approves.  (checks: eth, signers, fixed-signers, onlysigner, ecdsa)
- what-2: A migrated signer still calls directly as msg.sender; funds lock only once all three signer accounts take real code. An EIP-7702 delegation still works.  (checks: onlysigner, ecdsa, s0, s1, s2)

# Other parts and their checks

- evidence-1: checks onlysigner, ecdsa, notself
- justification: checks onlysigner, ecdsa, notself, fixed-signers
- action: checks signers, fixed-signers
- whose (users): checks signers, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] fixed-signers: the signers are set once in the constructor
    {"source": "0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe", "file": "WalletSimple.sol", "line": 135, "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 135-135: signers = allowedSigners;
- [ok] onlysigner: sendMultiSig requires the caller to be a signer
    {"source": "0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe", "file": "WalletSimple.sol", "lines": [156, 161], "has": "if (!isSigner(msg.sender)) {"}
    found: WalletSimple.sol lines 156-161: modifier onlySigner { if (!isSigner(msg.sender)) { revert(); } _; }
- [ok] ecdsa: the second signer is recovered with ecrecover
    {"source": "0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe", "file": "WalletSimple.sol", "line": 336, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 336-336: return ecrecover(operationHash, v, r, s);
- [ok] notself: the recovered signer must differ from the caller
    {"source": "0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe", "file": "WalletSimple.sol", "lines": [295, 298], "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 295-298: if (otherSigner == msg.sender) { // Cannot approve own transaction revert(); }
- [ok] signers: the first of three fixed signers
    {"call": "0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe", "fn": "signers(uint256)(address)", "args": [0], "is": "0x53f7b277ad149ca04f9ff3cc9c7560baff29ef7c"}
    found: 0x53f7b277ad149ca04f9ff3cc9c7560baff29ef7c
- [ok] s0: signer 1 has no code
    {"code": "0x53f7b277ad149ca04f9ff3cc9c7560baff29ef7c", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1: signer 2 has no code
    {"code": "0xdee96872ac8662bb07d7dd549c0c1ee34aa2dd44", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: signer 3 has no code
    {"code": "0x89f8c40b6bd047404cc693fd795ed7002602be89", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe", "has": "1626ba7e", "absent": true}
    found: absent in 3,494 bytes
- [ok] eth: the wallet holds 2.82 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0d5f8a079042d5071220498fa0f0d7fd2c5fffbe"], "is": "2819829040000000000"}
    found: 2819829040000000000
