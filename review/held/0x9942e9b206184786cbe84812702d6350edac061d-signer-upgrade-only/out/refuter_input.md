# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed approvals stop if its fixed owner key's account takes real code

Contract: unnamed 0x9942e9b206184786cbe84812702d6350edac061d · deployed by 1inch: Deployer 5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code)

Why this severity: Works until the owner's account takes real code; the key is fixed in the code, and the owner can still call directly.

What happens: It runs calls and transfers for one owner, and approves an ERC-1271 signature only when ECDSA recovers that owner, a key fixed in its code. If the owner's account takes real code, signatures stop counting (an EIP-7702 delegation still works); the owner can still call it directly. It holds no ETH.

What the team can do: Act through the owner's direct calls, or deploy a contract that asks the owner through ERC-1271, before its account takes real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code) returns the approval value only when the recovered address equals a constant owner address in the code.
- [makeCalls](https://etherscan.io/address/0x9942e9b206184786cbe84812702d6350edac061d#code) refuses a direct call from any address but that owner, and accepts the owner's.

# Sentences of What happens

- what-1: It runs calls and transfers for one owner, and approves an ERC-1271 signature only when ECDSA recovers that owner, a key fixed in its code.  (checks: owner-eq, recover, direct-owner, direct-other)
- what-2: If the owner's account takes real code, signatures stop counting (an EIP-7702 delegation still works); the owner can still call it directly.  (checks: recover, owner-eq, direct-owner)
- what-3: It holds no ETH.  (checks: eth)

# Other parts and their checks

- evidence-1: checks owner-eq, recover
- evidence-2: checks direct-owner, direct-other
- justification: checks owner-eq, recover, direct-owner, direct-other
- action: checks owner-eq, no-proxy, direct-owner
- whose (operator): checks direct-owner, direct-other
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"label": "deployed by 1inch: Deployer 5"}

# The author's checks, as run

- [ok] owner-eq: the recovered address is compared with the constant 0xa3bf91a1...; on a match the function returns 0x1626ba7e, otherwise zero
    {"bytecode": "0x9942e9b206184786cbe84812702d6350edac061d", "has": "73ffffffffffffffffffffffffffffffffffffffff807f000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a57285916911614610af5575b7fffffffff00000000000000000000000000000000000000000000000000000000905191168152f35b7f1626ba7e"}
    found: present in 4,709 bytes
- [ok] recover: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x9942e9b206184786cbe84812702d6350edac061d", "has": "5f9160809135815282805260015afa50"}
    found: present in 4,709 bytes
- [ok] sel: the code dispatches ERC-1271 isValidSignature
    {"selector": "0x9942e9b206184786cbe84812702d6350edac061d", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] direct-owner: makeCalls with an empty list succeeds when the owner calls it directly
    {"call": "0x9942e9b206184786cbe84812702d6350edac061d", "data": "0x7856202800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000", "from": "0xa3bf91a131fccfecc43999c9ff4612a25a572859", "is": "0x"}
    found: 0x
- [ok] direct-other: makeCalls reverts for any other caller, naming the owner
    {"call": "0x9942e9b206184786cbe84812702d6350edac061d", "data": "0x7856202800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0x0a86c02a000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a572859"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x0a86c02a000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a572859'})
- [ok] owner-eoa: the owner is an account without code at the block
    {"code": "0xa3bf91a131fccfecc43999c9ff4612a25a572859", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions
    {"nonce": "0xa3bf91a131fccfecc43999c9ff4612a25a572859", "min": 14887}
    found: 14887
- [ok] no-proxy: no EIP-1967 implementation is set
    {"storage": "0x9942e9b206184786cbe84812702d6350edac061d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9942e9b206184786cbe84812702d6350edac061d"], "is": "0"}
    found: 0
