# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-pattern wallet locks its USDC once all its fixed signers take real code

Contract: unnamed 0x1c702ed653839d129e711e274ca93448534d70dc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $21,642, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xee8c7977e2173988e6865da1e56baff5f11fce552a57a07f2b98698da108e44d.sol)

Why this severity: A signer with real code still approves by calling; funds lock only once every stored signer has real code.

What happens: This wallet pays out when a fixed signer calls directly and a different signer's ECDSA signature is recovered. Calling only checks a stored flag, unaffected by the change; the other signer's signature fails once migrated, though a delegation still counts. Funds lock once every signer has real code.

What the team can do: Move the USDC to a wallet with changeable signers before every signer's account has taken real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x1c702ed653839d129e711e274ca93448534d70dc#code) reverts a relayed spend from a non-signer caller, naming the caller in its own revert data.
- [The wallet](https://etherscan.io/address/0x1c702ed653839d129e711e274ca93448534d70dc) holds 21,647.68 USDC and no ETH.

# Sentences of What happens

- what-1: This wallet pays out when a fixed signer calls directly and a different signer's ECDSA signature is recovered.  (checks: gate, gateno, gateself, selfcheck, dispatch)
- what-2: Calling only checks a stored flag, unaffected by the change; the other signer's signature fails once migrated, though a delegation still counts. Funds lock once every signer has real code.  (checks: gate, selfcheck, no1271a, no1271b)

# Other parts and their checks

- evidence-1: checks gateno, gateself
- evidence-2: checks usdc, bal
- justification: checks gate, gateno, gateself, selfcheck
- action: checks gate, selfcheck
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists seven functions; none other than activateSafeMode writes storage
    {"bytecode": "0x1c702ed653839d129e711e274ca93448534d70dc", "has": "60003560e01c80637df73e271161004e5780637df73e2714610153578063a0b7967b14610173578063abe3219c14610196578063fc0f392d146101b057600080fd5b806339125215146100ce57806339cd88a3146100ee578063736c0d5b1461010e57600080fd5b366100c957341561"}
    found: present in 4,742 bytes
- [ok] gate: the relayed spend checks a stored flag for the caller and reverts with the caller's own address if it is false
    {"bytecode": "0x1c702ed653839d129e711e274ca93448534d70dc", "has": "5b6101ce3361054c565b6101f25760405163217a40d360e01b81523360048201526024015b60405180910390fd"}
    found: present in 4,742 bytes
- [ok] selfcheck: the recovered second signature must also pass the stored-flag check and must differ from the caller
    {"bytecode": "0x1c702ed653839d129e711e274ca93448534d70dc", "has": "6107728161054c565b61079a5760405163bf18af4360e01b81526001600160a01b03821660048201526024016101e9565b336001600160a01b038216036107ce57604051637d72139b60e01b81526001600160a01b03821660048201526024016101e9"}
    found: present in 4,742 bytes
- [ok] gateno: a relayed spend from a non-signer address reverts at the caller gate, naming that address
    {"call": "0x1c702ed653839d129e711e274ca93448534d70dc", "data": "0x391252150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "0x217a40d3"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x217a40d3000000000000000000000000000000000000000000000000000000000000dead'})
- [ok] gateself: the same call from the wallet's own address (not a signer) reverts the same way
    {"call": "0x1c702ed653839d129e711e274ca93448534d70dc", "data": "0x391252150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b", "from": "0x1c702ed653839d129e711e274ca93448534d70dc", "reverts_with": "0x217a40d3"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x217a40d30000000000000000000000001c702ed653839d129e711e274ca93448534d70dc'})
- [ok] mystery: the other unresolved function reverts for every caller and argument tried
    {"call": "0x1c702ed653839d129e711e274ca93448534d70dc", "data": "0x39cd88a3000000000000000000000000dddddddddddddddddddddddddddddddddddddddd", "from": "0x000000000000000000000000000000000000dead", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] no1271a: the code never asks the second signer through ERC-1271
    {"selector": "0x1c702ed653839d129e711e274ca93448534d70dc", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x1c702ed653839d129e711e274ca93448534d70dc", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] usdc: the wallet holds 21,647.68 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x1c702ed653839d129e711e274ca93448534d70dc"], "is": "21647681574"}
    found: 21647681574
- [ok] bal: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1c702ed653839d129e711e274ca93448534d70dc"], "is": "0"}
    found: 0
