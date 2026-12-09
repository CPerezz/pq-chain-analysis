---
id: curve-precompile-census
title: "Which mainnet code relies on curves weaker than Ethereum's own keys (BN254, BLS12-381, KZG, P-256, Ed25519, RSA), who runs it, and which of it the registry has"
authors: [CPerezz]
status: published
started: 2026-12-09
published: 2026-12-09
topic: pre-quantum-exposure
code:
  - https://gist.github.com/CPerezz/07a60a694d4258f703f13d086b27adc7/1af8337ed971bf61285d31167a2ffe5ab16a795e
---

## Goal

In December 2026 the Ethereum Foundation advised to treat BN254 as insecure even against classical attackers, and the
NSA's advisory and the AI labs' statement put other elliptic curves and pairings in doubt (#283). Which deployed code
relies on those primitives, which accounts run it, what they hold, and which of them the registry already has? The
answer is a work list: where cards are missing, and which kinds of use no pattern describes yet.

## Setup

- Code: every runtime code a reth archive node held at block 26,438,999 (2026-11-18), 3,039,017 codes, with the
  per-code facts of the EIP-8151 study's static scanner (`studies/eip-8151-impact`): every call instruction's constant
  targets, and named curve constants in any spelling (BN254 field and group orders, BLS12-381's, P-256's prime, order
  and generator, Ed25519's prime and order).
- Accounts: the study's table of accounts alive at that block with their code hash, its proxy table (EIP-1967, beacon,
  EIP-1822, ZeppelinOS and clones, implementation code hash), and its table of EIP-7702 delegations at that block.
- Value: ETH, USDC, USDT, DAI, WETH and WBTC read at block 26,438,999 through Multicall3 for every account outside
  P-256 (21,193); the EIP-8151 study's valuation (ETH and priced tokens) for P-256 wallets and EIP-7702 accounts.
- Registry: `findings/`, `triage/` and `review/data/rows.jsonl.gz` at `origin/main` of 2026-12-09.
- secp256k1 is out of scope: it is the account keys' own curve, and the EIP-8151 study covers `ecrecover`.

## Procedure

| Step | Script | What it does |
|---|---|---|
| 1 | `census_codes_accounts.py` | Flags a code that calls `0x05`-`0x11` or `0x100` with a constant target, or embeds a named curve constant; finds the accounts that run it directly, the proxies whose implementation it is, the EIP-7702 accounts delegated to it, and the accounts whose code names one of those as a constant (a verifier kept as an immutable) |
| 2 | `balances.py` | ETH and five tokens at the block, 400 addresses per `aggregate3` call, one call at a time |
| 3 | `summarize.py` | Classifies each code by its strongest primitive (BN254 precompiles, BLS12-381 precompiles, KZG, P-256, Ed25519, then constants only, then `modexp` alone), joins the registry, writes `results/` |

## Reproduce

On the machine that holds the EIP-8151 study's data: `python census_codes_accounts.py` in its root (DuckDB, PyArrow;
6 GB, a few minutes), then `python balances.py <archive node> 26438999 addrs.csv balances.csv` (eth-abi; about a minute
through one node), then `python summarize.py <registry checkout>`.

## Results

4,411 codes qualify. 5,843 accounts run one directly, 253,905 proxies point to one, 224,108 EIP-7702 accounts delegate
to one, and 278,674 accounts name one in their code. Of the direct and proxy accounts, 306 are in the registry.

| Primitive | Codes | Accounts (direct, proxy) | In the registry | Held (ETH; USDC+USDT+DAI; WETH) |
|---|---|---|---|---|
| BN254 precompiles (`0x06`-`0x08`) | 2,371 | 2,960, 207 | 173 | 3; $56.5M; 22,296 |
| BN254 constants only | 819 | 1,346, 82 | 24 | 807; $7.3M; 30 |
| P-256 | 466 | 513, 253,514 | 52 | study valuation: $17.5M |
| `modexp` only | 456 | 585, 71 | 34 | 491; $26k; 0 |
| KZG point evaluation (`0x0a`) | 155 | 273, 17 | 11 | 30,851; $463M; 0 |
| BLS12-381 precompiles | 68 | 102, 8 | 7 | 3; $885k; 0 |
| Ed25519 | 25 | 28, 3 | 1 | 0.2; 0; 0 |
| BLS12-381 constants only | 21 | 21, 1 | 0 | 1; 0; 0 |

`results/by_primitive.csv` has the full table, `results/codes.csv.gz` every code with an example account,
`results/not_in_registry_holding_value.csv` the accounts outside P-256 that hold value and have no card, entry or row,
and `results/eip7702_p256_delegates.csv` the delegations.

What the numbers say:

- **Verifiers hold nothing; their users do.** A BN254 verifier is its own contract, so the value sits in the contracts
  that call it. Tornado Cash's four ETH pools hold 306,226 ETH and three 0xbow Privacy Pools about $7M in stablecoins
  and 700 ETH, and both are filed on their verifiers with `value.usd: 0` and `basis: held`: ordered by value, the
  largest BN254 exposure on mainnet, the one the Ethereum Foundation's warning names, comes last. `basis: escrow` with
  the pools' holdings would put it first (#299).
- **P-256 is mostly smart wallets.** Coinbase Smart Wallet (89,295 proxies on v1, 54,030 on v1.1; 990 hold $1,000 or
  more), an unverified "SmartWallet 1.0.0" logic (107,594 proxies, 6,864 delegations), and four Uniswap Calibur
  delegates (207,301 EIP-7702 accounts, $70.6M). Accepting a P-256 key is opt-in: in samples of the accounts holding
  $1,000 or more, 0 of 3,560 Calibur accounts and 0 of 308 `SmartWalletEntry` accounts had registered one. Registering
  a passkey makes an account as weak as P-256. Twelve wallets that do have a P-256 owner: #303.
- **KZG decides disputes.** The point-evaluation precompile is called by OP Stack's `PreimageOracle`, Arbitrum's
  `OneStepProverHostIo` and Kailua's fault-proof game to load blob data during a dispute, where a forged opening
  changes the verdict. The registry's KZG cards were all rollups' own data-availability checks; five entries: #301 (Kailua's address read was an implementation, not a game in use).
- **A curve used as a hash.** 32 codes call `ecAdd` and no other curve precompile. Gnosis's Conditional Tokens builds
  position IDs as sums of BN254 points: collision resistance rests on discrete logs (PQ-30, proposed in #297).
- **Attestation on P-256.** Taiko's SGX attesters verify Intel's DCAP certificate chain with P-256 (#302).
- **Constants are not exposures by themselves.** BN254's scalar field is also the field of MiMC and Poseidon hashes
  (Tornado's `Hasher`): the "constants only" rows need reading before anything is filed. Seven contracts outside P-256
  that hold or guard value and had no card: #305.

## Limits

- Static: a call counts only when its target is a constant. Code that reaches a curve precompile through a target in
  storage or calldata, or a curve implemented with other constants (BabyJubJub, Pallas and Vesta, the Stark curve), is
  missed.
- Code is as of block 26,438,999; anything deployed since is missed.
- Users of a verifier are found only when they keep its address as a constant (an immutable); a verifier address kept
  in storage hides them. Tornado Cash's pools were found that way; a rollup that stores its verifier was not.
- `modexp` alone cannot tell RSA from curve arithmetic; this census does not read moduli.
- Values outside P-256 count ETH and five tokens only; the study valuation counts only addresses the EIP-8151 study
  valued.
- A flag says where to look, not what is true: nothing here is a finding until it is read and checked.
