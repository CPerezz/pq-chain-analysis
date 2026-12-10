# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Relayed transfers sent with a tight gas limit fail once recovery costs more

Contract: unnamed 0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,546 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc38244b6f11d52f668099ca2c6cf707d0dd3a6a5a638a1c62417c55be2df54ad.sol)

Why this severity: A real relayed call breaks with nobody migrating; whoever sends it can set a higher gas limit.

What happens: This contract runs a call a user signed and moves that user's tokens with an allowance the user gave it. A real relayed USDC transfer succeeds today and reverts under EIP-8151 with the gas limit its sender chose, because the signature check costs more.

What the team can do: Re-estimate the gas limit of relayed calls under EIP-8151 instead of sending them with a small margin.

Evidence:
- [A relayed USDC transfer](https://etherscan.io/tx/0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6) succeeds today; replayed under EIP-8151 with the same gas limit, it reverts.
- [The signature check](https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code) gives the recovery all remaining gas, so the higher price comes out of the sender's limit.

# Sentences of What happens

- what-1: This contract runs a call a user signed and moves that user's tokens with an allowance the user gave it.  (checks: tx, allow, rec)
- what-2: A real relayed USDC transfer succeeds today and reverts under EIP-8151 with the gas limit its sender chose, because the signature check costs more.  (checks: tx, today, eip8151, nocode)

# Other parts and their checks

- evidence-1: checks tx, today, eip8151
- evidence-2: checks rec
- justification: checks today, eip8151, rec
- action: checks eip8151, rec
- whose (users): checks tx, allow
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] tx: the relayed transfer calls this contract and succeeds on chain
    {"tx": "0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6", "to": "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100", "ok": true}
    found: block 26,368,584, to 0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100, succeeded
- [ok] today: replayed under today's rules, the transaction succeeds
    {"replay": "0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6", "run": "today", "ok": true}
    found: today: succeeded
- [ok] eip8151: replayed under EIP-8151 with its own gas limit, the transaction reverts
    {"replay": "0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] rec: the call to the ecrecover precompile passes all remaining gas (GAS before STATICCALL to address 1)
    {"bytecode": "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100", "has": "6020600160805f60015afa"}
    found: present in 14,757 bytes
- [ok] allow: the signer had given this contract an unlimited USDC allowance before the transfer
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "allowance(address,address)(uint256)", "args": ["0x1134fd2d6b9fe0f267c4ca8b9a6b02301d68496c", "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100"], "is": "115792089237316195423570985008687907853269984665640564039457584007912633139935", "at": 26368583}
    found: 115792089237316195423570985008687907853269984665640564039457584007912633139935
- [ok] nocode: the signer of the replayed transaction has no code, so only the price change makes it fail
    {"code": "0x1134fd2d6b9fe0f267c4ca8b9a6b02301d68496c", "is": "empty", "at": 26368584}
    found: empty, 0 bytes
