[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Batch-call account logic accepts only its own key, not real code

Contract: unnamed 0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f#code)

Why this severity: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.

What happens: This account runs batch-call logic through an EIP-7702 delegation and holds no ETH. A signed batch runs only if the signature recovers to the account itself; an unsigned batch needs a call from the account itself. As real code, its own signatures would stop counting; the delegation keeps working.

What the team can do: Keep the EIP-7702 delegation, or move to account logic with another key, before giving this account real code.

Evidence:
- The account's [code](https://etherscan.io/address/0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f#code) is an EIP-7702 delegation to unverified logic.
- The [logic's bytecode](https://etherscan.io/address/0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4#code) compares the recovered signer with the account's own address and reverts with "Invalid signature".
