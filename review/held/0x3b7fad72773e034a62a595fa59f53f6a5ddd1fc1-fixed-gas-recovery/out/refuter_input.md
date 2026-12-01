# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
This wallet's signed calls fail under EIP-8151; a direct owner call still works

Contract: unnamed 0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code)

Why this severity: No update path, but an owner keeps the same act by calling the wallet directly, which skips every signature check.

What happens: This wallet runs a call for its owners, either when an owner calls it or on owner signatures checked with a fixed 3,000 gas. Under EIP-8151 every signed call reverts; with the threshold at 1, an owner's own call still works. It has never run a call and holds 10 million wei.

What the team can do: Execute from an owner's account by calling the wallet directly; calls carrying owner signatures revert once EIP-8151 is live.

Evidence:
- [Bytecode](https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code) calls the precompile with a fixed 3,000 gas and reverts unless a new, higher address comes back.
- [Bytecode](https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code) skips all signature checks when the caller's stored weight reaches the threshold, which is 1.

# Sentences of What happens

- what-1: This wallet runs a call for its owners, either when an owner calls it or on owner signatures checked with a fixed 3,000 gas.  (checks: fixed-gas, direct, exec)
- what-2: Under EIP-8151 every signed call reverts; with the threshold at 1, an owner's own call still works.  (checks: fixed-gas, revert, direct, threshold, eip)
- what-3: It has never run a call and holds 10 million wei.  (checks: counter, balance)

# Other parts and their checks

- evidence-1: checks fixed-gas, revert
- evidence-2: checks direct, exec, threshold
- justification: checks fixed-gas, direct, exec, threshold, no-proxy, noupgrade
- action: checks direct, exec, threshold, fixed-gas, revert
- pattern PQ-14, severity LOW, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] fixed-gas: the call to precompile 0x01 gets a constant 3,000 gas and its success flag is dropped
    {"bytecode": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "has": "6001610bb8f150"}
    found: present in 249 bytes
- [ok] revert: the word at 0x60 must be above the previous signer and differ from the caller, else the call reverts
    {"bytecode": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "has": "60605182811115813314171560c0578889fd"}
    found: present in 249 bytes
- [ok] direct: the weight counter starts at the caller's weight; the loop is skipped once it reaches the stored threshold
    {"bytecode": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "has": "33545b305481101560d557"}
    found: present in 249 bytes
- [ok] exec: the loop's exit at 0xd5 is a JUMPDEST that increments the nonce and runs the call by DELEGATECALL
    {"bytecode": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "has": "5b505050508160010184558384848360e05161010051f4"}
    found: present in 249 bytes
- [ok] threshold: the threshold is 1
    {"storage": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "slot": "0x0000000000000000000000003b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] counter: the nonce, incremented on every execution, is 0: the wallet never ran a call
    {"storage": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] balance: the wallet holds 10,000,000 wei
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1"], "is": 10000000}
    found: 10000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] noupgrade: the code has no upgrade function
    {"selector": "0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [skip] eip: EIP-8151 at the study's pinned commit: a successful recovery costs 3,200 gas (warm) or 6,100 (cold)
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
