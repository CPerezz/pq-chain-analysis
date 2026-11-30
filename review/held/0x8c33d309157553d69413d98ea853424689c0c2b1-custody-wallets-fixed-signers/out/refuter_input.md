# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Multisig with fixed owners locks funds if three owners move to real code

Contract: unnamed 0x8c33d309157553d69413d98ea853424689c0c2b1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,739,334, whose funds not established (this address)
Activity: 23 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x8c33d309157553d69413d98ea853424689c0c2b1#code)

Why this severity: Breaks only if owners move their accounts to real code; three owners can first move the funds out.

What happens: This wallet runs a call only when three of its owners sign it with ECDSA. No function changes the owners or the threshold. An owner whose account takes real code stops counting; if fewer than three owners can still sign, the funds are locked. An EIP-7702 delegation keeps working.

What the team can do: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x8c33d309157553d69413d98ea853424689c0c2b1#code) recovers each signature with ECDSA and requires an owner, with three signatures.
- [A signed call in June 2023](https://etherscan.io/tx/0x9801db4c1bea500941282bd104d204aed0e8797554021bc92cd2817bf8bf5e69) succeeded; five owners it recovered have no code at the block.

# Sentences of What happens

- what-1: This wallet runs a call only when three of its owners sign it with ECDSA. No function changes the owners or the threshold.  (checks: recover, notenough, owner-check, threshold, dispatch)
- what-2: An owner whose account takes real code stops counting; if fewer than three owners can still sign, the funds are locked. An EIP-7702 delegation keeps working.  (checks: recover, owner-check, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks recover, owner-check, notenough, threshold
- evidence-2: checks exectx, own1, own2, own3, own4, own5, c1, c2, c3, c4, c5
- justification: checks recover, dispatch, threshold, exectx
- action: checks threshold, dispatch, exectx
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the code has five functions: isOwner, threshold, execute, nonces and fullNonce, then the fallback
    {"bytecode": "0x8c33d309157553d69413d98ea853424689c0c2b1", "has": "80632f54bf6e1461005a57806342cde4e8146100975780635bebe4ee146100c25780637ecebe00146100eb578063daccfbb41461012857610055565b"}
    found: present in 4,808 bytes
- [ok] recover: each signature goes to the ecrecover precompile with all remaining gas
    {"bytecode": "0x8c33d309157553d69413d98ea853424689c0c2b1", "has": "5b6020604051602081039080840390855afa1580156106de573d6000803e3d6000fd5b"}
    found: present in 4,808 bytes
- [ok] notenough: execute reverts 'not enough signatures' below the threshold
    {"bytecode": "0x8c33d309157553d69413d98ea853424689c0c2b1", "has": "6e6f7420656e6f756768207369676e617475726573"}
    found: present in 4,808 bytes
- [ok] threshold: three owner signatures are needed
    {"call": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "threshold()(uint256)", "is": 3}
    found: 3
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] exectx: a signed execute on this wallet succeeded in June 2023
    {"tx": "0x9801db4c1bea500941282bd104d204aed0e8797554021bc92cd2817bf8bf5e69", "to": "0x8c33d309157553d69413d98ea853424689c0c2b1", "ok": true}
    found: block 17,487,930, to 0x8c33d309157553d69413d98ea853424689c0c2b1, succeeded
- [ok] own1: 0x1731…01fd is an owner
    {"call": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isOwner(address)(bool)", "args": ["0x173164d6e04410ac2fb941a64e83174bfb7801fd"], "is": true}
    found: True
- [ok] own2: 0x44a7…954f is an owner
    {"call": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isOwner(address)(bool)", "args": ["0x44a7f1eb0ff6b13a98b2975fa066b74719db954f"], "is": true}
    found: True
- [ok] own3: 0xd5b8…1da2 is an owner
    {"call": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isOwner(address)(bool)", "args": ["0xd5b80d80be5182da29ab7a8bc8c754dc72b21da2"], "is": true}
    found: True
- [ok] own4: 0x4483…616d is an owner
    {"call": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isOwner(address)(bool)", "args": ["0x44839f3779c551e763ba5c46e7b3ee7e7d7a616d"], "is": true}
    found: True
- [ok] own5: 0xf514…7eb6 is an owner
    {"call": "0x8c33d309157553d69413d98ea853424689c0c2b1", "fn": "isOwner(address)(bool)", "args": ["0xf514a2a0bf2198f3f1b83f1197860ee5a64b7eb6"], "is": true}
    found: True
- [ok] c1: owner 0x1731…01fd has no code
    {"code": "0x173164d6e04410ac2fb941a64e83174bfb7801fd", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 0x44a7…954f has no code
    {"code": "0x44a7f1eb0ff6b13a98b2975fa066b74719db954f", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: owner 0xd5b8…1da2 has no code
    {"code": "0xd5b80d80be5182da29ab7a8bc8c754dc72b21da2", "is": "empty"}
    found: empty, 0 bytes
- [ok] c4: owner 0x4483…616d has no code
    {"code": "0x44839f3779c551e763ba5c46e7b3ee7e7d7a616d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c5: owner 0xf514…7eb6 has no code
    {"code": "0xf514a2a0bf2198f3f1b83f1197860ee5a64b7eb6", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-check: each recovered signer must be a stored owner, in ascending order, else the call reverts
    {"bytecode": "0x8c33d309157553d69413d98ea853424689c0c2b1", "has": "8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561076d57506000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b61077657600080fd5b"}
    found: present in 4,808 bytes
