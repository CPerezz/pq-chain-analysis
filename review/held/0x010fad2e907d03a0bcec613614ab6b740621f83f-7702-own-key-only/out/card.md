[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDT account's own signatures stop counting if it moves to real code

Contract: unnamed 0x010fad2e907d03a0bcec613614ab6b740621f83f
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $1, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xb8d88407e877f2573cd438874c4b4f8b7bc5486a#code)

Why this severity: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.

What happens: This account sends USDT through an EIP-7702 delegation, only on a signature that recovers to the account itself. The delegation keeps working; as real code, its key would recover nothing and it could not send, so its 0.51 USDT would be locked.

What the team can do: Keep the EIP-7702 delegation, or move the USDT out, before this account takes real code.

Evidence:
- [transfer and transferBatch](https://etherscan.io/address/0xb8d88407e877f2573cd438874c4b4f8b7bc5486a#code) move USDT only when ECDSA recovers the account's own address.
- The [account](https://etherscan.io/address/0x010fad2e907d03a0bcec613614ab6b740621f83f) delegates to this logic, has run 4 signed transfers and holds about 0.51 USDT.
