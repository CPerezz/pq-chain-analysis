# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its ETH once two owners move to real code

Contract: unnamed 0xfa53fd95cc839363e8aacbd205ce39509be0ef0f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xfa53fd95cc839363e8aacbd205ce39509be0ef0f#code)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.0005 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xfa53fd95cc839363e8aacbd205ce39509be0ef0f#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

# Sentences of What happens

- what-1: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner.  (checks: thr, owners, order, ecrec, executor, dispatch)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.0005 ETH is locked.  (checks: ecrec, order, no1271a, no1271b, thr, bal)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- justification: checks thr, order, ecrec, c0, c1, c2
- action: checks thr, owners, bal, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher's eleven functions; none sets owners or the threshold
    {"bytecode": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "has": "806342cde4e8146101855780639e4e73181461019a578063a0ab9653146101af578063a0e67e2b1461040c578063affed0e014610471578063ba9a91a5146104865761009c565b806304622c2e146100d85780631279991b146100ff5780631ed23c8c146101145780632f54bf6e146101295780633644e5151461017057"}
    found: present in 2,532 bytes
- [ok] executor: execute compares msg.sender only with the executor argument (or accepts a zero executor)
    {"bytecode": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "has": "600160a01b03821633148061059457506001600160a01b038216155b61059d57600080fd"}
    found: present in 2,532 bytes
- [ok] ecrec: each signature is recovered by a STATICCALL forwarding all remaining gas
    {"bytecode": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "has": "6020604051602081039080840390855afa15"}
    found: present in 2,532 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
    {"bytecode": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "has": "826001600160a01b0316816001600160a01b031611801561074657506001600160a01b03811660009081526002602052604090205460ff165b61074f57600080fd"}
    found: present in 2,532 bytes
- [ok] thr: two owner signatures are needed
    {"call": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] owners: the wallet has three owners
    {"call": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "fn": "getOwners()(address[])", "is": ["0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4", "0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4", "0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1"]}
    found: ('0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4', '0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4', '0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1')
- [ok] bal: the wallet holds 0.0005 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfa53fd95cc839363e8aacbd205ce39509be0ef0f"], "is": "500000000000000"}
    found: 500000000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "has": "1626ba7e", "absent": true}
    found: absent in 2,532 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xfa53fd95cc839363e8aacbd205ce39509be0ef0f", "has": "20c13b0b", "absent": true}
    found: absent in 2,532 bytes
- [ok] c0: owner 1 has no code
    {"code": "0x354bf419e0b910cb0e79e55c097bf9d41b0b88d4", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x4c9950b2cdf6c462f305a8758a7582d92afbfdf4", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0x91e6adeb41f1dcc5330ba19c34d4a632cddc45c1", "is": "empty"}
    found: empty, 0 bytes
