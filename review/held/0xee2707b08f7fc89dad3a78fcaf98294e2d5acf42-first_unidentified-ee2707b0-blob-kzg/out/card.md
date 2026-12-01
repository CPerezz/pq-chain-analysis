[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Forged KZG blob openings add nothing: this validium's operator can skip blobs

Contract: unnamed 0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42
Found by: top-callers-classification · Relies on blob data commitments (KZG) whose setup a quantum computer could break.
Holds in ETH and priced tokens: $1, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x523eda304c4352d23ed2d2c49fb5be60c36149aa5ce801e92c60917949931c10.sol)

Why this severity: Only the operator posts batches, and it can already post one without blobs, so a forged opening adds nothing.

What happens: This validium, whose one batch was posted on 5 March 2026, holds 1 USDT deposited for its operator, its only registered user. Only the operator posts batches, and blob openings are checked only when a batch carries them, so a quantum-forged opening gains it nothing it lacks today.

What the team can do: Post batches without blob openings once the KZG setup can be forged; postBatch already accepts them.

Evidence:
- [postBatch](https://etherscan.io/address/0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42#code) calls the point-evaluation precompile per blob and requires the BLS modulus back; it reverts for any caller but the operator.
- [postBatch](https://etherscan.io/address/0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42#code) runs that opening check only when the batch's openings field is not empty.
- [addrOf](https://etherscan.io/address/0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42#code) maps the only registered user to the operator, and the contract holds 1 USDT.
