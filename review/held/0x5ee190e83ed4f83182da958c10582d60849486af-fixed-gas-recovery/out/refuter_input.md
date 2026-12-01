# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A 1,168-copy wallet's two-signature payout fails for good under EIP-8151

Contract: unnamed 0x5ee190e83ed4f83182da958c10582d60849486af
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $9, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x08b417379dea69621e151474a028a33ed19219a26491e1387695cf7e130d59e1.sol)

Why this severity: The STATICCALL to the precompile gets a fixed 3,072 gas; no proxy or upgrade path exists.

What happens: A copy of a 1,168-wallet family: an owner and a privileged co-signer must each sign a payout. Both go through a STATICCALL given a fixed 3,072 gas, so every recovery fails and no payout runs. The owner setters run only through that same gated call, so a key cannot be rotated either.

What the team can do: Sign a transfer of the 0.005 ETH to a new wallet before EIP-8151 activates; this code has no upgrade path.

Evidence:
- [Runtime bytecode](https://etherscan.io/address/0x5ee190e83ed4f83182da958c10582d60849486af#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL.
- [0x9d55b53f](https://etherscan.io/address/0x5ee190e83ed4f83182da958c10582d60849486af#code) checks one recovered address against any owner flag and a second against flag 3, then calls the signed destination.

# Sentences of What happens

- what-1: A copy of a 1,168-wallet family: an owner and a privileged co-signer must each sign a payout.  (checks: dispatch, owner-check, priv-check)
- what-2: Both go through a STATICCALL given a fixed 3,072 gas, so every recovery fails and no payout runs.  (checks: gas, execute)
- what-3: The owner setters run only through that same gated call, so a key cannot be rotated either.  (checks: addowner, rmowner, selfcall)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks owner-check, priv-check, execute
- justification: checks gas, no-proxy
- action: checks o1, o2, c1, c2, bal
- whose (users): checks o1, o2, bal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] gas: the precompile is called with a fixed 3,072 gas
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "6001610c00fa"}
    found: present in 1,041 bytes
- [ok] dispatch: the dispatcher lists the two payouts, three owner setters and two getters
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb8114610098"}
    found: present in 1,041 bytes
- [ok] owner-check: the first recovered signer's storage flag must be non-zero
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "805415811517"}
    found: present in 1,041 bytes
- [ok] priv-check: the second recovered signer's storage flag must equal 3
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "90506003815414158115"}
    found: present in 1,041 bytes
- [ok] execute: after both recoveries, the call's destination and calldata come from the signed message, forwarding all remaining gas
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "6024356044356000808a61010684865af1"}
    found: present in 1,041 bytes
- [ok] addowner: adding an owner requires the slot to be empty and the caller to be this contract
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "600435600081541415303314151715"}
    found: present in 1,041 bytes
- [ok] rmowner: removing an owner requires the flag to be 1 and the caller to be this contract
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "600435600181541415303314151715"}
    found: present in 1,041 bytes
- [ok] selfcall: the call's destination is CALLDATALOAD(0x24), not a hardcoded address, so it can be set to this contract itself
    {"bytecode": "0x5ee190e83ed4f83182da958c10582d60849486af", "has": "6024356044356000808a"}
    found: present in 1,041 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x5ee190e83ed4f83182da958c10582d60849486af", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] o1: 0xbb387ebb… is a stored key
    {"storage": "0x5ee190e83ed4f83182da958c10582d60849486af", "slot": "0x000000000000000000000000bb387ebbae5bcd99093351e8a353d486b0d56896", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] o2: 0x9597b7bb… is a stored key
    {"storage": "0x5ee190e83ed4f83182da958c10582d60849486af", "slot": "0x0000000000000000000000009597b7bbb1ec8f735226c2dd7da46aad5a556303", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] c1: key 1 has no code
    {"code": "0xbb387ebbae5bcd99093351e8a353d486b0d56896", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: key 2 has no code
    {"code": "0x9597b7bbb1ec8f735226c2dd7da46aad5a556303", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 0.005 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5ee190e83ed4f83182da958c10582d60849486af"], "is": "5000000000000000"}
    found: 5000000000000000
