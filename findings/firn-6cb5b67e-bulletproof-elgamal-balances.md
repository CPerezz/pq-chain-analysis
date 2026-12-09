---
id: firn-6cb5b67e-bulletproof-elgamal-balances
format: 2
title: Firn's confidential payments rest on BN254 proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Its balances and withdrawal proofs rest on BN254 discrete logs; a live Safe admin can still upgrade the proxy.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x6cb5b67ebe8af11a8b88d740f95dd1316c26b701"
  name: "Firn"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6cb5b67ebe8af11a8b88d740f95dd1316c26b701#code
  proxy_of: "0x30fb8b05461f2ecb08b70526c61354e9ba2744ca"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa14664a2e58e804669e9ff1dfbc1bd981e13b0dc"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last: 2024-12-26
impact: funds-loss
action: Upgrade to a verifier with no discrete-log assumption before any deposits return, or have users withdraw first.
evidence_level: source
checks:
- id: sigma
  source: "0x7f72b657905f748d55dd4ddc17e893c62499b680"
  file: WithdrawalVerifier.sol
  line: 150
  has: require(locals.c == proof.c, "Sigma protocol failure.");
  says: a withdrawal must satisfy a Sigma-protocol equation before any funds move
  for: [what, evidence-1, justification]
- id: ip-handoff
  source: "0x7f72b657905f748d55dd4ddc17e893c62499b680"
  file: WithdrawalVerifier.sol
  line: 161
  has: _ip.verify(ip, proof.ip, false);
  says: the withdrawal then hands a Bulletproof-style range argument to the shared inner-product verifier
  for: [what, evidence-1]
- id: generators
  source: "0xd37ebb9682d45a758fab34f1b00b10f8eac4ad8a"
  file: InnerProductVerifier.sol
  line: 21
  has: Utils.Point memory gTemp = Utils.mapInto("g");
  says: the shared generator g is derived by hashing a seed onto the curve, not from a trusted setup
  for: [what, evidence-2]
