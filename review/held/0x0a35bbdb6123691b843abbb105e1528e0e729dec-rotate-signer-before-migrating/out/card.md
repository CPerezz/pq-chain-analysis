[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CyberApe 2077 presale: replace the signer before it moves to real code

Contract: ManeBase 0x0a35bbdb6123691b843abbb105e1528e0e729dec
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code)

Why this severity: Nothing breaks unless the signer's account takes real code; the factory owner can replace that signer first.

What happens: This NFT sale accepts presale mints only with an ECDSA signature from the signer its factory keeps; public sale mints need none. The presale closed in 2022 and the owner can reopen it. A signer whose account takes real code is then refused; an EIP-7702 delegation keeps working.

What the team can do: Replace the factory's signer with setSignaturePublic before its account moves to real code, if the presale is reopened.

Evidence:
- [requireMintSign](https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code) recovers the presale signature with ECDSA and compares it with the factory's signer; it never asks that account.
- [The factory](https://etherscan.io/address/0x5baf93d823328eddca6c3020b9105363a5b26b1a#code) keeps signer 0x1024…1231, an account without code; its owner can replace it with setSignaturePublic.
- The presale ended on 2022-09-30; the public sale mints without a signature, and [setPresaleTimes](https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code) lets the owner reopen the presale.
