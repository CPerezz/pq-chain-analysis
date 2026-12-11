[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Comic presale ticket signer must rotate before its account takes real code

Contract: AmericanApeComics 0x6197042f048122b60b644fc263e7b49fe40e00ef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6197042f048122b60b644fc263e7b49fe40e00ef#code)

Why this severity: Ticket mint trusts one stored key; the owner can replace it. Presale is off and the current comic has no signer set.

What happens: The presale ticket mint accepts a buyer whose ticket is signed by the comic's stored signer key. A signer account that takes real code stops matching; an EIP-7702 delegation keeps working. The owner can replace the key. Presale is off and the current comic has no signer set.

What the team can do: Replace a comic's ticket signer with setComicTicketSigner before moving that signer's account to real code.

Evidence:
- [mintPresaleTicket](https://etherscan.io/address/0x6197042f048122b60b644fc263e7b49fe40e00ef#code) recovers the ticket signature and requires it to equal the stored signer.
