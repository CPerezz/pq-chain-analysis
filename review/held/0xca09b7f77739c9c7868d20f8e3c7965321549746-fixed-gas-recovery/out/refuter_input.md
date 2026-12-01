# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Oraclize betting game's proof check fails for everyone under EIP-8151

Contract: unnamed 0xca09b7f77739c9c7868d20f8e3c7965321549746
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $180, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xcd15a141b1d528072b8c51432fb4b4320d0e0f277b919e422fe0d3add09e4248.sol)

Why this severity: The 3,000 gas given to the signature check is a constant in code that cannot be upgraded.

What happens: This betting game draws its number in an Oraclize callback that checks a proof with a fixed 3,000 gas. Under EIP-8151 that check fails for every proof, so no number is drawn and the 0.1 ETH bet stays. One of five bets is placed; Oraclize's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- The [runtime code](https://etherscan.io/address/0xca09b7f77739c9c7868d20f8e3c7965321549746#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).

# Sentences of What happens

- what-1: This betting game draws its number in an Oraclize callback that checks a proof with a fixed 3,000 gas.  (checks: fixed-gas, oar)
- what-2: Under EIP-8151 that check fails for every proof, so no number is drawn and the 0.1 ETH bet stays.  (checks: fixed-gas, pot, no-kill)
- what-3: One of five bets is placed; Oraclize's known senders have sent nothing since January 2022.  (checks: bets, max-bets, winner, oraclize-old-2021, oraclize-old-now, oraclize-new-2022, oraclize-new-now)

# Other parts and their checks

- evidence-1: checks fixed-gas
- justification: checks fixed-gas, no-proxy, no-upgrade
- whose (users): checks pot, total-bet, bets
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] fixed-gas: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
    {"bytecode": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "has": "60208160808360006001610bb8f1"}
    found: present in 11,073 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-kill: the code has no kill function
    {"selector": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "fn": "kill()", "absent": true}
    found: 0x41c0e1b5 absent
- [ok] oar: slot 0 holds Oraclize's address resolver
    {"storage": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "slot": "0x0", "is": "0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed"}
    found: 0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
- [ok] pot: the contract holds 0.1 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xca09b7f77739c9c7868d20f8e3c7965321549746"], "is": "100000000000000000"}
    found: 100000000000000000
- [ok] total-bet: the bets placed total 0.1 ETH, the whole balance
    {"call": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "fn": "totalBet()(uint256)", "is": "100000000000000000"}
    found: 100000000000000000
- [ok] bets: one bet is placed
    {"call": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "fn": "numberOfBets()(uint256)", "is": "1"}
    found: 1
- [ok] max-bets: a game takes five bets
    {"call": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "fn": "maxAmountOfBets()(uint256)", "is": "5"}
    found: 5
- [ok] winner: no winning number is drawn
    {"call": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "fn": "numberWinner()(uint256)", "is": "0"}
    found: 0
- [ok] oraclize-old-2021: Oraclize's first callback sender had nonce 584,553 by block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "at": 12000000, "is": 584553}
    found: 584553
- [ok] oraclize-old-now: and has sent nothing since
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] oraclize-new-2022: Oraclize's second callback sender was at 63,426 in January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "at": 14000000, "is": 63426}
    found: 63426
- [ok] oraclize-new-now: and has sent nothing since
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
