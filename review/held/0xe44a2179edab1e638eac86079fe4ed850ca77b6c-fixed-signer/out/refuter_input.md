# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A trading bot runs relayed instructions only if one fixed key signed

Contract: unnamed 0xe44a2179edab1e638eac86079fe4ed850ca77b6c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xf75fac13716649d3fba72d96fd6fe6886125a3a4b9768c3b294d906f0d16eafb.sol)

Why this severity: The signer is a code literal with no setter; the bot stops accepting it only if that key's account takes real code.

What happens: When 0x0feb...4b9d calls this bot, it runs the instruction only if ecrecover returns the key 0x1440...c961, fixed in the code. If that key's account takes real code, these calls revert; an EIP-7702 delegation keeps working, and 0xf61d...bd37 still moves ETH and WETH directly.

What the team can do: Deploy a successor bot with a replaceable signer before moving 0x1440...c961's account to real code; this one cannot replace it.

Evidence:
- [Runtime code](https://etherscan.io/address/0xe44a2179edab1e638eac86079fe4ed850ca77b6c#code) pushes 0x1440...c961 as a literal and compares it with the ecrecover result.
- [A relayed call](https://etherscan.io/tx/0xe149cd3e6371d22c42a1974e7aa42381ac914e1e48facc021b3df10a0a3a9a1f) from 0x0feb...4b9d to this bot succeeded.

# Sentences of What happens

- what-1: When 0x0feb...4b9d calls this bot, it runs the instruction only if ecrecover returns the key 0x1440...c961, fixed in the code.  (checks: relayer, constbc, relaytx)
- what-2: If that key's account takes real code, these calls revert; an EIP-7702 delegation keeps working, and 0xf61d...bd37 still moves ETH and WETH directly.  (checks: constbc, directbranch, eth)

# Other parts and their checks

- evidence-1: checks constbc
- evidence-2: checks relaytx
- justification: checks constbc, gasall, keyeoa
- action: checks constbc
- whose (operator): checks relayer, directbranch, eth
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] constbc: the runtime code pushes the signer as a literal and subtracts the recovered address from it
    {"bytecode": "0xe44a2179edab1e638eac86079fe4ed850ca77b6c", "has": "7314400c746c6137268317f8017bf7560756e9c9615f5103"}
    found: present in 20,910 bytes
- [ok] gasall: the ecrecover call forwards all remaining gas
    {"bytecode": "0xe44a2179edab1e638eac86079fe4ed850ca77b6c", "has": "60205f60808160015afa"}
    found: present in 20,910 bytes
- [ok] relayer: the signed branch is gated on CALLER equal to 0x0febcc...4b9d
    {"bytecode": "0xe44a2179edab1e638eac86079fe4ed850ca77b6c", "has": "730febccc5473b307f159b8901a3d633629fe54b9d33"}
    found: present in 20,910 bytes
- [ok] directbranch: a branch is gated on CALLER equal to 0xf61df1...bd37 with no recovery
    {"bytecode": "0xe44a2179edab1e638eac86079fe4ed850ca77b6c", "has": "73f61df1c4506a62ef85abb7ae90607bc28704bd3733"}
    found: present in 20,910 bytes
- [ok] keyeoa: the signer account has no code at the block
    {"code": "0x14400c746c6137268317f8017bf7560756e9c961", "is": "empty"}
    found: empty, 0 bytes
- [ok] relaytx: a relayed call to this bot succeeded
    {"tx": "0xe149cd3e6371d22c42a1974e7aa42381ac914e1e48facc021b3df10a0a3a9a1f", "to": "0xe44a2179edab1e638eac86079fe4ed850ca77b6c", "ok": true}
    found: block 21,578,753, to 0xe44a2179edab1e638eac86079fe4ed850ca77b6c, succeeded
- [ok] eth: the bot holds about 0.000275 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe44a2179edab1e638eac86079fe4ed850ca77b6c"], "is": "275236673329777"}
    found: 275236673329777
