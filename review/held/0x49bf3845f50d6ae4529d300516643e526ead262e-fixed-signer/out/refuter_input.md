# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
This wallet stops vouching for its owner once that account takes real code

Contract: unnamed 0x49bf3845f50d6ae4529d300516643e526ead262e
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x49bf3845f50d6ae4529d300516643e526ead262e#code)

Why this severity: Breaks only when the owner moves its account to real code; the owner still acts by calling the wallet directly.

What happens: This wallet answers ERC-1271 for one owner key fixed in its code, and lets that owner move its assets by calling it directly. If the owner's account takes real code, its signatures stop counting here; direct calls still work. Its EIP-7702 delegation keeps working.

What the team can do: Finish flows using this wallet's ERC-1271 signature before the owner's account takes real code; use direct calls after.

Evidence:
- [The wallet code](https://etherscan.io/address/0x00000000000068baaef630d6e269ec8d236a377a#code) answers 0x1626ba7e only for the fixed owner; its own calls skip any signature.
- [This address](https://etherscan.io/address/0x49bf3845f50d6ae4529d300516643e526ead262e#code) forwards every call to that code at a fixed address and holds 1 wei.

# Sentences of What happens

- what-1: This wallet answers ERC-1271 for one owner key fixed in its code, and lets that owner move its assets by calling it directly.  (checks: proxy, getter, erc1271, sigrec, magic, callercheck, op4call)
- what-2: If the owner's account takes real code, its signatures stop counting here; direct calls still work. Its EIP-7702 delegation keeps working.  (checks: eip, ownercode, callercheck, callerrevert)

# Other parts and their checks

- evidence-1: checks erc1271, sigrec, magic, callercheck, callerrevert
- evidence-2: checks proxy, proxysize, balance
- justification: checks callercheck, callerrevert, op4call, eip
- action: checks ownernonce, ownercode, callercheck
- whose (operator): checks balance, op4call
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] proxy: the runtime DELEGATECALLs the constant address 0x0000...68baaef630d6e269ec8d236a377a with all gas
    {"bytecode": "0x49bf3845f50d6ae4529d300516643e526ead262e", "has": "5f6d68baaef630d6e269ec8d236a377a5af4"}
    found: present in 38 bytes
- [ok] proxysize: the runtime is the 38-byte forwarder and nothing else
    {"code": "0x49bf3845f50d6ae4529d300516643e526ead262e", "is": "contract", "bytes": 38}
    found: contract, 38 bytes
- [ok] nodelegate: the wallet code has no DELEGATECALL byte, so it cannot load other code
    {"bytecode": "0x00000000000068baaef630d6e269ec8d236a377a", "has": "f4", "absent": true}
    found: absent in 897 bytes
- [ok] getter: the wallet's owner is 0x000000000000e8f24f7b30aa05399dca9c0e4569, a constant in its code
    {"call": "0x49bf3845f50d6ae4529d300516643e526ead262e", "data": "0x117803e3", "is": "0x000000000000000000000000000000000000e8f24f7b30aa05399dca9c0e4569"}
    found: 0x000000000000000000000000000000000000e8f24f7b30aa05399dca9c0e4569
- [ok] erc1271: the wallet code answers ERC-1271
    {"selector": "0x00000000000068baaef630d6e269ec8d236a377a", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] sigrec: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
    {"bytecode": "0x00000000000068baaef630d6e269ec8d236a377a", "has": "6020600160805f825afa"}
    found: present in 897 bytes
- [ok] magic: the recovered address is compared with the owner and 0x1626ba7e is returned only when they match
    {"bytecode": "0x00000000000068baaef630d6e269ec8d236a377a", "has": "160361017d57630b135d3f60e11b"}
    found: present in 897 bytes
- [ok] callercheck: every other call checks CALLER against the owner and jumps to 0x2da only on a mismatch
    {"bytecode": "0x00000000000068baaef630d6e269ec8d236a377a", "has": "336de8f24f7b30aa05399dca9c0e4569036102da57"}
    found: present in 897 bytes
- [ok] callerrevert: offset 0x2da is a JUMPDEST that reverts with Unauthorized
    {"bytecode": "0x00000000000068baaef630d6e269ec8d236a377a", "has": "5b6282b42960e81b5f5260045ffd"}
    found: present in 897 bytes
- [ok] op4call: the ETH withdrawal CALLs the owner with all remaining gas
    {"bytecode": "0x00000000000068baaef630d6e269ec8d236a377a", "has": "6de8f24f7b30aa05399dca9c0e45695af1"}
    found: present in 897 bytes
- [ok] ownercode: the owner is an account with an EIP-7702 delegation, not real code
    {"code": "0x000000000000e8f24f7b30aa05399dca9c0e4569", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x303100428b84abdaac251c72c5acaea14bf81466
- [ok] ownernonce: the owner key is live: it has sent 225 transactions
    {"nonce": "0x000000000000e8f24f7b30aa05399dca9c0e4569", "is": 225}
    found: 225
- [ok] balance: the wallet holds 1 wei
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x49bf3845f50d6ae4529d300516643e526ead262e"], "is": 1}
    found: 1
- [skip] eip: EIP-8151 at the study's pinned commit: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
