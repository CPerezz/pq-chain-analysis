[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
ADT stakers lose signed withdrawals once their key takes real code

Contract: Proxy 0x9146855a5187cd04951330b580cef9da8df6bbeb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x9146855a5187cd04951330b580cef9da8df6bbeb#code)

Why this severity: Nothing breaks unless a staker's key takes real code; the staker can still act directly or name a new key.

What happens: This proxy keeps AdToken stakes. A signature from the key a staker registered withdraws that staker's tokens to it, or takes one other action for it. If that key's account takes real code, both signed calls fail; the staker can still make them directly or name a new key.

What the team can do: Name a new signing key, or call directly, before the account holding a staker's key takes real code.

Evidence:
- The unverified [code](https://etherscan.io/address/0x76c131cc28a0edf781c3ec06d090907446ec5c07#code) behind this proxy recovers the signer with ecrecover and requires the key the named staker registered.
- The same [code](https://etherscan.io/address/0x76c131cc28a0edf781c3ec06d090907446ec5c07#code) runs both actions for the caller itself, without a signature, and lets the caller replace its own key.
- This [proxy](https://etherscan.io/address/0x9146855a5187cd04951330b580cef9da8df6bbeb#code) holds 150 base units of ADT (0.00000015 ADT), equal to its recorded total stake.
