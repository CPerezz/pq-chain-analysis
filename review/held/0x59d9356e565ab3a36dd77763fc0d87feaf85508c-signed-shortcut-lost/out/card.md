[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDM holders whose accounts take real code lose permit

Contract: USDM 0x59d9356e565ab3a36dd77763fc0d87feaf85508c · project mountain-protocol · Mountain Protocol: USDM Token
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 377 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code)

Why this severity: The gasless approval is lost only by a holder's own migration; the direct approve call remains, so this is a notice.

What happens: USDM is an ERC-20 with 1.28 million tokens issued; permit approves a spender by ECDSA signature. The recovered address must equal the owner named in the call; the code never asks the owner's account. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

What the team can do: Tell holders that permit stops once their account takes real code, and that an approve call from the account keeps working.

Evidence:
- [The permit function](https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call; no contract signature is asked.
- [This transaction](https://etherscan.io/tx/0x64f32c783674176dd1714d850e2f0a5886053966b6b3aa109502eeca6be8f310) grants an allowance through this token's permit for an account that holds an EIP-7702 delegation.
- [approve](https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code) sets an allowance from the caller's own account, so the direct way stays open.
