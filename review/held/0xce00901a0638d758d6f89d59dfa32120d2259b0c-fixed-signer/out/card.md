[HIGH] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Gluon Custodian exits fail if its fixed operator takes real code

Contract: Custodian 0xce00901a0638d758d6f89d59dfa32120d2259b0c
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $62,581, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xce00901a0638d758d6f89d59dfa32120d2259b0c#code)

Why this severity: Users present operator-signed entries later; the operator is fixed and nothing else moves those funds.

What happens: It is switched off for good and holds 34.68 ETH. Users exit with entries the operator signed with ECDSA; that key is fixed at deployment. If the operator's account takes real code, those entries stop verifying and their balances stay locked; unconfirmed deposits still exit.

What the team can do: Keep operator account 0x5ccaaae7 free of real code; tell users holding signed entries to exit now.

Evidence:
- [withdraw and exitOnHalt](https://etherscan.io/address/0xce00901a0638d758d6f89d59dfa32120d2259b0c#code) require the operator's ECDSA signature on the entry; operator is set only in the constructor.
