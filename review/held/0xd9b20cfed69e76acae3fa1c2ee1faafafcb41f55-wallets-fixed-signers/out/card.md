[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet holding 15 ETH locks once three of its five fixed signers take real code

Contract: unnamed 0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $27,068, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe87399cf8ece0316801a03f240c68d07c89fe538a0f829f6f3ed13e14e5a373f.sol)

Why this severity: Nothing replaces a signer; the owners must move the funds before three take real code.

What happens: This wallet runs any call once 3 of its 5 fixed signers sign it with ECDSA; anyone can relay it. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so three signers taking real code lock it.

What the team can do: Move the funds to a wallet with replaceable signers before a third of the five signers moves its account to real code.

Evidence:
- [A real execute](https://etherscan.io/tx/0x54ee759a7c7a6171e8243d365e95129602fdeaac6f8a2f35fce79d9136d9bba3) on this wallet passed on its signers' ECDSA signatures.
- [The wallet](https://etherscan.io/address/0xd9b20cfed69e76acae3fa1c2ee1faafafcb41f55) holds 15 ETH and needs 3 of 5 signers; none holds code.
