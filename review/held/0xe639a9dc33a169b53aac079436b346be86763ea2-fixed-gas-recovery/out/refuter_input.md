# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
This HexLotto copy's fixed 3,000-gas recovery stops its draws for good

Contract: unnamed 0xe639a9dc33a169b53aac079436b346be86763ea2
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $7, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe0d4cbde2206cd5e8575849762f3bec50dddb4bef40bbd6b660e11a40059c51d.sol)

Why this severity: The 3,000 gas to the precompile is fixed in code, with no proxy or upgrade path.

What happens: This HexLotto variant pays its players' HEX pots only in an oracle callback checking a signed proof. The recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the pots stay locked. The hourly pot clears its minimum, but the oracle's senders have been silent since January 2022.

What the team can do: Triggering finishHourly only queues an Oraclize request; it pays nothing unless Provable's senders resume.

Evidence:
- [Runtime bytecode](https://etherscan.io/address/0xe639a9dc33a169b53aac079436b346be86763ea2#code) calls precompile 1 with a fixed 3,000 gas, identical in layout to the verified HexLotto's safer_ecrecover.
- [__callback](https://etherscan.io/address/0xe639a9dc33a169b53aac079436b346be86763ea2#code) reverts with 'Proof verification failed.' on a failed proof, the same string as the verified sibling.

# Sentences of What happens

- what-1: This HexLotto variant pays its players' HEX pots only in an oracle callback checking a signed proof.  (checks: cb-sel, ver-sel, pay-sel)
- what-2: The recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the pots stay locked.  (checks: gas, revert-sel)
- what-3: The hourly pot clears its minimum, but the oracle's senders have been silent since January 2022.  (checks: hourlypot, hourlytix, lasthourly, minparticipants, o1a, o1b, o2a, o2b, o2c)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert-sel
- justification: checks gas, no-proxy
- action: checks fh, minpot-sel, owner, owner-eoa, owner-nonce, hourlypot, minpot, o1a, o1b, o2a, o2b, o2c
- whose (users): checks hourlypot, hourlytix, hexbal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] gas: the precompile is called with a fixed 3,000 gas, same as the verified sibling
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "6001610bb8f1"}
    found: present in 23,227 bytes
- [ok] revert-sel: the ASCII revert string 'Proof verification failed.' is present
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "50726f6f6620766572696669636174696f6e206661696c65642e"}
    found: present in 23,227 bytes
- [ok] cb-sel: the distributeToHex2 selector from the verified sibling's layout is present (dispatcher shares the sibling's shape)
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "7636b4a1"}
    found: present in 23,227 bytes
- [ok] ver-sel: the recovery call sits in the same safer_ecrecover idiom as the verified sibling
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "6001610bb8f1"}
    found: present in 23,227 bytes
- [ok] pay-sel: finishHourly's selector (shared with the verified sibling) is present
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "f375e4e0"}
    found: present in 23,227 bytes
- [ok] hourlypot: hourly pot: 62,100 HEX
    {"call": "0xe639a9dc33a169b53aac079436b346be86763ea2", "fn": "hourlyPot()(uint256)", "is": "6210000000000"}
    found: 6210000000000
- [ok] hourlytix: 18 tickets bought, above the minimum of 3
    {"call": "0xe639a9dc33a169b53aac079436b346be86763ea2", "fn": "hourlyTickets()(uint256)", "is": "18"}
    found: 18
- [ok] lasthourly: last hourly draw: 2020-03-07, long past the one-hour interval
    {"call": "0xe639a9dc33a169b53aac079436b346be86763ea2", "fn": "lastHourly()(uint256)", "is": "1583608295"}
    found: 1583608295
- [ok] minparticipants: minimum participants for a draw
    {"call": "0xe639a9dc33a169b53aac079436b346be86763ea2", "fn": "minimumParticipants()(uint256)", "is": "3"}
    found: 3
- [ok] minpot: minimum pot: 25,500 HEX, cleared by the hourly pot alone
    {"call": "0xe639a9dc33a169b53aac079436b346be86763ea2", "fn": "minimumPotAmount()(uint256)", "is": "2550000000000"}
    found: 2550000000000
- [ok] hexbal: the contract holds 76,350 HEX
    {"call": "0x2b591e99afe9f32eaa6214f7b7629768c40eeb39", "fn": "balanceOf(address)(uint256)", "args": ["0xe639a9dc33a169b53aac079436b346be86763ea2"], "is": "7635000000003"}
    found: 7635000000003
- [ok] o1a: Oraclize sender nonce in 2021
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] o1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] o2a: second sender in August 2021
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] o2b: second sender in January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] o2c: unchanged since January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] fh: finishHourly is callable; it only checks the pot, ticket count and timer, all already satisfied
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "f375e4e0"}
    found: present in 23,227 bytes
- [ok] minpot-sel: setMinimumPot's selector (owner-only) is present
    {"bytecode": "0xe639a9dc33a169b53aac079436b346be86763ea2", "has": "41e24127"}
    found: present in 23,227 bytes
- [ok] owner: the owner, the same key as the verified sibling
    {"call": "0xe639a9dc33a169b53aac079436b346be86763ea2", "fn": "owner()(address)", "is": "0x285ee70ca0caa154f1fb3c2002e9876e2057b98d"}
    found: 0x285ee70ca0caa154f1fb3c2002e9876e2057b98d
- [ok] owner-eoa: the owner is a key without code
    {"code": "0x285ee70ca0caa154f1fb3c2002e9876e2057b98d", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions
    {"nonce": "0x285ee70ca0caa154f1fb3c2002e9876e2057b98d", "is": 133}
    found: 133
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xe639a9dc33a169b53aac079436b346be86763ea2", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
