[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo clone wallet locks its ETH only once all three signers get real code

Contract: unnamed 0x26aedb99b40466bd5d79d8589898db5e05daa827
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,805, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xf64912b997bbf25a6ebba8983c6560064eee9aa0387c466a202467f4436b7cb2.sol)

Why this severity: Every payout needs one signer's ECDSA signature and no signer can be replaced; it locks once all three have real code.

What happens: A 47-byte proxy forwards every call to a fixed BitGo implementation holding this wallet's signer list. It pays out when a fixed signer calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; a delegation keeps working.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The proxy](https://etherscan.io/address/0x26aedb99b40466bd5d79d8589898db5e05daa827#code) delegates to 0x3fcc636d, whose sendMultiSig gates on isSigner(msg.sender), recovers a second signer and requires it to differ from the caller.
- [Signer 2](https://etherscan.io/address/0xb1790627bde4bd577119fdb44be185644d8c8981) holds no code and has sent 61 transactions; the wallet holds 1.0 ETH.
