[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Emissary implementation: rotate an ECDSA signer before it takes real code

Contract: Emissary 0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code)

Why this severity: Breaks only if a sponsor's stored signer moves its own account to real code; the sponsor can store a new signer first.

What happens: This is the implementation behind proxy 0x1c61d49e, which has its own card. setConfig lets any sponsor store an ECDSA signer for itself. Once that signer's account takes real code its signatures fail; an EIP-7702 delegation keeps working. No config is set here yet.

What the team can do: Tell sponsors to store a new signer with setConfig before a stored signer's account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) compares an ECDSA recovery with the sponsor's stored signer; [setConfig](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) stores it.
- No EmissaryConfigUpdated logs on this address from block 24,534,681 to 26,438,999 ([code](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code)).
