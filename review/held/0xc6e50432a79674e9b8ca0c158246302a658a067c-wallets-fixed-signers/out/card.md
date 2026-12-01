[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallet holding 623,239 USDC locks only if all three signers take real code

Contract: unnamed 0xc6e50432a79674e9b8ca0c158246302a658a067c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $623,082, whose funds not established (this address)
Activity: 6 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xedcabd6bb4ab6f079dc0f57b4dad5f1cf6713f48f120bd4cda81b9c558ac331e.sol)

Why this severity: A signer with real code still approves by calling; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it and a second signer's ECDSA signature is recovered. A signer whose account takes real code can still call, but its signature fails; a delegation still works. Funds lock once all three take real code.

What the team can do: Before all three signers take real code, have one call and another sign a transfer of the funds to a wallet with changeable signers.

Evidence:
- [A real USDC payout](https://etherscan.io/tx/0xd76fc809a622388b1be734725c26fff7dff98d9d630d1898696b97be87414516) reverts under EIP-8151 when its co-signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0xc6e50432a79674e9b8ca0c158246302a658a067c) holds 623,239 USDC and no ETH; its three signers hold no code.
