[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ether price feed stops updating if its oracles move to real code

Contract: ValueETHUSD 0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe · deployed by USDD: Deployer 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 22 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe#code)

Why this severity: Breaks only if oracle accounts move to real code; the change alone breaks nothing.

What happens: This ETH/USD price feed takes a new price only with seven ECDSA-signed prices from seven different oracles in its set. An oracle whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its last price is about 14 days old, past its one-day validity.

What the team can do: (left empty)

Evidence:
- The [verified source](https://etherscan.io/address/0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe#code) recovers each price signature with ecrecover and requires the signer to be an authorized oracle.
- Its [last price update](https://etherscan.io/tx/0xfdaf786b18a05217a1c2c0e3fda2f2a95d61d4fd861155e24807c2e8deb54acc) carried seven oracle signatures and succeeded.
