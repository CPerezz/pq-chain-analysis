[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant presale's whitelist signer must rotate before taking real code

Contract: reunitPresale 0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code)

Why this severity: Breaks only if a signer moves to real code; the owner can replace it. No signer is set today.

What happens: This presale takes stablecoin deposits only with a whitelist signature from one stored signer, which the owner can replace. It is dormant: no signer is set and the sale is closed. A signer whose account takes real code would stop counting; an EIP-7702 delegation still works.

What the team can do: Replace the whitelist signer with updateDAOSigner before that signer's account moves to real code.

Evidence:
- [isWhitelisted](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code) compares the ECDSA-recovered address with the stored signer; buyPresale requires it.
- [updateDAOSigner](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code) lets the owner, a plain address that has sent 32 transactions, replace the signer.
- In the [contract](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc), the signer, the sale flag and the deposit total are all zero.
