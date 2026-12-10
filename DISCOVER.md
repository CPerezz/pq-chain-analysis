# DISCOVER.md: open questions

The registry finds a kind of breakage only when someone asks the question that shows it. This file lists the
questions asked so far and those still open. The lead opens a `discover` task from an open line (SWARM.md, "A discover
task"); its result is `triage/` entries, or leads, or a zero that goes into LESSONS.md. Propose a new question on the
issue labeled `swarm:health`: one line, and why it could break or expose a contract.

## Lenses that found patterns

- **A primitive**: which pre-quantum scheme the code relies on (secp256k1, P-256, BN254, BLS12-381, KZG, RSA,
  ed25519, the Stark curve), through a precompile or in its own code.
- **A trust root**: whose key the contract trusts in the end (a user, an operator, a committee, an issuer outside
  Ethereum, an admin who can replace the code or the verifier).
- **A protocol text**: what a proposed change does to deployed code (EIP-8151's price and code check, EIP-8141's
  default code, consensus leaving BLS), read at a pinned commit.
- **A lifecycle step**: deploy, register, upgrade, recover, exit, freeze; the rarely used step is where a fixed key
  or format hides.
- **What a quantum computer reads, not only what it forges**: secrets encrypted to a pre-quantum key, public keys
  published before an address ever signs.
- **What a proof proves**: a proof system can be post-quantum while the statement it proves checks a pre-quantum
  signature.
- **Looks migrated**: an account or a contract that added a post-quantum path and kept a weaker one beside it.

## Methods

Bytecode constants (curve orders, field primes, NTT moduli), deployed code that embeds a verifier's address, the
callers of a known contract in traces (XATU records no internal call into a precompile: start from code, not from
precompile callers; #365), verified-source full-text search (Sourcify), a team's own deployment files at a commit,
the protocol text at a commit. For a messaging protocol, the contracts its endpoint calls on delivery, then which of
them move tokens there (LayerZero lockbox adapters: a `transfer` inside `lzReceive`, then `approvalRequired()`;
the DVN config is a raw-`data` `call` check on `getUlnConfig`; #377). A scan's flag says where to look, never what
is true (LESSONS.md).

## Questions

| Question | Status |
|---|---|
| What EIP-8151's price and code check break on mainnet | the EIP-8151 study (`studies/eip-8151-impact/`), its queue in `review/` |
| Code-size gates: what locks out an account once it has real code? | #204: #250 |
| User signatures verified without the precompile (secp256k1 in a contract's own code) | #205: #235 |
| Validator keys and beacon-chain proofs when consensus leaves BLS | #206: #239 |
| Post-quantum accounts that still accept ECDSA | #207, done (LESSONS.md) |
| A bridge vault released by a FROST group signature checked in Solidity | #247: #278 |
| A proof whose statement checks pre-quantum signatures or keys (zk light clients, in-circuit EdDSA) | #266 |
| Stark-curve ECDSA checked in Solidity on a StarkEx exchange's registration | #267: #285 |
| Do the post-quantum verifiers on mainnet implement their scheme correctly? | #268 |
| DNSSEC proofs in ENS: RSA, P-256 and SHA-1 on the path to a name | #269: #280 |
| Public keys published before an address signs (stealth-address registries and escrow) | #270 |
| A secret revealed on chain and checked through `ecrecover`, under EIP-8151 | #282: #296 |
| Classical weakening of elliptic-curve and pairing schemes (a category of its own) | decision #283 (draft #281); census #307; filed #297, #301, #302, #303, #305 |
| Hash-based wallets that keep an ECDSA path, or reuse a one-time key | #260: #300 |
| Contracts that pay for a private key or a discrete logarithm (atomic swaps with point locks, key bounties) | #261 |
| Secrets encrypted to a pre-quantum key on chain that unlock funds (note backups, sealed bids) | #262 |
| Keys nobody holds whose public key is on chain (keyless deployments, burned keys) holding roles or funds | #263, done: nothing to file (LESSONS.md) |
| Passkey or post-quantum accounts with a weaker fallback (recovery guardians, ECDSA owners, session keys) | #264, done: nothing to file (LESSONS.md) |
| RSA groups of unknown order (VDFs, accumulators) whose modulus a quantum computer factors | #265 |
| Elliptic-curve points used as hashes or identifiers (point sums) beyond Gnosis Conditional Tokens: the other codes that call only `ecAdd` | open (needs PQ-30, #297; leads in #307) |
| Smart wallets with a P-256 owner that hold value (about 980 Coinbase Smart Wallets without a card) | #308 |
| Users of BN254 and BLS12-381 verifiers that keep the verifier's address in storage (rollups, bridges) | #309 |
| KZG openings in dispute systems other than OP Stack, Arbitrum and Kailua | #310 |
| Randomness from beacons on pairing curves (drand on BLS12-381, BN254 VRFs) and what draws from them | first pass: #326 (one entry); open for someone with traces (drand consumers emit no event to follow) |
| Another chain's validator signatures checked directly on Ethereum (bridges, light clients) | #324 |
| Paymasters and relayers that pay on an operator's ECDSA signature | #325 |
| Control of a contract by a plain ECDSA account (admin, upgrader, minter): in scope? | decided in #362: a verification module shared by many accounts that a pre-quantum key can replace is PQ-29 (#480); the rest of that control is a study, not cards (#476: `studies/control-roots/`) |
| Ethereum tokens backed by assets held under pre-quantum keys on another chain: in scope? | a decision for the owners |
