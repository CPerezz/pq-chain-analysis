[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Account's funds lock if it takes this delegate logic as real code

Contract: unnamed 0x1614629e72db308e6243171e17dfe5a25992faef
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xf87f3413e9d39f7b298e84d4fa9c43c69f4d7f2a7b2e15d3f8f3f5171b48dcfa.sol)

Why this severity: Breaks only if the holder takes this logic as real code; its EIP-7702 delegation keeps working.

What happens: This account runs its transfer logic through an EIP-7702 delegation, which keeps working. Its signed transfers run only when the signature recovers to the account itself; it answers no ERC-1271 request. Taken as real code, the signature stops verifying and the account cannot send: its funds lock.

What the team can do: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes real code.

Evidence:
- The [delegate code](https://etherscan.io/address/0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861#code) recovers each signature and accepts it only when it returns the account's own address, reverting otherwise.
- The [account](https://etherscan.io/address/0x1614629e72db308e6243171e17dfe5a25992faef) delegates to it, has sent 46 transactions, and holds 0.000000099967 ETH.
