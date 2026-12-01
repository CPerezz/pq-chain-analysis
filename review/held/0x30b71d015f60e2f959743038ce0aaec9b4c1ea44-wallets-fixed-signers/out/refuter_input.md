# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo-style wallet locks once all three fixed signers take real code

Contract: WalletSimple 0x30b71d015f60e2f959743038ce0aaec9b4c1ea44
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x30b71d015f60e2f959743038ce0aaec9b4c1ea44#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds 1,000 wei. A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.

What the team can do: Have a signer move any funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [A real payout](https://etherscan.io/tx/0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79) reverts on a fork once its co-signer has real code, and passes with a delegation.
- [sendMultiSig](https://etherscan.io/address/0x30b71d015f60e2f959743038ce0aaec9b4c1ea44#code) requires a signer as caller and recovers a different second signer with ecrecover.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds 1,000 wei.  (checks: onlysigner, ecdsa, issigner, notself, slen, s3, eth)
- what-2: A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.  (checks: onlysigner, notself, replay-code, replay-deleg, no1271)

# Other parts and their checks

- evidence-1: checks txcall, replay-today, replay-code, replay-deleg
- evidence-2: checks onlysigner, ecdsa, notself
- justification: checks onlysigner, ecdsa, issigner, notself, fixed-signers
- action: checks slen, s0, s1, s2, s3, fixed-signers
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level executed

# The author's checks, as run

- [ok] fixed-signers: the signers are set once in the constructor
    {"source": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "file": "WalletSimple.sol", "line": 134, "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 134-134: signers = allowedSigners;
- [ok] onlysigner: the send functions require the caller to be a signer
    {"source": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "file": "WalletSimple.sol", "lines": [155, 156], "has": "if (!isSigner(msg.sender)) {"}
    found: WalletSimple.sol lines 155-156: modifier onlySigner { if (!isSigner(msg.sender)) {
- [ok] ecdsa: the second signer is recovered with ecrecover
    {"source": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "file": "WalletSimple.sol", "line": 335, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 335-335: return ecrecover(operationHash, v, r, s);
- [ok] issigner: the recovered address must be a signer
    {"source": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "file": "WalletSimple.sol", "line": 290, "has": "if (!isSigner(otherSigner)) {"}
    found: WalletSimple.sol lines 290-290: if (!isSigner(otherSigner)) {
- [ok] notself: the recovered signer must differ from the caller
    {"source": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "file": "WalletSimple.sol", "line": 294, "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 294-294: if (otherSigner == msg.sender) {
- [ok] slen: the signers array holds three entries
    {"storage": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "fn": "signers(uint256)(address)", "args": [0], "is": "0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f"}
    found: 0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f
- [ok] s1: signer 1
    {"call": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "fn": "signers(uint256)(address)", "args": [1], "is": "0x0c3335265c25e85ca30da24d2d07f24c713a6fce"}
    found: 0x0c3335265c25e85ca30da24d2d07f24c713a6fce
- [ok] s2: signer 2
    {"call": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "fn": "signers(uint256)(address)", "args": [2], "is": "0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9"}
    found: 0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9
- [ok] s3: there is no fourth signer
    {"call": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0x833ed24c21cc3165956cc7fad9f31ec1bb2a049f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x0c3335265c25e85ca30da24d2d07f24c713a6fce", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x53a152f6b91ef9e310c993c05a20ab9d0d9559f9", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "has": "1626ba7e", "absent": true}
    found: absent in 3,739 bytes
- [ok] eth: the wallet holds 1,000 wei
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x30b71d015f60e2f959743038ce0aaec9b4c1ea44"], "is": "1000"}
    found: 1000
- [ok] txcall: the replayed payout is a direct call from signer 0 to this wallet
    {"tx": "0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79", "to": "0x30b71d015f60e2f959743038ce0aaec9b4c1ea44", "ok": true}
    found: block 26,384,415, to 0x30b71d015f60e2f959743038ce0aaec9b4c1ea44, succeeded
- [ok] replay-today: the payout passes under EIP-8151 when nobody migrates
    {"replay": "0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: it reverts once the co-signer has real code
    {"replay": "0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: it passes when the co-signer only has an EIP-7702 delegation
    {"replay": "0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
