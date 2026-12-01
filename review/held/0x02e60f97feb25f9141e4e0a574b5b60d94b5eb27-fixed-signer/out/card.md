[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SNP vault locks uncached deposits and reserve if two validators take real code

Contract: SNPBridgeReleaseVault 0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' and the operator's
Activity: 100 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code)

Why this severity: Breaks only if validators move their own accounts to real code; the set is fixed and the vault has no upgrade.

What happens: The vault pays SNP deposits and frees its reserve only on headers sealed by 3 of 4 validators fixed in the code. Once two validators' accounts take real code, no new header can be proven. Deposits under roots cached before still pay; other deposits and the company's surplus (31,331 SNPAD held) lock.

What the team can do: Keep at least three of validators V0-V3 without real code on Ethereum (an EIP-7702 delegation keeps working) while this vault pays.

Evidence:
- [_checkSeals and _validatorBit](https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code) recover each seal and accept only the immutables V0 to V3.
