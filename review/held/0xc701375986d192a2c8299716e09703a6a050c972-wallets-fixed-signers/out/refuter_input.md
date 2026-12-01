# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with three fixed owners locks its ETH if two move to real code

Contract: unnamed 0xc701375986d192a2c8299716e09703a6a050c972
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $523, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x5867ffbfe6fd6a695cd7761624e5ce8440821a68f048f6ba78835b432ebab2a9.sol)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out when two of its three fixed owners sign with ECDSA; an executor argument only restricts who relays the call. An owner whose account takes real code can no longer sign; a delegation still works. Once two take real code, the 0.29 ETH locks.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xc701375986d192a2c8299716e09703a6a050c972) recovers each signature with ecrecover, requires owners in increasing order, two of three.

# Sentences of What happens

- what-1: This wallet pays out when two of its three fixed owners sign with ECDSA; an executor argument only restricts who relays the call.  (checks: ecrec, order, executor, thr)
- what-2: An owner whose account takes real code can no longer sign; a delegation still works. Once two take real code, the 0.29 ETH locks.  (checks: ecrec, order, no1271a, no1271b, thr, eth)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- justification: checks thr, order, owners, o0, o1, o2, setter
- action: checks thr, o0, o1, o2, c0, c1, c2, setter
- whose (users): checks thr, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] ecrec: each signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
    {"bytecode": "0xc701375986d192a2c8299716e09703a6a050c972", "has": "20604051602081039080840390855afa158015"}
    found: present in 1,552 bytes
- [ok] executor: execute compares msg.sender only with the executor argument (or accepts a zero executor)
    {"bytecode": "0xc701375986d192a2c8299716e09703a6a050c972", "has": "0160a060020a0382163314806103925750600160a060020a038216155b151561039d57600080fd5b"}
    found: present in 1,552 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged as an owner
    {"bytecode": "0xc701375986d192a2c8299716e09703a6a050c972", "has": "600160a060020a031681600160a060020a031611801561056d5750600160a060020a03811660009081526002602052604090205460ff165b151561057857600080fd5b"}
    found: present in 1,552 bytes
- [ok] setter: execute is the dispatcher's only state-changing function; it only increments the nonce
    {"selector": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)"}
    found: 0xa0ab9653 present
- [ok] thr: two owner signatures are needed
    {"call": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] owners: there is no fourth owner: the wallet has three
    {"call": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "ownersArr(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] o0: owner 0 at the block
    {"call": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "ownersArr(uint256)(address)", "args": [0], "is": "0x3b66698c45b8f169e5b549a3298e1b9bc6ddfecf"}
    found: 0x3b66698c45b8f169e5b549a3298e1b9bc6ddfecf
- [ok] o1: owner 1 at the block
    {"call": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "ownersArr(uint256)(address)", "args": [1], "is": "0x5055e2e771cad9006aab97a38d973ff36a722e29"}
    found: 0x5055e2e771cad9006aab97a38d973ff36a722e29
- [ok] o2: owner 2 at the block
    {"call": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "ownersArr(uint256)(address)", "args": [2], "is": "0x707b24953da39006c98c2e2e3be355d9d57e9f9b"}
    found: 0x707b24953da39006c98c2e2e3be355d9d57e9f9b
- [ok] c0: owner 0 has no code
    {"code": "0x3b66698c45b8f169e5b549a3298e1b9bc6ddfecf", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 1 has no code
    {"code": "0x5055e2e771cad9006aab97a38d973ff36a722e29", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0x707b24953da39006c98c2e2e3be355d9d57e9f9b", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xc701375986d192a2c8299716e09703a6a050c972", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] eth: the wallet holds 0.29 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc701375986d192a2c8299716e09703a6a050c972"], "is": "290000000000000000"}
    found: 290000000000000000
