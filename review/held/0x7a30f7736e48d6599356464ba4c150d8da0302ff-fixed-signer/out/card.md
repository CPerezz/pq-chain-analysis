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
