[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY-zs-weETH holders whose accounts take real code lose permit

Contract: PendleZtakeWeETHSY 0xd7df7e085214743530aff339afc420c7c720bfa7 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 376 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code)

Why this severity: A holder loses only the signed permit, and only by moving its account to real code; a direct approve call stays open.

What happens: SY-zs-weETH is a share token with about 41 shares outstanding; a holder approves a spender by permit or by a direct call. The permit recovers the signer with ECDSA and must equal the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

What the team can do: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702 delegation keeps it.

Evidence:
- [permit](https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code) sets the caller's own allowance without a signature.
- [This transaction](https://etherscan.io/tx/0x74ccdce091ba37c0de9157b92f2b1114faaa897db5d089c3d89b60ebd726f4cd) used permit to set a holder's allowance to zero; that holder's nonce is 1.
