[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Frenly Flyz lost-fly recovery ends if its fixed signer takes real code

Contract: FLYDrop 0x69eedf1adff4cffcef446a055cb891973b8a8adf
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $60, the operator's own
Activity: 32 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code)

Why this severity: Breaks only if the holder of the fixed signing key moves that account to real code; nothing else changes it.

What happens: Frenly Flyz lets a pass holder restore a lost fly with a signature from a key fixed in the code. If that key's account takes real code, recoverLostFly reverts for everyone; an EIP-7702 delegation keeps working. The owner can still move flies with adminTransfer until it calls finishAirdrop.

What the team can do: Keep the signing key 0x87a7...d91f free of real code (an EIP-7702 delegation works); the contract cannot replace it.

Evidence:
- [recoverLostFly](https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code) requires the recovered signer to equal the constant 0x87A7219276164F5740302c24f5D709830f4Ed91F.
