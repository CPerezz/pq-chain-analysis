# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo wallet locks its funds if all three owners move to real code

Contract: WalletSimple 0xd1560b3984b7481cd9a8f40435a53c860187174d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $393, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd1560b3984b7481cd9a8f40435a53c860187174d#code)

Why this severity: A migrated owner still approves by calling directly; funds lock only once all three owners have real code.

What happens: This wallet pays out when one owner calls directly and a second owner's ECDSA signature names a third. Owners are fixed at deployment. An owner whose account takes real code can still call directly, but its signature can no longer be recovered; a delegation still works.

What the team can do: Have any owner move the funds to a wallet with changeable owners before all three take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xd1560b3984b7481cd9a8f40435a53c860187174d#code) lets any listed owner call directly and checks a second owner's signature with ECDSA.
- [The three signer accounts](https://etherscan.io/address/0x6820511d43111a941d3e187b9e36ec64af763bde) hold no code; the wallet's sequence counter shows 16,835 completed payouts and it holds $393 today.

# Sentences of What happens

- what-1: This wallet pays out when one owner calls directly and a second owner's ECDSA signature names a third. Owners are fixed at deployment.  (checks: callergate, ecdsa, notself, fixedsigners)
- what-2: An owner whose account takes real code can still call directly, but its signature can no longer be recovered; a delegation still works.  (checks: callergate, ecdsa, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks callergate, ecdsa
- evidence-2: checks o1, o2, o3, seqid, balance
- justification: checks callergate, ecdsa, notself
- action: checks signers, o1, o2, o3
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ecdsa: the second signer is recovered with plain ECDSA
    {"source": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "file": "WalletSimple.sol", "line": 337, "has": "return ecrecover(operationHash, v, r, s);"}
    found: WalletSimple.sol lines 337-337: return ecrecover(operationHash, v, r, s);
- [ok] decl: the signer list is a plain state array
    {"source": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "file": "WalletSimple.sol", "line": 116, "has": "address[] public signers; // The addresses that can co-sign transactions on the wallet"}
    found: WalletSimple.sol lines 116-116: address[] public signers; // The addresses that can co-sign transactions on the wallet
- [ok] fixedsigners: the signer list is written only once, in the constructor
    {"source": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "file": "WalletSimple.sol", "line": 136, "has": "signers = allowedSigners;"}
    found: WalletSimple.sol lines 136-136: signers = allowedSigners;
- [ok] callergate: only msg.sender's address is checked to gate the caller, with no ECDSA recovery of the caller
    {"source": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "file": "WalletSimple.sol", "line": 158, "has": "if (!isSigner(msg.sender)) {"}
    found: WalletSimple.sol lines 158-158: if (!isSigner(msg.sender)) {
- [ok] notself: the recovered second signer must differ from the caller
    {"source": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "file": "WalletSimple.sol", "line": 296, "has": "if (otherSigner == msg.sender) {"}
    found: WalletSimple.sol lines 296-296: if (otherSigner == msg.sender) {
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] signers: the first stored signer at the block
    {"call": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "fn": "signers(uint256)(address)", "args": [0], "is": "0xd3b6f678b83a859b3676e3dd03061fbc20845541"}
    found: 0xd3b6f678b83a859b3676e3dd03061fbc20845541
- [ok] o1: the first signer has no code
    {"code": "0xd3b6f678b83a859b3676e3dd03061fbc20845541", "is": "empty"}
    found: empty, 0 bytes
- [ok] o2: the second signer has no code
    {"code": "0x6820511d43111a941d3e187b9e36ec64af763bde", "is": "empty"}
    found: empty, 0 bytes
- [ok] o3: the third signer has no code
    {"code": "0x79c3954e4d13ae477898752e967d6ce44bb693e5", "is": "empty"}
    found: empty, 0 bytes
- [ok] balance: the wallet holds 0.214 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd1560b3984b7481cd9a8f40435a53c860187174d"], "is": "213976540000000000"}
    found: 213976540000000000
- [ok] seqid: the next sequence id; 16,835 operations have completed (each writes a higher id or the call reverts)
    {"call": "0xd1560b3984b7481cd9a8f40435a53c860187174d", "fn": "getNextSequenceId()(uint256)", "is": 16836}
    found: 16836
