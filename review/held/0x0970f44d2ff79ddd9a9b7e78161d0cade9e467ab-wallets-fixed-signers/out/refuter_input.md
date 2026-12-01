# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit wallet locks its ETH only once all three owners take real code

Contract: unnamed 0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x9d979363b27d96bd9e6bf0ce1269e2db5181a86d0dd0fd7df25e84ed01374639.sol)

Why this severity: Breaks only once all three owners take real code; one owner's signature already suffices now.

What happens: This wallet holds 0.00066 ETH and spends only on ECDSA signatures of its three fixed owners; anyone can relay them. No owner has been active for 300 blocks, so one signature suffices now; it locks once all three take real code, paid by a 2,300-gas transfer.

What the team can do: Before all three owners take real code, spend the ETH to an address that accepts a plain 2,300-gas transfer, like an EOA.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab#code) recovers each signature with the ecrecover precompile and accepts only the three owners fixed at deployment.
- [A past signed spend](https://etherscan.io/tx/0x1f0975529f11804858f3120f990fb022ce69c3d58c495db33e2edfbe5c05b93e) recovered one of the three stored owners.

# Sentences of What happens

- what-1: This wallet holds 0.00066 ETH and spends only on ECDSA signatures of its three fixed owners; anyone can relay them.  (checks: ecrecover, owners, req, dispatch, eth)
- what-2: No owner has been active for 300 blocks, so one signature suffices now; it locks once all three take real code, paid by a 2,300-gas transfer.  (checks: maxinactive, reqinactive, blk0, blk1, blk2, transfer2300, ecrecover, c0, c1, c2, no1271)

# Other parts and their checks

- evidence-1: checks ecrecover, owners, dispatch
- evidence-2: checks pastspend, owners
- justification: checks ecrecover, owners, reqinactive, blk0, blk1, blk2, maxinactive
- action: checks owners, reqinactive, transfer2300
- whose (users): checks owners, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eleven selectors; none sets or replaces an owner or the threshold
    {"bytecode": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "has": "63ffffffff168063011736721461012657806302fb0c5e146101db5780631398a5f6146101e55780635f43e63f146102105780636ad688261461023b57806385b2566a14610292578063a0e67e2b14610327578063b7d5e56414610393578063c6a2a9f114610440578063d74f8edd1461046b578063f3acb25814"}
    found: present in 6,220 bytes
- [ok] ecrecover: spend recovers each signature with the ecrecover precompile
    {"bytecode": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "has": "60206040516020810390808403906000865af115"}
    found: present in 6,220 bytes
- [ok] transfer2300: the ETH payout forwards a fixed 2,300 gas (0x08fc), the .transfer() stipend
    {"bytecode": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "has": "6108fc889081150290604051600060405180830381858888f1"}
    found: present in 6,220 bytes
- [ok] no1271: the code never asks an owner through ERC-1271
    {"bytecode": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "has": "1626ba7e", "absent": true}
    found: absent in 6,220 bytes
- [ok] owners: the wallet has three owners
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "getOwners()(address[])", "is": ["0x0d4814854c3168ad0a7af740d3c07fc71afd9c75", "0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07", "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0"]}
    found: ('0x0d4814854c3168ad0a7af740d3c07fc71afd9c75', '0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07', '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0')
- [ok] req: the nominal threshold is three
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "getRequired()(uint256)", "is": 3}
    found: 3
- [ok] reqinactive: with inactive owners dropped, one signature is needed
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "getRequiredWithoutInactive()(uint256)", "is": 1}
    found: 1
- [ok] maxinactive: an owner drops out of the count after 300 inactive blocks
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "MAX_INACTIVE_BLOCKNUMBER()(uint256)", "is": 300}
    found: 300
- [ok] blk0: owner 1 last active at block 11,547,927
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "getOwnerBlock(address)(uint256)", "args": ["0x0d4814854c3168ad0a7af740d3c07fc71afd9c75"], "is": 11547927}
    found: 11547927
- [ok] blk1: owner 2 last active at block 11,547,927
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "getOwnerBlock(address)(uint256)", "args": ["0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07"], "is": 11547927}
    found: 11547927
- [ok] blk2: owner 3 last active at block 13,285,062
    {"call": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "fn": "getOwnerBlock(address)(uint256)", "args": ["0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0"], "is": 13285062}
    found: 13285062
- [ok] c0: owner 1 has no code
    {"code": "0x0d4814854c3168ad0a7af740d3c07fc71afd9c75", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0", "is": "empty"}
    found: empty, 0 bytes
- [ok] pastspend: a signed spend on this wallet succeeded in the past
    {"tx": "0x1f0975529f11804858f3120f990fb022ce69c3d58c495db33e2edfbe5c05b93e", "to": "0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab", "ok": true}
    found: block 11,533,774, to 0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab, succeeded
- [ok] eth: the wallet holds 0.00066 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab"], "is": "660000000000000"}
    found: 660000000000000
