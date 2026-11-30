[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Dicether players lose server-signed winnings if the server key takes real code

Contract: GameChannel 0xa867bf8447ec6f614ea996057e3d769b76a8aa0e
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $212, the operator's own (this address)
Activity: 458 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code)

Why this severity: Players rely on server-signed states; the fixed server's signature is checked only when they redeem.

What happens: Players play off chain on game states the server signs and redeem the latest one on chain to be paid. If the server account takes real code, those states stop verifying; a player can only force-end on the stored state and loses the winnings the server signed since. No game is open at the block.

What the team can do: Keep server account 0x437ec750 free of real code until a contract that can ask the server another way replaces this one.

Evidence:
- [verify](https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code) recovers the signer with ecrecover and requires it to equal the server address.
- [userForceGameEnd](https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code) settles on the balance stored on chain, which only a signed conflict state updates.
