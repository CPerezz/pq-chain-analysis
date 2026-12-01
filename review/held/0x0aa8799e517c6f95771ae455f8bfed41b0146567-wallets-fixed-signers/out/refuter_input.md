# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: SimpleMultisig 0x0aa8799e517c6f95771ae455f8bfed41b0146567
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet runs a call only when two of its three fixed owners sign with ECDSA and its executor sends it; the sender never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, nothing can leave the wallet.

What the team can do: Before a second owner moves to real code, have two owners sign and the executor send funds to a wallet whose owners can change.

Evidence:
- [execute](https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code) recovers each signature with ecrecover and requires threshold owners in increasing order.
- [A signed execute](https://etherscan.io/tx/0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be) succeeded; its three owners hold no code.

# Sentences of What happens

- what-1: This wallet runs a call only when two of its three fixed owners sign with ECDSA and its executor sends it; the sender never counts as an owner.  (checks: thr, nown, o0, o1, o2, o3, ecdsa, loop, onlyexec, exec, exnotown, ctor)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, nothing can leave the wallet.  (checks: ecdsa, loop, thr, pay)

# Other parts and their checks

- evidence-1: checks ecdsa, loop, thr
- evidence-2: checks tx, c0, c1, c2
- justification: checks thr, loop, ecdsa, c0, c1, c2
- action: checks thr, o0, o1, o2, o3, exec, onlyexec, c0, c1, c2, ce
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ECDSA
    {"source": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "file": "contracts/SimpleMultisig.sol", "line": 50, "has": "address recovered = ecrecover(txHash, sigV[i], sigR[i], sigS[i]);"}
    found: contracts/SimpleMultisig.sol lines 50-50: address recovered = ecrecover(txHash, sigV[i], sigR[i], sigS[i]);
- [ok] loop: threshold recovered addresses must be distinct owners in increasing order
    {"source": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "file": "contracts/SimpleMultisig.sol", "lines": [49, 52], "has": "require(recovered > lastAdd && isOwner[recovered], \"Invalid signature\");"}
    found: contracts/SimpleMultisig.sol lines 49-52: for (uint i = 0; i < threshold; i++) { address recovered = ecrecover(txHash, sigV[i], sigR[i], sigS[i]); require(recover
- [ok] pay: execute is the call that moves funds out
    {"source": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "file": "contracts/SimpleMultisig.sol", "line": 57, "has": "destination.call{value:value}(data);"}
    found: contracts/SimpleMultisig.sol lines 57-57: (bool success,) = destination.call{value:value}(data);
- [ok] onlyexec: only the executor may send execute
    {"source": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "file": "contracts/SimpleMultisig.sol", "lines": [16, 18], "has": "require(msg.sender == executor);"}
    found: contracts/SimpleMultisig.sol lines 16-18: modifier onlyExecutor() { require(msg.sender == executor); _;
- [ok] ctor: the constructor sets owners, threshold and executor
    {"source": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "file": "contracts/SimpleMultisig.sol", "lines": [22, 35], "has": "executor = msg.sender;"}
    found: contracts/SimpleMultisig.sol lines 22-35: constructor(uint threshold_, address[] memory owners_) public { require(owners_.length <= 10 && threshold_ <= owners_.le
- [ok] thr: two owner signatures are needed
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] nown: the wallet has three owners
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "nOwners()(uint256)", "is": 3}
    found: 3
- [ok] o0: owner 0
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x0f6ab7482762c5de53ae09764c858adab025ac8c"}
    found: 0x0f6ab7482762c5de53ae09764c858adab025ac8c
- [ok] o1: owner 1
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x141ee13cd17188d55878207c0815eed575fe31b4"}
    found: 0x141ee13cd17188d55878207c0815eed575fe31b4
- [ok] o2: owner 2
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0x20c31ba0e7b080794798e49433cbd6e624468491"}
    found: 0x20c31ba0e7b080794798e49433cbd6e624468491
- [ok] o3: there is no fourth owner
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] exec: the executor at the block
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "executor()(address)", "is": "0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e"}
    found: 0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e
- [ok] exnotown: the executor is not an owner
    {"call": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "fn": "isOwner(address)(bool)", "args": ["0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e"], "is": false}
    found: False
- [ok] ce: the executor has no code
    {"code": "0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c0: owner 0 has no code
    {"code": "0x0f6ab7482762c5de53ae09764c858adab025ac8c", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x141ee13cd17188d55878207c0815eed575fe31b4", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0x20c31ba0e7b080794798e49433cbd6e624468491", "is": "empty"}
    found: empty, 0 bytes
- [ok] tx: a signed execute on this wallet succeeded
    {"tx": "0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be", "to": "0x0aa8799e517c6f95771ae455f8bfed41b0146567", "ok": true}
    found: block 22,865,553, to 0x0aa8799e517c6f95771ae455f8bfed41b0146567, succeeded
