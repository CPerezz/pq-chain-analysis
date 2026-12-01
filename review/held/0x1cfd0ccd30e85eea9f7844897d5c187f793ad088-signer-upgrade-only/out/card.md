[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A two-owner wallet locks its ETH if an owner's account takes real code

Contract: unnamed 0x1cfd0ccd30e85eea9f7844897d5c187f793ad088
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,009, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x1cfd0ccd30e85eea9f7844897d5c187f793ad088#code)

Why this severity: Breaks only if an owner moves its account to real code; the owners can move the ETH out before that.

What happens: This wallet holds 0.559 ETH and runs a fixed two-owner code that recovers each signature with ECDSA and checks it against its stored owners. No function replaces the owners. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Move the ETH out with a signed execute before either owner's account takes real code.

Evidence:
- [A signed execute](https://etherscan.io/tx/0x019320d5629a61f5e3421dbe93abbc2d37bfd1848472ec2bccb4e88f1eb6a5f5) recovered both owners and succeeded.
- [The wallet's code](https://etherscan.io/address/0x12194a21bca6ec9504a85ed0a27c736b27980fff#code) has a once-only setup, a signed execute, getOwners and a hash view, and no owner setter.
