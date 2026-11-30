[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Wallet gives signature recovery a fixed 3,072 gas; nothing leaves after EIP-8151

Contract: unnamed 0xfd1e02b42694e845fbf28741e5ce9881507d9551
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2,327, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x46550840f29528f1c203e196cc1082e1c1423c7cddb471748db9517c485ca81d.sol)

Why this severity: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.

What happens: This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every signature check fails and its 1.29 ETH can never leave.

What the team can do: Sign a transfer of the 1.29 ETH and token balance to a new wallet before EIP-8151 activates; this code has no upgrade path.

Evidence:
- [Bytecode](https://etherscan.io/address/0xfd1e02b42694e845fbf28741e5ce9881507d9551#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.
