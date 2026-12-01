# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Wallet with eight fixed ECDSA signers: forging four of their keys moves its ETH

Contract: unnamed 0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e
Found by: eip-8151-impact · A wallet controlled by owner keys in today's scheme; a quantum computer could forge an owner's key.
Holds in ETH and priced tokens: $36,271,805, whose funds not established (this address)
Activity: 9 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code)

Why this severity: Forging four of eight fixed signer keys moves the funds; only the signers moving the funds to a new wallet fixes it.

What happens: This wallet sends ETH or tokens to anyone once four of its eight signers sign with ECDSA; it holds 20,100 ETH. No function changes the signers or the code, so forging four signer keys takes everything. A signer that upgrades its own account stays forgeable.

What the team can do: Have four signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop using this one.

Evidence:
- [Its code](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code) recovers each signature with ECDSA; exactly four must come from different stored signers, and it never asks a signer's account.
- Its other [functions](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code) manage nonces and nonce-blocking authorities; none rewrites the signers.
- None of its [eight signers](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#readContract) has real code, and none has sent a transaction.

# Sentences of What happens

- what-1: This wallet sends ETH or tokens to anyone once four of its eight signers sign with ECDSA; it holds 20,100 ETH.  (checks: exact, ecrec, recmsg, match, matchmsg, twice, threshold, signers, n-signers, eth)
- what-2: No function changes the signers or the code, so forging four signer keys takes everything.  (checks: dispatch, addw, remw, authcaller)
- what-3: A signer that upgrades its own account stays forgeable.  (checks: ecrec, no1271, no1271old)

# Other parts and their checks

- evidence-1: checks exact, ecrec, match, twice, threshold, no1271, no1271old
- evidence-2: checks dispatch, addw, remw, authcaller
- evidence-3: checks signers, sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8, nn1, nn2, nn3, nn4, nn5, nn6, nn7, nn8
- justification: checks threshold, signers, match, exact, addw, remw, dispatch
- action: checks threshold, exact, signers
- pattern PQ-12, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] signers: the wallet's stored signer list has eight addresses
    {"call": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "fn": "getSigners()(address[])", "is": ["0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f", "0xc6108297b1f8e48afcd1bf72f3ca90e278097617", "0x9d526d948f3ccd4af716485cc2806d5062466e61", "0x5032281fee2bbf5c1422f75cd726135aff468f23", "0x28b8221798bc0db33555cfc6c31aa7c3ee5a698c", "0x031fbe1a0e4dc88e1bf797355293fb217d0ff111", "0x14da72f479481e9548078800623884ce45436ed9", "0x3a4f9ec5748f095792489a65c5ddd33a3c141c18"]}
    found: ('0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f', '0xc6108297b1f8e48afcd1bf72f3ca90e278097617', '0x9d526d948f3ccd4af716485cc2806d5062466e61', '0x5032281fee2bbf5c1422f75cd726135aff468f23', '0x28b8221798bc
- [ok] n-signers: the signer array at slot 1 has eight entries
    {"storage": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "slot": 1, "is": 8}
    found: 0x0000000000000000000000000000000000000000000000000000000000000008
- [ok] threshold: the threshold is four
    {"call": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "fn": "THRESHOLD()(uint256)", "is": 4}
    found: 4
- [ok] dispatch: the dispatcher has exactly eight selectors; empty calldata logs a deposit, anything else reverts
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "60806040526004361061007e575f3560e01c8063785ffb371161004d578063785ffb371461018b57806392e2d31b146101b557806394cf795e146101dd578063f54b5f6a14610207576100d3565b80631fcf5799146100d7578063248876ef146100ff5780633bb4d99e146101275780635d00bb121461014f576100d3565b366100d3573373ffffffffffffffffffffffffffffffffffffffff167fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c346040516100c99190612207565b60405180910390a2005b5f5ffd"}
    found: present in 15,967 bytes
- [ok] exact: the transfer requires the number of signatures to equal the immutable threshold 4
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "7f000000000000000000000000000000000000000000000000000000000000000460ff168282905014"}
    found: present in 15,967 bytes
- [ok] ecrec: each signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "5b5f6001888888886040515f81526020016040526040516121679493929190613de6565b6020604051602081039080840390855afa"}
    found: present in 15,967 bytes
- [ok] recmsg: revert text 'Could not recover signer for signature at index'
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "436f756c64206e6f74207265636f766572207369676e657220666f7220736967"}
    found: present in 15,967 bytes
