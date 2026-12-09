[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
XPSR deposit signer must be replaced before its key moves to real code

Contract: XPSRDeposit 0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c · deployed by XPSR-24: Deployer
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,284, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c#code)

Why this severity: Withdrawals stop if the signer key's account takes real code; the owner can set a new signer.

What happens: XPSR's deposit contract repays depositors only with a withdrawal signed by one stored signer key. Deposits are closed, withdrawals open; it holds 1.82 ETH of deposits. If the signer's account takes real code, withdrawals fail until the owner sets a new signer; an EIP-7702 delegation still works.

What the team can do: Set a new signer with setSignerAddress before moving the current signer key's account to real code.

Evidence:
- [checkSigned](https://etherscan.io/address/0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c#code) requires the recovered address to equal the stored signer; setSignerAddress lets the owner replace it.
