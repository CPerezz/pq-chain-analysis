[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo-style wallet locks its USDT only once all three signers take real code

Contract: WalletSimple 0xc12f0a46369d29b9514375dbedc96d174030323e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x944fef03af368414f29dc31a72061b8d64f568d2#code)

Why this severity: Breaks only once signers move to real code; a signer with code still calls, so funds lock only when all three do.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 1 USDT locks only once all three signers have real code.

What the team can do: Have two signers move the USDT to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x944fef03af368414f29dc31a72061b8d64f568d2#code) requires a signer as caller, recovers a second signer with ecrecover and requires it to differ from the caller.
- [The setup](https://etherscan.io/tx/0x2147bbe7aa69de822f4c95cc7c02f20445768d692fbe05d60c58e342d1d7c263) stored three signers; none holds code at the block.
