[HIGH] Breaks when another party migrates · candidate  (as of 2026-11-18)
Gluon spot exits stop if the operator's account takes real code

Contract: SpotLogic 0x2d627ff93d32f5febb04d68409a889895b4aef2d · project gluon
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code)

Why this severity: Halted-app exits recheck old operator signatures; no upgrade runs while off, so funds lock.

What happens: Gluon's spot app is switched off; users take their funds back by showing a balance entry the operator signed before the halt. If the operator account takes real code, those signatures no longer recover and the app's 6.56 ETH stays locked.

What the team can do: Keep the operator account 0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8 free of real code until every user has exited the halted app.

Evidence:
- [exitOnHalt](https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code) accepts only an entry whose recovered signer is the stored operator.
- [upgrade](https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code) runs only while the app is on, and the app is off at the block.
