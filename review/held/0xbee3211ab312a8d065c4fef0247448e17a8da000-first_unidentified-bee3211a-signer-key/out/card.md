[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Market maker's signer key could be forged by a quantum computer

Contract: unnamed 0xbee3211ab312a8d065c4fef0247448e17a8da000
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $10,419,984, the operator's own
Activity: 435,657 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x584580c37e7bc6056aded08ac4938178fbab186363d4c9c5a6455dedd8c47a29.sol)

Why this severity: A forged signer key lets Permit2 pull the tokens; LOW, the live owner alone can swap the signer.

What happens: The contract holds about 1,691 WETH, 1.91M USDC and 4.66M USDT and lets Permit2 spend all three. It approves any hash signed with the ECDSA key of its signer 0xe9f191c0…, an account without code. Whoever forges that key can sign Permit2 transfers that take these tokens.

What the team can do: Set the signer to a contract with no ECDSA key that checks a post-quantum signature through ERC-1271.

Evidence:
- The [implementation](https://etherscan.io/address/0xe89e1c84076dbd917f6d71608db579d3f4995487#code) checks isValidSignature against the stored signer, by ECDSA first and ERC-1271 second.
- The [contract](https://etherscan.io/address/0xbee3211ab312a8d065c4fef0247448e17a8da000) stores signer 0xe9f191c0… and gives Permit2 unlimited allowances on WETH, USDC and USDT.
- Only the [owner](https://etherscan.io/address/0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569), an account without code, can replace the signer.