- id: ecadd
  source: "0x30fb8b05461f2ecb08b70526c61354e9ba2744ca"
  file: Utils.sol
  line: 85
  has: if iszero(staticcall(gas(), 0x06, location, 0x80, r, 0x40)) {
  says: point addition calls the BN254 ecAdd precompile
  for: [what, evidence-3]
- id: ecmul
  source: "0x30fb8b05461f2ecb08b70526c61354e9ba2744ca"
  file: Utils.sol
  line: 97
  has: if iszero(staticcall(gas(), 0x07, location, 0x60, r, 0x40)) {
  says: scalar multiplication calls the BN254 ecMul precompile; no call reaches the ecPairing precompile (0x08)
  for: [what, evidence-3]
- id: upgrade-to
  source: "0x6cb5b67ebe8af11a8b88d740f95dd1316c26b701"
  file: ERC1967Proxy.sol
  line: 232
  has: "function upgradeTo(address implementation_) external onlyAdmin {"
  says: the proxy's admin can replace its implementation
  for: [justification, action]
- id: admin-threshold
  call: "0xa14664a2e58e804669e9ff1dfbc1bd981e13b0dc"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: the proxy's admin is a Safe that needs two signatures
  for: [justification, notes]
- id: admin-nonce
  call: "0xa14664a2e58e804669e9ff1dfbc1bd981e13b0dc"
  fn: "nonce()(uint256)"
  is: "71"
  says: that Safe has executed 71 transactions, so it is in use
  for: [justification, notes]
- id: proxy-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x6cb5b67ebe8af11a8b88d740f95dd1316c26b701"]
  is: "0"
  says: the proxy holds no ETH
  for: [notes]
- id: split-base-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"]
  is: "0"
  says: the FirnBase of the split deployment holds no ETH
  for: [notes]
- id: split-base-logic
  storage: "0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"
  slot: "3"
  is: "0x000000000000000000000000fc6b83ea4023edc4b185ae438e75e5e802b84fce"
  says: that FirnBase trusts as its logic an address that is neither FirnLogic deployment
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdraw rests on a Sigma check (WithdrawalVerifier.sol:150) and inner-product proof (:161) over hash-to-curve BN254 generators using only ecAdd/ecMul; impl bytecode embeds those verifiers"
  claims: "fb31e3d396de78a60c06f398fc3827c9c2d38a9a20ae6df1d661a42e69b80fe2"
related:
- firnlogic-324b6f1a-bulletproof-elgamal-balances
- firnlogic-853ea684-bulletproof-elgamal-balances
---

## What happens

Firn holds depositors' ETH as BN254 ElGamal ciphertexts and pays out withdrawals on a Bulletproof range proof plus a Sigma protocol, with no trusted setup. Whoever finds a discrete log between the proof's generators opens a balance two ways and withdraws more than was ever deposited.

## Evidence

- [WithdrawalVerifier](https://etherscan.io/address/0x7f72b657905f748d55dd4ddc17e893c62499b680#code) checks a Sigma protocol then hands its range proof to the inner-product verifier (lines 150, 161).
- [InnerProductVerifier's generators](https://etherscan.io/address/0xd37ebb9682d45a758fab34f1b00b10f8eac4ad8a#code) g and h come from hashing a seed onto the curve (line 21); nobody holds a trapdoor.
- [Utils.sol](https://etherscan.io/address/0x30fb8b05461f2ecb08b70526c61354e9ba2744ca#code) calls only the BN254 ecAdd and ecMul precompiles (lines 85, 97); no ecPairing is used anywhere.

## Reviewer notes

### Mechanism

Firn is a Zether-style confidential pool: `register` binds an ElGamal public key `Y = x·g` to a caller with a Sigma
proof of knowledge of `x` (Firn.sol:139-154, a per-account key, not this pattern's break). `deposit`/`transfer` add
plaintext or homomorphically-shifted amounts to each account's pending ElGamal ciphertext `(C, D)` and call
`DepositVerifier`/`TransferVerifier`. `withdraw` (Firn.sol:226-268) recomputes `CLn=acc[0]+C`, `CRn=acc[1]+D` for
every named account, then calls `WithdrawalVerifier.verify` (line 262) with the claimed `amount`. That function runs
a Fiat-Shamir Sigma check (`locals.c == proof.c`, line 150) tying `amount` to the committed balance, then folds the
remaining range argument into an `InnerProductStatement` and calls `InnerProductVerifier.verify` (line 161), a
Bulletproof-style inner-product argument over the same BN254 group, with `gs`/`hs` generators from the same
hash-to-curve construction (InnerProductVerifier.sol:21-29). No path here ever calls the BN254 pairing precompile
(0x08); Utils.sol only wraps `ecAdd` (0x06, line 85) and `ecMul` (0x07, line 97). Soundness of the Sigma check and
the inner-product argument rest on nobody knowing a discrete logarithm between `g`, `h` and `gs`/`hs`: with one, an
attacker satisfies both checks for a balance larger than any real deposit, and `withdraw` pays it out (line 267).
Separately, the discrete log of an account's own key `x` decrypts that account's ElGamal balance, past balances
included, which no upgrade undoes.

### Checks

- eth_getCode at block 26,588,000: 1,632 bytes (proxy); implementation 0x30fb8b05461f2ecb08b70526c61354e9ba2744ca,
  admin 0xa14664a2e58e804669e9ff1dfbc1bd981e13b0dc.
- The admin is a Gnosis Safe, 2 owners, threshold 2 (`getOwners()`, `getThreshold()`), nonce 71: live.
- The proxy held 0 ETH at this block: the admin Safe called `pay(address,uint32)` (Firn.sol:85, the "payment
  override" for frozen funds) in block 23,171,120, moving out the 6.153 ETH then held; the last ordinary user
  `withdraw` was block 21,485,300 (2024-12-26).
- Sourcify/Blockscout: proxy and implementation verified as ERC1967Proxy/Firn; InnerProductVerifier,
  TransferVerifier and WithdrawalVerifier verified separately, matching the implementation's constructor arguments.
- Two other raw Firn deployments share this source but are not named by the proxy's implementation slot, and show
  0 transactions: dormant, not filed. The split FirnBase/FirnLogic deployment has its own cards (related): its
  FirnBase 0x047a...8375 holds 0 ETH and trusts neither FirnLogic.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for the discrete-log-proof discover task #411; rated MEDIUM because
  the proxy's admin Safe is live and could upgrade the verifier.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the split deployment holds 0 ETH, has its own cards; MEDIUM unchanged.
