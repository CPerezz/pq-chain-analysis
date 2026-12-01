[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Forged KZG blob openings add nothing: this validium's operator can skip blobs

Contract: unnamed 0x6666db78b94fce223c618a7082db8ebf77f01a1b
Found by: top-callers-classification · Relies on blob data commitments (KZG) whose setup a quantum computer could break.
Holds in ETH and priced tokens: $1, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x4942ef72c90b5cbcdfa7a015b27d2976d7f0bcfcf08a3b11e7b5117f21fa64f1.sol)

Why this severity: Only the operator posts batches, and it can already post one without blobs, so a forged opening adds nothing.

What happens: This validium, whose one batch was posted on 4 March 2026, holds 1 USDT deposited for its operator, its only registered user. Only the operator posts batches, and blob openings are checked only when a batch carries them, so a quantum-forged opening gains it nothing it lacks today.

What the team can do: Post batches without blob openings once the KZG setup can be forged; postBatch already accepts them.

Evidence:
- [postBatch](https://etherscan.io/address/0x6666db78b94fce223c618a7082db8ebf77f01a1b#code) calls the point-evaluation precompile per blob and requires the BLS modulus back; it reverts for any caller but the operator.
- [postBatch](https://etherscan.io/address/0x6666db78b94fce223c618a7082db8ebf77f01a1b#code) runs that opening check only when the batch's openings field is not empty.
- [addrOf](https://etherscan.io/address/0x6666db78b94fce223c618a7082db8ebf77f01a1b#code) maps the only registered user to the operator, and the contract holds 1 USDT.
