[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Permit and relayed deposits stop when a holder's account takes real code

Contract: StaticATokenLM 0x2972e60e3a9036c8068d48d052a5a81dcad2af2b · project dtrinity
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)

Why this severity: A holder whose account takes real code loses the signed approve, deposit and withdraw; the direct calls still work.

What happens: It wraps a dLEND WETH aToken: a holder can approve, deposit, withdraw and redeem directly or by ECDSA signature. A holder whose account takes real code loses those signed paths under EIP-8151; direct calls work, and an EIP-7702 delegation still recovers. No wrapper tokens are outstanding.

What the team can do: Warn holders that permit and relayed deposits stop once their account takes real code; direct approve, deposit and withdraw still work.

Evidence:
- The [contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code) has permit, metaDeposit and metaWithdraw beside direct approve, deposit, withdraw and redeem.
- A permit signed by the holder passes at the block; naming another account reverts INVALID_SIGNER. [Contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)
- Total supply and total assets are zero at the block: no wrapper tokens exist. [Contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)
