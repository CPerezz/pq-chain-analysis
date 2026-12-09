# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Multisig owners must be replaced before their accounts move to real code

Contract: unnamed 0x6596e330566ad25284684ae6e2d6006f215fd315
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,290, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x6596e330566ad25284684ae6e2d6006f215fd315#code)

Why this severity: Payouts need three owner ECDSA signatures; the admin can replace an owner whose account takes real code.

What happens: This multisig pays out when three of its five owners sign with ECDSA, and it asks no signer through ERC-1271. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. The admin can add and remove owners.

What the team can do: Replace an owner with the admin's owner functions before that owner moves its account to real code.

Evidence:
- The [contract's bytecode](https://etherscan.io/address/0x6596e330566ad25284684ae6e2d6006f215fd315#code) checks owner signatures with ECDSA and lets only its admin add or remove owners.
- A [signed payout](https://etherscan.io/tx/0x61de10fe6af54964b801f3f4ba491c3aa0247c90c2bff34406cda982820d73ec) succeeded through the signed function.

# Sentences of What happens

- what-1: This multisig pays out when three of its five owners sign with ECDSA, and it asks no signer through ERC-1271.  (checks: ecdsa, required, owners, no1271, paytx)
- what-2: An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. The admin can add and remove owners.  (checks: ecdsa, add, remove, adminstr, admin)

# Other parts and their checks

- evidence-1: checks ecdsa, add, remove, adminstr
- evidence-2: checks paytx, paysel
- justification: checks ecdsa, required, add, remove, adminstr
- action: checks add, remove, adminstr, admin, adminnonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] ecdsa: the code carries OpenZeppelin's ECDSA recovery
    {"bytecode": "0x6596e330566ad25284684ae6e2d6006f215fd315", "has": "45434453413a20696e76616c6964207369676e6174757265206c656e677468"}
    found: present in 15,882 bytes
- [ok] sigs: signatures that do not come from owners are refused
    {"bytecode": "0x6596e330566ad25284684ae6e2d6006f215fd315", "has": "696e76616c6964207369676e617475726573"}
    found: present in 15,882 bytes
- [ok] no1271: no ERC-1271 path
    {"selector": "0x6596e330566ad25284684ae6e2d6006f215fd315", "absent": true, "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e absent
- [ok] required: three signatures are required
    {"call": "0x6596e330566ad25284684ae6e2d6006f215fd315", "fn": "getRequired()(uint256)", "is": "3"}
    found: 3
- [ok] owners: five owners at the block
    {"call": "0x6596e330566ad25284684ae6e2d6006f215fd315", "fn": "getOwners()(address[])", "is": ["0x92f003be2457143c6909d33bc1698f087660c88d", "0xe9e6c151fe5d606a6d2bd07eff853eb0d787794f", "0x0721d3814d0d89ef65a3a1793f3a83f500a27de1", "0xfbfd50797833504b0661c58fae79a73c2f1df23d", "0x081115240be096c54b5b4e2d729537e5d6044d3f"]}
    found: ('0x92f003be2457143c6909d33bc1698f087660c88d', '0xe9e6c151fe5d606a6d2bd07eff853eb0d787794f', '0x0721d3814d0d89ef65a3a1793f3a83f500a27de1', '0xfbfd50797833504b0661c58fae79a73c2f1df23d', '0x081115240be0
- [ok] add: an addOwner function exists
    {"selector": "0x6596e330566ad25284684ae6e2d6006f215fd315", "fn": "addOwner(address)"}
    found: 0x7065cb48 present
- [ok] remove: a removeOwner function exists
    {"selector": "0x6596e330566ad25284684ae6e2d6006f215fd315", "fn": "removeOwner(address)"}
    found: 0x173825d9 present
- [ok] adminstr: owner changes are gated on the adminer
    {"bytecode": "0x6596e330566ad25284684ae6e2d6006f215fd315", "has": "63616c6c6572206973206e6f74207468652061646d696e6572"}
    found: present in 15,882 bytes
- [ok] admin: the admin is this address
    {"call": "0x6596e330566ad25284684ae6e2d6006f215fd315", "fn": "adminer()(address)", "is": "0x5085DB9fA11BdC21266353cb9345A796F5510bd7"}
    found: 0x5085db9fa11bdc21266353cb9345a796f5510bd7
- [ok] adminnonce: the admin is a plain account, presumed live
    {"code": "0x5085db9fa11bdc21266353cb9345a796f5510bd7", "is": "empty"}
    found: empty, 0 bytes
- [ok] paysel: the signed function 0x3d4c09c6 is in the code
    {"bytecode": "0x6596e330566ad25284684ae6e2d6006f215fd315", "has": "633d4c09c6"}
    found: present in 15,882 bytes
- [ok] paytx: a signed call to this contract succeeded
    {"tx": "0x61de10fe6af54964b801f3f4ba491c3aa0247c90c2bff34406cda982820d73ec", "to": "0x6596e330566ad25284684ae6e2d6006f215fd315", "ok": true}
    found: block 15,196,500, to 0x6596e330566ad25284684ae6e2d6006f215fd315, succeeded
