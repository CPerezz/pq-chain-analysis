[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Pool token permit stops working for holders whose accounts take real code

Contract: unnamed 0x837126a46682f08002513ca77788c926e0b6cbd6
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 348 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x7d35e6f44eabb852f6676f96d13a3cdea68bc9f58b278cebeecf8da994564467.sol)

Why this severity: Only the signed approval is lost for a holder that moves to real code; a direct approve still works.

What happens: This Gyroscope ECLP USDC/USDT pool token accepts permit approvals signed with ECDSA by the holder, and offers approve as a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No one but the zero address holds the token at this block.

What the team can do: Before moving an account to real code, approve spenders of this pool token with approve instead of permit.

Evidence:
- The [code](https://etherscan.io/address/0x837126a46682f08002513ca77788c926e0b6cbd6#code) recovers the permit signer with ecrecover and requires it to equal the owner, else it reverts BAL#504.
- The [code](https://etherscan.io/address/0x837126a46682f08002513ca77788c926e0b6cbd6#code) has no ERC-1271 call; a valid ECDSA permit succeeds and a direct approve returns true at this block.
