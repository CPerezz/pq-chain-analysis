# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
RFQ pool's trades stop once its fixed quoting key takes real code

Contract: unnamed 0x6ddab021daedcfba8c4e12911b906a69da0e6795
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,252,349, the operator's own
Activity: 108,260 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3e0b76230ec33fb63b82a3db13ffbddab9a2b99e6c8618936b045e3eb9daf879.sol)

Why this severity: rfqSigner is a constant in the code with no setter function; only a new deployment can replace it.

What happens: Every trade against this pool needs a quote signed by rfqSigner, a key fixed in the code with no setter. Once that key's account takes real code, no quote recovers; an EIP-7702 delegation keeps working. The owner can still move the pool's own inventory out directly, without any signature.

What the team can do: Deploy a new pool with a fresh signer, and move the inventory there, before the rfqSigner key's account takes real code.

Evidence:
- [rfqSigner](https://etherscan.io/address/0x6ddab021daedcfba8c4e12911b906a69da0e6795#code) returns a constant address; no function sets it.
- [A real quote](https://etherscan.io/tx/0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b) passes today and under EIP-8151, but fails once rfqSigner has real code.
- [withdraw](https://etherscan.io/address/0x6ddab021daedcfba8c4e12911b906a69da0e6795#code) checks only that the caller is the owner, an unrelated key.

# Sentences of What happens

- what-1: Every trade against this pool needs a quote signed by rfqSigner, a key fixed in the code with no setter.  (checks: rfq, swapsel, nosetter1, nosetter2)
- what-2: Once that key's account takes real code, no quote recovers; an EIP-7702 delegation keeps working.  (checks: replay-code, replay-deleg)
- what-3: The owner can still move the pool's own inventory out directly, without any signature.  (checks: withdrawowner, onlyowner)

# Other parts and their checks

- evidence-1: checks rfq, nosetter1, nosetter2
- evidence-2: checks replay-today, replay-eip8151, replay-code
- evidence-3: checks withdrawowner, onlyowner
- justification: checks rfq, nosetter1, nosetter2
- action: checks rfq, nosetter1, nosetter2, signercode, signernonce
- whose (operator): checks depositowner, withdrawowner, escapeowner, onlyowner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] rfq: the fixed signer address
    {"call": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "fn": "rfqSigner()(address)", "is": "0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b"}
    found: 0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b
- [ok] swapsel: the dispatcher routes selector 0xcf6b6faa, the quote function
    {"bytecode": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "has": "8063cf6b6faa14"}
    found: present in 24,269 bytes
- [ok] nosetter1: no function sets the signer
    {"selector": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "fn": "setRfqSigner(address)", "absent": true}
    found: 0x96c24677 absent
- [ok] nosetter2: nor under this alternate name
    {"selector": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "fn": "updateRfqSigner(address)", "absent": true}
    found: 0x599bbd1c absent
- [ok] ecrec: the recovery forwards all remaining gas to the precompile (PUSH1 1, GAS, STATICCALL), not a fixed amount
    {"bytecode": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "has": "60015afa1561308f57"}
    found: present in 24,269 bytes
- [ok] onlyowner: the shared owner check compares CALLER with storage slot 0 and reverts otherwise
    {"bytecode": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "has": "6001600160a01b035f54163303614a0857565b63118cdaa7"}
    found: present in 24,269 bytes
- [ok] withdrawowner: the dispatcher routes selector 0xf3fef3a3 (withdraw) into the shared owner-only check
    {"bytecode": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "has": "8063f3fef3a314"}
    found: present in 24,269 bytes
- [ok] escapeowner: the dispatcher routes selector 0x339c3418 (escape)
    {"bytecode": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "has": "8063339c341814"}
    found: present in 24,269 bytes
- [ok] depositowner: the dispatcher routes selector 0x47e7ef24 (deposit)
    {"bytecode": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "has": "806347e7ef2414"}
    found: present in 24,269 bytes
- [ok] owner: the pool's owner
    {"call": "0x6ddab021daedcfba8c4e12911b906a69da0e6795", "fn": "owner()(address)", "is": "0x12467a66b68791f4a7ad4e360d37d16f491ce6af"}
    found: 0x12467a66b68791f4a7ad4e360d37d16f491ce6af
- [ok] ownercode: the owner is a Gnosis Safe proxy, not an EOA
    {"code": "0x12467a66b68791f4a7ad4e360d37d16f491ce6af", "is": "contract"}
    found: contract, 171 bytes
- [ok] signercode: the rfqSigner account has no code today
    {"code": "0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the rfqSigner account has never sent a transaction
    {"nonce": "0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b", "is": 0}
    found: 0
- [ok] bal: the pool holds 39.6 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6ddab021daedcfba8c4e12911b906a69da0e6795"], "is": "39622759112282848786"}
    found: 39622759112282848786
- [ok] replay-today: the real quote call succeeds today
    {"replay": "0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-eip8151: it still succeeds under plain EIP-8151, since rfqSigner has no code
    {"replay": "0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: it fails once rfqSigner's account has real code
    {"replay": "0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: it still succeeds when that account only holds an EIP-7702 delegation
    {"replay": "0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
