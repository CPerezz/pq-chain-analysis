# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Single-owner wallet locks once its one owner moves to real code

Contract: unnamed 0x0f409ef5f9211576c244667a2c5d24580e4561af
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x27eddce0c3138568829b7637322203bf38132f06927be23a2c17bd6d86f26516.sol)

Why this severity: Breaks only if the owner moves its account to real code; before that it can sign the funds out itself.

What happens: This wallet runs a call only when its one fixed owner signs with ECDSA; no function can ever change that owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Its owner is a live key that has sent 466 transactions.

What the team can do: Before moving its account to real code, the owner should sign a transfer of any funds to an account whose key can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x0f409ef5f9211576c244667a2c5d24580e4561af#code) recovers a signature with ecrecover and checks it against a stored owner mapping.
- [A signed execute](https://etherscan.io/tx/0x37b4d26dad3fa2c13d86234b1f0caffa29b5353cce2f42e7dc856ab20a09aa3d) succeeded, recovering this wallet's owner.

# Sentences of What happens

- what-1: This wallet runs a call only when its one fixed owner signs with ECDSA; no function can ever change that owner.  (checks: dispatch, ecrec, isown, owner, nowrite)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Its owner is a live key that has sent 466 transactions.  (checks: owner, nonce)

# Other parts and their checks

- evidence-1: checks ecrec, isown
- evidence-2: checks tx
- justification: checks dispatch, ecrec, isown, owner, nowrite, no1271a, no1271b, code
- action: checks owner, code
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets the owner
    {"bytecode": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "has": "60806040526004361061003f5760003560e01c806342cde4e814610041578063a0ab96531461006c578063aa5df9e214610345578063affed0e0146103c0575b"}
    found: present in 1,988 bytes
- [ok] ecrec: a signature is recovered by a call to the precompile forwarding all remaining gas
    {"bytecode": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "has": "20604051602081039080840390855afa1580156106"}
    found: present in 1,988 bytes
- [ok] isown: the owner mapping (slot 2, keyed by the owner's address) reads true
    {"storage": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "slot": "0x978053680be99ceb1d74b865015d7160c730faf5621f7edaeb9bb295654d0197", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] owner: the owners array (slot 3, one entry) holds this address
    {"storage": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b", "is": "0x000000000000000000000000b55f7af6e2e85d9515d6455d5e02b5290dd2c67c"}
    found: 0x000000000000000000000000b55f7af6e2e85d9515d6455d5e02b5290dd2c67c
- [ok] nowrite: the only SSTORE in the runtime writes the nonce slot (0); the owner mapping and array are never written in the runtime
    {"bytecode": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "has": "50600160005401600081905550"}
    found: present in 1,988 bytes
- [ok] no1271a: the code never asks the owner through ERC-1271
    {"bytecode": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "has": "1626ba7e", "absent": true}
    found: absent in 1,988 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "has": "20c13b0b", "absent": true}
    found: absent in 1,988 bytes
- [ok] code: the owner has no code
    {"code": "0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce: the owner is a live EOA
    {"nonce": "0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c", "min": 466}
    found: 466
- [ok] tx: a signed execute on this wallet succeeded
    {"tx": "0x37b4d26dad3fa2c13d86234b1f0caffa29b5353cce2f42e7dc856ab20a09aa3d", "to": "0x0f409ef5f9211576c244667a2c5d24580e4561af", "ok": true}
    found: block 7,766,987, to 0x0f409ef5f9211576c244667a2c5d24580e4561af, succeeded
