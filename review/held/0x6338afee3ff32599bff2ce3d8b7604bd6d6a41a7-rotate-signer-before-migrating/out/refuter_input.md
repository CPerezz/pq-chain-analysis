# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Owner-signed actions fail once the signing owner's account takes real code

Contract: unnamed 0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 14,537 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code)

Why this severity: Signed actions stop when the signing owner moves to real code; an owner can replace that key first.

What happens: This contract runs an action signed by one of its owner keys, recovered with ECDSA and checked against its owner list with a rising nonce. Its signing owner key has signed such actions in recent transactions; if that account moves to real code, they revert. An EIP-7702 delegation keeps working.

What the team can do: Add a new owner key with addOwner and remove the old one before moving a signing owner's account to real code.

Evidence:
- In [this transaction](https://etherscan.io/tx/0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af) an owner-signed step recovers 0x33e5…9f53; with real code at that address the transaction reverts.
- The [contract's code](https://etherscan.io/address/0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7#code) is unverified; it accepts the recovered signer only if it is in the owner list, and has no ERC-1271 check.

# Sentences of What happens

- what-1: This contract runs an action signed by one of its owner keys, recovered with ECDSA and checked against its owner list with a rising nonce.  (checks: dispatch, ecrecover, recover-owner, nonce)
- what-2: Its signing owner key has signed such actions in recent transactions; if that account moves to real code, they revert. An EIP-7702 delegation keeps working.  (checks: signer-owner, signer-empty, replay-today, replay-code, replay-delegated)

# Other parts and their checks

- evidence-1: checks replay-today, replay-code, signer-owner
- evidence-2: checks recover-owner, no-1271, no-1271-legacy
- justification: checks recover-owner, replay-code, add-owner, remove-owner
- action: checks add-owner, remove-owner, signer-owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] dispatch: selector 0xe994e355 is dispatched to the signed-action handler
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "63e994e355146100f957"}
    found: present in 22,311 bytes
- [ok] ecrecover: the code calls the ECDSA recovery precompile (address 1) with all remaining gas
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "82805260015afa1561064657"}
    found: present in 22,311 bytes
- [ok] recover-owner: the signature is recovered, a failed recovery reverts, and the recovered address must be set in the owner mapping (slot 0), else NOT_OWNER
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "5b61360392916135fa916155ce565b90939193615626565b60018060a01b0382165f525f602052600160ff60405f2054161515036101e957"}
    found: present in 22,311 bytes
- [ok] nonce: the signer's nonce (slot-1 mapping) must rise, else NONCE_NOT_INCREASING
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "6001600160a01b0382165f9081526001602052604090205481111561365d576001600160a01b0382165f9081526001602052604090205590565b60405162461bcd60e51b81526020600482015260146024820152734e4f4e43455f4e4f545f494e4352454153494e47"}
    found: present in 22,311 bytes
- [ok] add-owner: addOwner requires the caller to be an owner and sets the argument in the owner mapping
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "5b335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916600117905500"}
    found: present in 22,311 bytes
- [ok] remove-owner: removeOwner requires the caller to be an owner and clears the argument in the owner mapping
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916905500"}
    found: present in 22,311 bytes
- [ok] add-owner-sel: the code has addOwner(address), selector 0x7065cb48
    {"selector": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "fn": "addOwner(address)"}
    found: 0x7065cb48 present
- [ok] signer-owner: the recovered signing key is an owner at the block
    {"call": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "fn": "checkOwner(address)(bool)", "args": ["0x33e5fbea8382a277a17e0320724c382ccf9c3f53"], "is": "true"}
    found: True
- [ok] sender-owner: the sender of the cited transaction is an owner, which can call addOwner and removeOwner
    {"call": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "fn": "checkOwner(address)(bool)", "args": ["0xe3d5e8d77dc4031013e6fa53c26164555dc273ad"], "is": "true"}
    found: True
- [ok] signer-empty: the signing key's account has no code at the block
    {"code": "0x33e5fbea8382a277a17e0320724c382ccf9c3f53", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-1271: no ERC-1271 isValidSignature selector in the code
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "1626ba7e", "absent": true}
    found: absent in 22,311 bytes
- [ok] no-1271-legacy: no legacy isValidSignature(bytes,bytes) selector in the code
    {"bytecode": "0x6338afee3ff32599bff2ce3d8b7604bd6d6a41a7", "has": "20c13b0b", "absent": true}
    found: absent in 22,311 bytes
- [ok] replay-today: the real transaction succeeds as today
    {"replay": "0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: it succeeds under EIP-8151 with nobody migrating
    {"replay": "0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: it reverts under EIP-8151 when the signer has real code
    {"replay": "0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-delegated: it succeeds when the signer holds an EIP-7702 delegation
    {"replay": "0x5332639114deb1fb207228b255a08f74d2eb509db0ff8c265e3593ee3b0b97af", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