- [ok] match: the recovered address is compared with each entry of the signer array at slot 1
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "5b6001805490508160ff161015611177578273ffffffffffffffffffffffffffffffffffffffff1660018260ff1681548110611089576110886127d4565b5b905f5260205f20015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff160361116457"}
    found: present in 15,967 bytes
- [ok] matchmsg: revert text ' was not valid': a recovered address not in the list reverts
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "20776173206e6f742076616c6964"}
    found: present in 15,967 bytes
- [ok] twice: revert text ' signed twice': the same signer cannot count twice
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "207369676e6564207477696365"}
    found: present in 15,967 bytes
- [ok] authcaller: the one caller comparison walks the authority array at slot 3, not the signer list
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "5b5f5f90505f5f90505b6003805490508160ff161015610f4c573373ffffffffffffffffffffffffffffffffffffffff16"}
    found: present in 15,967 bytes
- [ok] no1271: the ERC-1271 isValidSignature(bytes32,bytes) selector is not in the code
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "1626ba7e", "absent": true}
    found: absent in 15,967 bytes
- [ok] no1271old: the legacy isValidSignature(bytes,bytes) selector is not in the code
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "20c13b0b", "absent": true}
    found: absent in 15,967 bytes
- [ok] addw: adding an authority pushes onto the array at slot 3, not the signer list
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "60038590806001815401808255"}
    found: present in 15,967 bytes
- [ok] remw: removing an authority works on the array at slot 3, not the signer list
    {"bytecode": "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e", "has": "5b6003600160038054"}
    found: present in 15,967 bytes
- [ok] eth: the wallet holds 20,100.0109 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e"], "is": "20100010900000000000000"}
    found: 20100010900000000000000
- [ok] dep: a multisig transaction in block 26,385,048 whose execution sent 10,000 ETH to this wallet
    {"tx": "0xff50847b47ba7dd7e8996a6a0c79583047673e17c931bb3b3d643ae37c7263d9", "to": "0x3262f13a39efaca789ae58390441c9ed76bc658a", "ok": true}
    found: block 26,385,048, to 0x3262f13a39efaca789ae58390441c9ed76bc658a, succeeded
- [ok] sig1: signer 1 has no code
    {"code": "0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn1: signer 1 has sent no transaction
    {"nonce": "0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f", "is": 0}
    found: 0
- [ok] sig2: signer 2 has no code
    {"code": "0xc6108297b1f8e48afcd1bf72f3ca90e278097617", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn2: signer 2 has sent no transaction
    {"nonce": "0xc6108297b1f8e48afcd1bf72f3ca90e278097617", "is": 0}
    found: 0
- [ok] sig3: signer 3 has no code
    {"code": "0x9d526d948f3ccd4af716485cc2806d5062466e61", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn3: signer 3 has sent no transaction
    {"nonce": "0x9d526d948f3ccd4af716485cc2806d5062466e61", "is": 0}
    found: 0
- [ok] sig4: signer 4 has no code
    {"code": "0x5032281fee2bbf5c1422f75cd726135aff468f23", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn4: signer 4 has sent no transaction
    {"nonce": "0x5032281fee2bbf5c1422f75cd726135aff468f23", "is": 0}
    found: 0
- [ok] sig5: signer 5 has no code
    {"code": "0x28b8221798bc0db33555cfc6c31aa7c3ee5a698c", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn5: signer 5 has sent no transaction
    {"nonce": "0x28b8221798bc0db33555cfc6c31aa7c3ee5a698c", "is": 0}
    found: 0
- [ok] sig6: signer 6 has no code
    {"code": "0x031fbe1a0e4dc88e1bf797355293fb217d0ff111", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn6: signer 6 has sent no transaction
    {"nonce": "0x031fbe1a0e4dc88e1bf797355293fb217d0ff111", "is": 0}
    found: 0
- [ok] sig7: signer 7 has no code
    {"code": "0x14da72f479481e9548078800623884ce45436ed9", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn7: signer 7 has sent no transaction
    {"nonce": "0x14da72f479481e9548078800623884ce45436ed9", "is": 0}
    found: 0
- [ok] sig8: signer 8 has no code
    {"code": "0x3a4f9ec5748f095792489a65c5ddd33a3c141c18", "is": "empty"}
    found: empty, 0 bytes
- [ok] nn8: signer 8 has sent no transaction
    {"nonce": "0x3a4f9ec5748f095792489a65c5ddd33a3c141c18", "is": 0}
    found: 0
