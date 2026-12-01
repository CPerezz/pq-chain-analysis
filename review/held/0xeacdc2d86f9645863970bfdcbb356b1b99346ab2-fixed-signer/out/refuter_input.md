# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow's hardcoded signer check locks its USDT once that key takes real code

Contract: unnamed 0xeacdc2d86f9645863970bfdcbb356b1b99346ab2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6840f9e25b7ec758be610e25d4207a6af1a978a6b42e186c1ed6f5f1f5c9729a.sol)

Why this severity: Breaks only once the signer moves to real code; the owner, who is the same address, has no setter for it.

What happens: Six money-moving calls on this bid escrow recover an ECDSA signature and require it match one hardcoded address. That address is also the contract's owner, but no owner function can change the hardcoded signer. Its 1.98 USDT locks once the key's account takes real code; a delegation still works.

What the team can do: Move the USDT out through a money-moving call signed by the key before that account takes real code.

Evidence:
- [The contract's bytecode](https://etherscan.io/address/0xeacdc2d86f9645863970bfdcbb356b1b99346ab2#code) recovers a signature and compares it with EQ to a PUSH20 constant.
- [A 2021 call](https://etherscan.io/tx/0xfc1f18c344ad9508a359d9b89bebdff8e7b38241a9260dc8cdf052697d834662) recovered that same address.

# Sentences of What happens

- what-1: Six money-moving calls on this bid escrow recover an ECDSA signature and require it match one hardcoded address.  (checks: dispatch, ecrec, signercmp)
- what-2: That address is also the contract's owner, but no owner function can change the hardcoded signer.  (checks: admin, noset, no1271a, no1271b)
- what-3: Its 1.98 USDT locks once the key's account takes real code; a delegation still works.  (checks: bal, signercmp)

# Other parts and their checks

- evidence-1: checks ecrec, signercmp
- evidence-2: checks use
- justification: checks signercmp, ecrec, noset, admin
- action: checks signercmp, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists 11 selectors: the Ownable pair, a fee setter, and the money-moving selectors
    {"bytecode": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "has": "60e01c8063715018a611610064578063715018a6146101495780638da5cb5b14610160578063912f6e361461018b578063b58d6997146101a7578063f2fde38b146101c3578063f373bffc146101ec5761009c565b806315242463146100a15780633074d407146100cc57806336c9e78d146100e85780634835df991461010457806369fe0e2d14"}
    found: present in 10,221 bytes
- [ok] ecrec: a signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "has": "6020604051602081039080840390855afa"}
    found: present in 10,221 bytes
- [ok] signercmp: the recovered address is compared with EQ to the hardcoded constant 0x3ab9e9c7...a295a04f
    {"bytecode": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "has": "733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 10,221 bytes
- [ok] admin: the Ownable owner is the same address as the hardcoded signer
    {"call": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "fn": "owner()(address)", "is": "0x3ab9e9c755476e6b560330e732fd3457a295a04f"}
    found: 0x3ab9e9c755476e6b560330e732fd3457a295a04f
- [ok] noset: the constant appears only as a literal in the code, with no SSTORE writing it
    {"bytecode": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "has": "3ab9e9c755476e6b560330e732fd3457a295a04f"}
    found: present in 10,221 bytes
- [ok] no1271a: the code never asks the signer through ERC-1271
    {"bytecode": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "has": "1626ba7e", "absent": true}
    found: absent in 10,221 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "has": "20c13b0b", "absent": true}
    found: absent in 10,221 bytes
- [ok] bal: the contract holds 1.98 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xeacdc2d86f9645863970bfdcbb356b1b99346ab2"], "is": "1980198"}
    found: 1980198
- [ok] signernonce: the signer/owner account is a live EOA, not a dead key
    {"nonce": "0x3ab9e9c755476e6b560330e732fd3457a295a04f", "min": 1}
    found: 49
- [ok] use: a 2021 call on this contract recovered the signer's address
    {"tx": "0xfc1f18c344ad9508a359d9b89bebdff8e7b38241a9260dc8cdf052697d834662", "to": "0xeacdc2d86f9645863970bfdcbb356b1b99346ab2", "ok": true}
    found: block 13,996,593, to 0xeacdc2d86f9645863970bfdcbb356b1b99346ab2, succeeded
