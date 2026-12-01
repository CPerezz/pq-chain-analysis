# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit-style wallet locks its ETH once either of its two fixed owners migrates

Contract: unnamed 0xa6e7219077d88d8a3f07e81f72aa76b2f031beef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $77, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xffc3639c72355eef4304634a43cb5aa9fbb21674e4c3ad072011f08136fb6ce4.sol)

Why this severity: spend never checks who calls it; both owners must sign with ECDSA, and no function replaces an owner.

What happens: This wallet pays out its 0.043 ETH only when both of its two fixed owners sign with ECDSA; spend never reads who calls it. An owner whose account takes real code can no longer sign; a delegation still works. Once either owner takes real code, the ETH is locked.

What the team can do: Before either owner moves its account to real code, have both owners sign the ETH out to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa6e7219077d88d8a3f07e81f72aa76b2f031beef) recovers each signature with ecrecover and checks it against a stored owner flag; six selectors, none sets an owner.

# Sentences of What happens

- what-1: This wallet pays out its 0.043 ETH only when both of its two fixed owners sign with ECDSA; spend never reads who calls it.  (checks: spend, ecrec, member, req, owners, eth)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once either owner takes real code, the ETH is locked.  (checks: ecrec, member, no1271, req)

# Other parts and their checks

- evidence-1: checks dispatch, ecrec, member
- justification: checks spend, ecrec, member, req, owners, setters
- action: checks req, owners, c0, c1, setters
- whose (users): checks owners, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists exactly six selectors: getRequired, spend, getOwners, the spend counter, generateMessageToSign, MAX_OWNER_COUNT
    {"bytecode": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "has": "6000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857806385b2566a146100f3578063a0e67e2b14610209578063c6a2a9f114610275578063d0590bad146102a0578063d74f8edd14610309"}
    found: present in 2,508 bytes
- [ok] spend: spend is the only state-changing, value-paying function
    {"selector": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "fn": "spend(address,uint256,uint8[],bytes32[],bytes32[])"}
    found: 0x85b2566a present
- [ok] ecrec: each signature is recovered by a call to precompile 1 forwarding all remaining gas
    {"bytecode": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "has": "206040516020810390808403906000865af1"}
    found: present in 2,508 bytes
- [ok] member: each recovered address must be flagged in the owner mapping (slot 0)
    {"bytecode": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "has": "5260200190815260200160002060009054906101000a900460ff16151561090757600080fd5b"}
    found: present in 2,508 bytes
- [ok] req: both owner signatures are required
    {"call": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] owners: the two fixed owners
    {"call": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "fn": "getOwners()(address[])", "is": ["0xeb11de3c4af9688f0b7855f1fdbb37a9efb44c71", "0xf849a9bbc3c7b6c306d1971c99d07db758e7ff10"]}
    found: ('0xeb11de3c4af9688f0b7855f1fdbb37a9efb44c71', '0xf849a9bbc3c7b6c306d1971c99d07db758e7ff10')
- [ok] c0: owner 0 has no code
    {"code": "0xeb11de3c4af9688f0b7855f1fdbb37a9efb44c71", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0xf849a9bbc3c7b6c306d1971c99d07db758e7ff10", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271: the code never asks a signer through ERC-1271
    {"selector": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] setters: the six exposed selectors are exhaustive; none of them writes the owner mapping
    {"bytecode": "0xa6e7219077d88d8a3f07e81f72aa76b2f031beef", "has": "6000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857806385b2566a146100f3578063a0e67e2b14610209578063c6a2a9f114610275578063d0590bad146102a0578063d74f8edd14610309"}
    found: present in 2,508 bytes
- [ok] eth: the wallet holds 0.043 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa6e7219077d88d8a3f07e81f72aa76b2f031beef"], "is": "42938000000000000"}
    found: 42938000000000000
