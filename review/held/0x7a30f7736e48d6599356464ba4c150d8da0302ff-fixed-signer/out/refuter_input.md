# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
An oracle registry's relayed confirmations have a direct-call alternative

Contract: unnamed 0x7a30f7736e48d6599356464ba4c150d8da0302ff
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6e9fdbc89fce0f8814743928d82f32237b6bb7cb8ca4f8f03237f0df1efe2cc7.sol)

Why this severity: confirm recovers a relayed signature; an oracle can record the same confirmation itself by calling directly.

What happens: confirm and confirmMany record a confirmation after recovering a relayed signature with ecrecover. A separate function lets the oracle record the same confirmation directly, with no signature. The direct call keeps working once an oracle's account takes real code; the registry holds no funds.

What the team can do: Oracles whose account takes real code can call the direct confirm function instead of relaying a signature.

Evidence:
- [confirm](https://etherscan.io/address/0x7a30f7736e48d6599356464ba4c150d8da0302ff#code) CALLs address 1 with the relayed (v,r,s) before checking the recovered address is a registered oracle.
- Calling [the direct-confirm selector](https://etherscan.io/address/0x7a30f7736e48d6599356464ba4c150d8da0302ff#code) from the same oracle succeeds with no signature at all.

# Sentences of What happens

- what-1: confirm and confirmMany record a confirmation after recovering a relayed signature with ecrecover.  (checks: ecrecover, isoracle)
- what-2: A separate function lets the oracle record the same confirmation directly, with no signature.  (checks: directcall, directresult)
- what-3: The direct call keeps working once an oracle's account takes real code; the registry holds no funds.  (checks: directresult, eth)

# Other parts and their checks

- evidence-1: checks ecrecover, isoracle
- evidence-2: checks directcall, directresult
- justification: checks ecrecover, directcall, directresult
- action: checks directresult
- whose (operator): checks eth
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] ecrecover: confirm/confirmMany CALL the ecrecover precompile with the relayed signature
    {"bytecode": "0x7a30f7736e48d6599356464ba4c150d8da0302ff", "has": "600192608080840193601f198301929081900390910190868661646e5a03f1"}
    found: present in 4,259 bytes
- [ok] isoracle: this address is a registered oracle
    {"call": "0x7a30f7736e48d6599356464ba4c150d8da0302ff", "fn": "isOracle(address)(bool)", "args": ["0xd4d3dc019054d1cae403f590f59b7529d56c78e5"], "is": "true"}
    found: True
- [ok] directcall: the direct-confirm selector exists in the runtime code
    {"bytecode": "0x7a30f7736e48d6599356464ba4c150d8da0302ff", "has": "dc9fbea2"}
    found: present in 4,259 bytes
- [ok] directresult: the registered oracle calling the direct-confirm selector succeeds, with no signature
    {"call": "0x7a30f7736e48d6599356464ba4c150d8da0302ff", "data": "0xdc9fbea2000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000beefbeefbeefbeefbeefbeefbeefbeefbeefbeef", "from": "0xd4d3dc019054d1cae403f590f59b7529d56c78e5", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] directdenied: a non-oracle caller gets false from the same call
    {"call": "0x7a30f7736e48d6599356464ba4c150d8da0302ff", "data": "0xdc9fbea2000000000000000000000000000000000000000000000000000000000000007b000000000000000000000000beefbeefbeefbeefbeefbeefbeefbeefbeefbeef", "from": "0x000000000000000000000000000000000000dead", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: the registry holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7a30f7736e48d6599356464ba4c150d8da0302ff"], "is": "0"}
    found: 0
