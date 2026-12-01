# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Custodian’s fixed 2-of-3 signer set has no way to replace a migrated signer

Contract: unnamed 0x9f42a800c80c18646a9e9e475e6451196e16888e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 33 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x8d063c670c8bbb934e7275ad68627a24357d7bcc409365b52ac404499a3dd90c.sol)

Why this severity: Two of three signers recover a valid signature in completeUnlock; the set has no setter, ever.

What happens: completeUnlock recovers two ECDSA signatures and checks each against a set of three signers fixed at construction, with no setter. It stays live after one signer moves to real code, but locks once two of the three have real code; an EIP-7702 delegation still signs.

What the team can do: Move the vault funds to a custodian with a replaceable signer set before two of the three signers take real code.

Evidence:
- A [real completeUnlock call](https://etherscan.io/tx/0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6) fails once a signer's account has real code, and still succeeds with a delegation.
- The [custodian releases the vault](https://etherscan.io/address/0xd69b0089d9ca950640f5dc9931a41a5965f00303), which holds 10,547 ETH.
- [signerSet(address)](https://etherscan.io/address/0x9f42a800c80c18646a9e9e475e6451196e16888e#code) is a view; no function writes it.

# Sentences of What happens

- what-1: completeUnlock recovers two ECDSA signatures and checks each against a set of three signers fixed at construction, with no setter.  (checks: recoverfail, signerset, dispatch)
- what-2: It stays live after one signer moves to real code, but locks once two of the three have real code; an EIP-7702 delegation still signs.  (checks: recoverfail, recoverdeleg)

# Other parts and their checks

- evidence-1: checks recoverfail, recoverdeleg
- evidence-2: checks vaultcust, vaultbal
- evidence-3: checks signerset, dispatch
- justification: checks signerset, dispatch
- action: checks signerset
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level executed

# The author's checks, as run

- [ok] dispatch: the full dispatcher: eleven selectors, none a signer setter
    {"bytecode": "0x9f42a800c80c18646a9e9e475e6451196e16888e", "has": "6080604052600436106100955763ffffffff60e060020a6000350416631d972d41811461009a5780633b3d5b88146100cf5780635badbe4c146101015780639c36e14114610128578063a5ee79d31461013d578063a706a2e214610157578063c6dbdf6114610182578063c8ccaebc146101b3578063d4ecba4f146101c8578063da4b667214610226578063ea21d12d14610254575b"}
    found: present in 3,490 bytes
- [ok] signerset: a signer stored at construction is still in the set today
    {"call": "0x9f42a800c80c18646a9e9e475e6451196e16888e", "fn": "signerSet(address)(bool)", "args": ["0x7f669bfc0e8e58d7725428974e5d96d1aee59969"], "is": true}
    found: True
- [ok] recoverfail: the real completeUnlock call fails when a signer's account has real code
    {"replay": "0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] recoverdeleg: the same call still succeeds when the signer holds an EIP-7702 delegation
    {"replay": "0x0d667b2e4db07f70321113bed69608e6ab8035686f626bf80a0403add67f38f6", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] vaultcust: the vault names this contract as its sole custodian
    {"call": "0xd69b0089d9ca950640f5dc9931a41a5965f00303", "fn": "custodian()(address)", "is": "0x9f42a800c80c18646a9e9e475e6451196e16888e"}
    found: 0x9f42a800c80c18646a9e9e475e6451196e16888e
- [ok] vaultbal: the vault holds 10,547.4 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd69b0089d9ca950640f5dc9931a41a5965f00303"], "is": "10547439379024408991564"}
    found: 10547439379024408991564
