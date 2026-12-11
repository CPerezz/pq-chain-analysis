# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BVGS bag keys must rotate before their accounts take real code

Contract: unnamed 0x45d199cd85a607bafe25ee823188b48436c4f34c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code)

Why this severity: Breaks only if a bag key moves to real code; the bag owner and the current key can first rotate it.

What happens: This BVGS contract keeps assets in 13 bags, each with its own signing key. Withdrawing ETH needs the bag owner's call and an ECDSA signature by the bag's key. A key whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

What the team can do: Tell bag owners to rotate each bag's key with the key-rotation function before that key's account takes real code.

Evidence:
- The [contract code](https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code) recovers the signer with ECDSA and reverts with InvalidSignature unless it is the bag's stored key.
- The [contract code](https://etherscan.io/address/0x45d199cd85a607bafe25ee823188b48436c4f34c#code) has a function that stores a new key for a bag on its owner's call and its current key's signature.
- [A withdrawal from bag 1](https://etherscan.io/tx/0x23e36dad314683c19c6d18fdb8cf3e06dfb6cd29de0467759d62da2556dddaee) went through with a signature checked against the bag's key.

# Sentences of What happens

- what-1: This BVGS contract keeps assets in 13 bags, each with its own signing key.  (checks: symbol, supply, rec, keyslot, key1)
- what-2: Withdrawing ETH needs the bag owner's call and an ECDSA signature by the bag's key.  (checks: wdsel, wd, wdverify, ecrec, match)
- what-3: A key whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.  (checks: ecrec, match)

# Other parts and their checks

- evidence-1: checks ecrec, match, rec
- evidence-2: checks rotsel, rotfn, rotset
- evidence-3: checks tx, key1
- justification: checks match, rotfn, rotset
- action: checks rotsel, rotfn, rotset
- whose (users): checks owner1, admin
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] symbol: the token symbol is BVGS
    {"call": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "fn": "symbol()(string)", "is": "BVGS"}
    found: BVGS
- [ok] supply: 13 bags exist at the block
    {"call": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "fn": "totalSupply()(uint256)", "is": 13}
    found: 13
- [ok] rec: the signature check reads the bag's record from mapping slot 13 (word 0 and word 1)
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "5f868152600d6020908152604080832060018101548154"}
    found: present in 19,018 bytes
- [ok] keyslot: word 1 of bag 1's record holds its key
    {"storage": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "slot": "0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c6", "is": "0x000000000000000000000000d6ac5cdaa89e6c2dd35591aa2b452c8c1cadb135"}
    found: 0x000000000000000000000000d6ac5cdaa89e6c2dd35591aa2b452c8c1cadb135
- [ok] key1: bag 1's active key, read by its owner
    {"call": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "fn": "getActiveBvgsPublicKeyForToken(uint256)(address)", "args": [1], "from": "0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64", "is": "0xd6AC5CDAa89E6C2DD35591Aa2B452C8C1CADB135"}
    found: 0xd6ac5cdaa89e6c2dd35591aa2b452c8c1cadb135
- [ok] ecrec: the signer is recovered by a staticcall to the ecrecover precompile with all remaining gas
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 19,018 bytes
- [ok] match: the recovered signer must equal word 1 of the bag's record, else InvalidSignature
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "60018501549091506001600160a01b03808316911614612cb9576040517f8baa579f"}
    found: present in 19,018 bytes
- [ok] rotset: after a valid signature for operation 0 with a non-zero new key, the new key is written to word 1
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "866004811115612cdf57612cdf6148ab565b148015612cf457506001600160a01b03871615155b15611ade576001840180546001600160a01b03891673ffffffffffffffffffffffffffffffffffffffff19909116179055"}
    found: present in 19,018 bytes
- [ok] rotsel: selector 0xde037a13 dispatches to 0x0711
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "63de037a1314610711"}
    found: present in 19,018 bytes
- [ok] rotfn: the rotation function requires the caller to own the bag, then runs the signature check with operation 0 and the new key
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "5b3361291d85611f17565b6001600160a01b031614612944576040516330cd747160e01b815260040160405180910390fd5b5f60405180602001604052805f8152509050611c10858585855f86612b7c56"}
    found: present in 19,018 bytes
- [ok] wdsel: selector 0xd679d884 dispatches to the ETH withdrawal
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "63d679d884146106f2"}
    found: present in 19,018 bytes
- [ok] wd: the ETH withdrawal requires the caller to own the bag
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "5b6127be612b23565b336127c887611f17565b6001600160a01b0316146127ef57"}
    found: present in 19,018 bytes
- [ok] wdverify: the ETH withdrawal runs the signature check with operation 1 before it sends
    {"bytecode": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "has": "90506128388787875f600186612b7c56"}
    found: present in 19,018 bytes
- [ok] tx: an ETH withdrawal from bag 1 (selector 0xd679d884) succeeded
    {"tx": "0x23e36dad314683c19c6d18fdb8cf3e06dfb6cd29de0467759d62da2556dddaee", "to": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "ok": true}
    found: block 21,632,852, to 0x45d199cd85a607bafe25ee823188b48436c4f34c, succeeded
- [ok] owner1: bag 1 belongs to a user account
    {"call": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "fn": "ownerOf(uint256)(address)", "args": [1], "is": "0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64"}
    found: 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64
- [ok] admin: the contract owner is not the bag owner
    {"call": "0x45d199cd85a607bafe25ee823188b48436c4f34c", "fn": "owner()(address)", "is": "0x4dbd742D04BEdf0ED9ffA77b79a76FEb09241Af0"}
    found: 0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0
- [ok] keycode: bag 1's key has no code
    {"code": "0xd6ac5cdaa89e6c2dd35591aa2b452c8c1cadb135", "is": "empty"}
    found: empty, 0 bytes
