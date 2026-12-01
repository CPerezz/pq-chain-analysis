# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Operator submissions stop once that operator's account takes real code

Contract: unnamed 0xbdf5e32c9b525e7dceaada11da50037274125f16
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 190 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x56a3b867c532ff473e95fa1fec0e7a943bdd9a72cb9e411d4326394533a0a7a4.sol)

Why this severity: Each operator submits its own ECDSA-signed record; the committee follow-up call is unconfigured and currently a no-op.

What happens: A committee function lets each operator submit its own ECDSA-signed record through a delegate contract, checked against the operator list. An operator moving to real code stops submitting; a 7702 delegation still recovers. The committee follow-up call is unconfigured, a no-op today.

What the team can do: (left empty)

Evidence:
- [Bytecode](https://etherscan.io/address/0xbdf5e32c9b525e7dceaada11da50037274125f16#code): committeeThreshold and withdrawalQuorum both read 2, and operators(2) reverts: exactly two operators.
- [Bytecode](https://etherscan.io/address/0xa2a849c2f220ee41b725d8077286b807a8e74c8a#code): the delegate recovers one ECDSA signature per call, checks isOperator, and records it; no ERC-1271 call appears there.
- [Bytecode](https://etherscan.io/address/0xfdfc25e2986d7f246fddfdd641b51238c44c4658#code): a separate function already asks a signer with code through ERC-1271.

# Sentences of What happens

- what-1: A committee function lets each operator submit its own ECDSA-signed record through a delegate contract, checked against the operator list.  (checks: ecrecover, isoperator, op0, op1)
- what-2: An operator moving to real code stops submitting; a 7702 delegation still recovers. The committee follow-up call is unconfigured, a no-op today.  (checks: no1271, followupgate)

# Other parts and their checks

- evidence-1: checks threshold, quorum, op2gone
- evidence-2: checks ecrecover, no1271, isoperator
- evidence-3: checks dd1271
- justification: checks ecrecover, isoperator, recordslot, followupgate
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] threshold: two signatures are required
    {"call": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "fn": "committeeThreshold()(uint256)", "is": 2}
    found: 2
- [ok] quorum: the withdrawal quorum is also two
    {"call": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "fn": "withdrawalQuorum()(uint256)", "is": 2}
    found: 2
- [ok] op0: operator 0
    {"call": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "fn": "operators(uint256)(address)", "args": [0], "is": "0x4319530784947b96f95f78e20a25d66729da39ce"}
    found: 0x4319530784947b96f95f78e20a25d66729da39ce
- [ok] op1: operator 1
    {"call": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "fn": "operators(uint256)(address)", "args": [1], "is": "0xed3e8c32551fee5fa2f0b535889e9460327830ae"}
    found: 0xed3e8c32551fee5fa2f0b535889e9460327830ae
- [ok] op2gone: there is no third operator
    {"call": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "fn": "operators(uint256)(address)", "args": [2], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] ecrecover: the delegate reads the hash and v/r/s, then calls the ecrecover precompile (address 1)
    {"bytecode": "0xa2a849c2f220ee41b725d8077286b807a8e74c8a", "has": "6060526020600160805f825afa"}
    found: present in 3,384 bytes
- [ok] isoperator: the recovered address keys the isOperator map at slot 6 and must be set
    {"bytecode": "0xa2a849c2f220ee41b725d8077286b807a8e74c8a", "has": "825f52600660205260ff60405f205416156106eb"}
    found: present in 3,384 bytes
- [ok] recordslot: the recovered address keys a per-operator record map at slot 0x0d
    {"bytecode": "0xa2a849c2f220ee41b725d8077286b807a8e74c8a", "has": "825f52600d60205260405f2054808211156106d557505f838152600d6020526040902055"}
    found: present in 3,384 bytes
- [ok] followupgate: the follow-up step reads an address from slot 0x0f and branches on whether it is set
    {"bytecode": "0xa2a849c2f220ee41b725d8077286b807a8e74c8a", "has": "600f5491936001600160a01b03909216928315610cd257"}
    found: present in 3,384 bytes
- [ok] followupslot: the follow-up's target slot is unset at the block
    {"storage": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "slot": "0xf", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no1271: the payout's delegate never asks a signer through ERC-1271
    {"selector": "0xa2a849c2f220ee41b725d8077286b807a8e74c8a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] dd1271: a separate function checks the signer's code size and, if nonzero, calls isValidSignature instead of ecrecover
    {"bytecode": "0xfdfc25e2986d7f246fddfdd641b51238c44c4658", "has": "873b156151435750936064938a80948a9b9c9460209b9a9998630b135d3f60e11b8a525260408a52523701915afa9051630b135d3f60e11b14169056"}
    found: present in 21,883 bytes
- [ok] upgradesel: the implementation exposes an upgrade function
    {"selector": "0xfdfc25e2986d7f246fddfdd641b51238c44c4658", "fn": "upgradeToAndCall(address,bytes)"}
    found: 0x4f1ef286 present
- [ok] proxykind: the EIP-1967 implementation slot
    {"storage": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000fdfc25e2986d7f246fddfdd641b51238c44c4658"}
    found: 0x000000000000000000000000fdfc25e2986d7f246fddfdd641b51238c44c4658
- [ok] pendinggate: upgradeToAndCall requires its argument to equal the value in a pending-implementation slot
    {"bytecode": "0xfdfc25e2986d7f246fddfdd641b51238c44c4658", "has": "6019546001600160a01b03168015908115611e42575b50611e33"}
    found: present in 21,883 bytes
- [ok] pendingslot: the pending-implementation slot is unset at the block
    {"storage": "0xbdf5e32c9b525e7dceaada11da50037274125f16", "slot": "0x19", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
