[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
The Compact Emissary: rotate an ECDSA signer before it takes real code

Contract: Proxy 0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code)

Why this severity: Breaks only if a sponsor's stored signer moves its own account to real code; the sponsor can store a new signer first.

What happens: This proxy runs The Compact Emissary 0x6d104cb9, which has its own card. setConfig lets any sponsor store an ECDSA signer for itself. Once that signer's account takes real code its signatures fail; an EIP-7702 delegation keeps working. No config is set here yet.

What the team can do: Tell sponsors to store a new signer with setConfig before a stored signer's account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) compares an ECDSA recovery with the sponsor's stored signer; [setConfig](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) stores it.
- No EmissaryConfigUpdated logs on [this proxy](https://etherscan.io/address/0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263#code) from block 24,534,681 to 26,438,999.
