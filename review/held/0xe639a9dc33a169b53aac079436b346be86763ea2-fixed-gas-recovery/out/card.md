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
