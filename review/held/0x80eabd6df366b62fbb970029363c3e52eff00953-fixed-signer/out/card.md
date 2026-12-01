[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A relay bot accepts signed instructions only from one hardcoded key

Contract: unnamed 0x80eabd6df366b62fbb970029363c3e52eff00953
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $14, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x6ea0d0e038983fd5759b6fab18168a4e430dfeae3121add68228b147caca3b71.sol)

Why this severity: The signer is a code literal with no setter; real code on its account stops the bot accepting it.

What happens: This bot's fallback lets anyone relay an instruction signed by one fixed key, matched by ecrecover against a bytecode constant. Under EIP-8151 that match fails once the key's account takes real code; a separate key can still pull the ETH and WETH held here directly.

What the team can do: Deploy a successor relay with a key that can rotate before moving 0x1440...c961's account to real code; this one cannot replace it.

Evidence:
- [Runtime code](https://etherscan.io/address/0x80eabd6df366b62fbb970029363c3e52eff00953#code) pushes the literal 0x1440...c961 and compares it to the ecrecover result.
- [A relayed call](https://etherscan.io/tx/0x986aee518ccd30e2e140c299ac87eb343e32f0a54073e170718add5e15a5e32d) recovered exactly that address.
