[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Presale mint stops if the presale signer's account takes real code

Contract: SHAPENINJAS 0x04c38d6520617cc609e72baf7c26b2b3e8e141c5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x04c38d6520617cc609e72baf7c26b2b3e8e141c5#code)

Why this severity: Nothing breaks unless the presale signer's account takes real code; the owner can replace that key first.

What happens: SHAPE NINJAS lets allowlisted buyers mint in a presale only with a pass signed by one stored presale signer key. The presale is off at this block, and the owner can reopen it. If the signer's account takes real code, passes stop counting; an EIP-7702 delegation keeps working.

What the team can do: Replace the presale signer with setPresaleSignerAddress before its account takes real code or the presale reopens.

Evidence:
- [presaleMint](https://etherscan.io/address/0x04c38d6520617cc609e72baf7c26b2b3e8e141c5#code) accepts a pass only if ECDSA recovers the stored signer; the owner can replace it with setPresaleSignerAddress.
