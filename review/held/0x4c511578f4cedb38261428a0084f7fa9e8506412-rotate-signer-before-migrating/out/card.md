[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed checks fail if this verifier's signer moves its account to real code

Contract: unnamed 0x4c511578f4cedb38261428a0084f7fa9e8506412
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4c511578f4cedb38261428a0084f7fa9e8506412#code)

Why this severity: Nothing breaks unless the signer's account moves to real code, and the owner can install a new signer first.

What happens: It hands its stored signer to a verifier contract, which accepts a request only with an ECDSA signature from that signer. If that signer's account moves to real code, these checks stop passing until the owner installs a new signer after a one-day wait. An EIP-7702 delegation keeps working.

What the team can do: Install a new signer with proposeSigner and activateSigner before the current signer's account moves to real code.

Evidence:
- The [code](https://etherscan.io/address/0x4c511578f4cedb38261428a0084f7fa9e8506412#code) passes its stored signer to a [verifier](https://etherscan.io/address/0xa96161352b656ba90a6c90c1c002ba4949147926#code) that reverts unless an ECDSA signature recovers to it.
- The [signer](https://etherscan.io/address/0xf70da97812cb96acdf810712aa562db8dfa3dbef) is an account without code that has sent over 5,000,000 transactions.
- Only the [owner](https://etherscan.io/address/0x38cead400a1cec1cbb81827bdd923a54665e60e9), an account without code, can propose a new signer and activate it after a one-day wait.
