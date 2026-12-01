[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Market-maker vault trusts an operator ECDSA key a quantum computer could forge

Contract: unnamed 0x2e104fb25676c7c3e3a5a648865cca1db15dcc71
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $663,870, the operator's own
Activity: 18,980 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x88bbffccccd4d989033df93971d0670168b913a81cd6169ebaf14594b5f14ea1.sol)

Why this severity: A forged operator key lets the vault approve any order; MEDIUM, the owner Safe can upgrade the vault.

What happens: The vault holds about 471k USDC, 183k USDT and 5.5 WETH and lets an order contract spend its USDC and USDT. It approves any hash signed with an operator's ECDSA key; its operator has sent 83 transactions, so that public key is known. Whoever forges the key can sign orders that spend them.

What the team can do: Upgrade the vault through its ProxyAdmin, from the 2-of-5 owner Safe, to an isValidSignature that checks a post-quantum operator signature.

Evidence:
- [isValidSignature](https://etherscan.io/address/0xbf95581001997a4ad56b741575cdf94820b2e113#code) recovers an ECDSA signer and returns the ERC-1271 magic value only when that signer is flagged operator.
- The [vault](https://etherscan.io/address/0x2e104fb25676c7c3e3a5a648865cca1db15dcc71) flags 0xdd5ceab2… as operator and lets 0x9ab77220… spend its USDC and USDT.
- [0x9ab77220…](https://etherscan.io/address/0x9ab772204a845ae7192fc433b87055dc158a985e#code) asks makers through ERC-1271 and pulls their tokens with transferFrom.
