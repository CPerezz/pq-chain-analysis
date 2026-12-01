[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-signer wallet: a signer with real code can send but not co-sign

Contract: unnamed 0x7f0740d7ff721758303869c542379e26e5050df8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,909, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xdbc8aefed99b661fa68909c8692bd66efa07a633f059c79398dbc1ee1dc566b9.sol)

Why this severity: Nothing breaks unless signers move their own accounts to real code; a migrated signer still acts as the sending signer.

What happens: This wallet has three fixed signers; a transfer is sent by one signer and carries an ECDSA signature of another. A signer whose account takes real code can still send but no longer co-sign; an EIP-7702 delegation keeps working. Funds lock only once all three take real code.

What the team can do: Signers: keep at least one co-signing key as a plain or EIP-7702 account, or move the funds out before all three take real code.

Evidence:
- [A transfer](https://etherscan.io/tx/0x91ec09d8eff71abc8c595ae3ce9e6d58876af8b0c7023cf398c1c053f9ce1a85) sent by signer 0x45ff…8764 with a signature of signer 0x023d…17f5.
