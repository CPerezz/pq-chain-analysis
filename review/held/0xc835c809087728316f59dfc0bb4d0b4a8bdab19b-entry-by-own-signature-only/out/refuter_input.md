# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge refuses senders whose accounts take real code

Contract: unnamed 0xc835c809087728316f59dfc0bb4d0b4a8bdab19b
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $5,064, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x975ae572a61abc67c4dc2a386ce7acd27ecae82aab433a6a8ddda753b94f8384.sol)

Why this severity: Sending needs the sender's own ECDSA signature; it stops only if the sender moves its account to real code.

What happens: This bridge is not paused; its send function requires a signature that recovers to the caller itself. Sends revert today until a new fee quote is posted for its one destination. A sender whose account takes real code can no longer send; an EIP-7702 delegation keeps working.

What the team can do: Let a sender bridge on its own call, without requiring its ECDSA signature to match it.

Evidence:
- The [send function's code](https://etherscan.io/address/0x6cc445b6f2f95d8543f42628b06310b982723898#code) reverts with InvalidSignature unless the recovered signer is the caller.

# Sentences of What happens

- what-1: This bridge is not paused; its send function requires a signature that recovers to the caller itself. Sends revert today until a new fee quote is posted for its one destination.  (checks: impl, paused, sel, self, badsig, bsc, quote56)
- what-2: A sender whose account takes real code can no longer send; an EIP-7702 delegation keeps working.  (checks: self, ec, no-1271)

# Other parts and their checks

- evidence-1: checks self, badsig
- justification: checks self, sel
- action: checks self
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] impl: the proxy runs implementation 0x6cc445b6
    {"storage": "0xc835c809087728316f59dfc0bb4d0b4a8bdab19b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000006cc445b6f2f95d8543f42628b06310b982723898"}
    found: 0x0000000000000000000000006cc445b6f2f95d8543f42628b06310b982723898
- [ok] paused: the bridge is not paused
    {"call": "0xc835c809087728316f59dfc0bb4d0b4a8bdab19b", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] sel: the implementation dispatches selector 0xb8a3cddd, the send function
    {"bytecode": "0x6cc445b6f2f95d8543f42628b06310b982723898", "has": "63b8a3cddd"}
    found: present in 24,503 bytes
- [ok] self: the recovered address is compared with the caller, jumping to the revert otherwise
    {"bytecode": "0x6cc445b6f2f95d8543f42628b06310b982723898", "has": "5b336001600160a01b0390911603611b7257"}
    found: present in 24,503 bytes
- [ok] badsig: the jump target reverts with InvalidSignature()
    {"bytecode": "0x6cc445b6f2f95d8543f42628b06310b982723898", "has": "5b604051638baa579f60e01b8152600490fd"}
    found: present in 24,503 bytes
- [ok] ec: the precompile 0x01 is called with all remaining gas
    {"bytecode": "0x6cc445b6f2f95d8543f42628b06310b982723898", "has": "60015afa"}
    found: present in 24,503 bytes
- [ok] no-1271: the ERC-1271 selector is not in the implementation
    {"bytecode": "0x6cc445b6f2f95d8543f42628b06310b982723898", "has": "1626ba7e", "absent": true}
    found: absent in 24,503 bytes
- [ok] bsc: chain 56 is a supported destination
    {"call": "0xc835c809087728316f59dfc0bb4d0b4a8bdab19b", "fn": "supportedChains(uint256)(bool)", "args": [56], "is": "true"}
    found: True
- [ok] quote56: chain 56's fee quote was posted about 166 days before the block; send needs one at most 300 s old
    {"call": "0xc835c809087728316f59dfc0bb4d0b4a8bdab19b", "data": "0x4843c6900000000000000000000000000000000000000000000000000000000000000038", "is": "0x000000000000000000000000000000000000000000000000000000006a228e5f"}
    found: 0x000000000000000000000000000000000000000000000000000000006a228e5f
