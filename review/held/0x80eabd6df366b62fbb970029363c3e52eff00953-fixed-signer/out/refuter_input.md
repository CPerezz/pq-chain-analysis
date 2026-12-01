# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This bot's fallback lets anyone relay an instruction signed by one fixed key, matched by ecrecover against a bytecode constant.  (checks: constbc, recoveries)
- what-2: Under EIP-8151 that match fails once the key's account takes real code; a separate key can still pull the ETH and WETH held here directly.  (checks: directwithdraw, eth, weth)

# Other parts and their checks

- evidence-1: checks constbc
- evidence-2: checks relaytx
- justification: checks constbc, gasall, recoveries
- action: checks constbc
- whose (operator): checks eth, weth
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] constbc: the runtime code pushes the fixed signer address as a literal, not a storage read
    {"bytecode": "0x80eabd6df366b62fbb970029363c3e52eff00953", "has": "7314400c746c6137268317f8017bf7560756e9c961"}
    found: present in 22,882 bytes
- [ok] gasall: the ecrecover call forwards all remaining gas (GAS then STATICCALL), not a fixed amount
    {"bytecode": "0x80eabd6df366b62fbb970029363c3e52eff00953", "has": "3560605260205f60808160015afa15"}
    found: present in 22,882 bytes
- [ok] recoveries: a real relayed call to this contract succeeded
    {"tx": "0x986aee518ccd30e2e140c299ac87eb343e32f0a54073e170718add5e15a5e32d", "to": "0x80eabd6df366b62fbb970029363c3e52eff00953", "ok": true}
    found: block 21,329,211, to 0x80eabd6df366b62fbb970029363c3e52eff00953, succeeded
- [ok] relaytx: same transaction, cited as evidence of a signed relay reaching this contract
    {"tx": "0x986aee518ccd30e2e140c299ac87eb343e32f0a54073e170718add5e15a5e32d", "to": "0x80eabd6df366b62fbb970029363c3e52eff00953", "ok": true}
    found: block 21,329,211, to 0x80eabd6df366b62fbb970029363c3e52eff00953, succeeded
- [ok] directwithdraw: msg.sender == 0xf61df1...4bd37 is checked directly (CALLER, not a recovery) before the WETH withdraw/deposit and ETH transfer branch
    {"bytecode": "0x80eabd6df366b62fbb970029363c3e52eff00953", "has": "73f61df1c4506a62ef85abb7ae90607bc28704bd3733"}
    found: present in 22,882 bytes
- [ok] eth: the contract holds 0.00014 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x80eabd6df366b62fbb970029363c3e52eff00953"], "is": "139654741694148"}
    found: 139654741694148
- [ok] weth: the contract holds about 0.002 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x80eabd6df366b62fbb970029363c3e52eff00953"], "is": "1999762005999747"}
    found: 1999762005999747
