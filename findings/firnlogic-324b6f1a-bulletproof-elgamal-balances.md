---
id: firnlogic-324b6f1a-bulletproof-elgamal-balances
format: 2
title: Older Firn logic pays withdrawals on BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "FirnBase trusts no logic address at all; nothing can currently be taken through this withdrawal proof."
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  name: "FirnLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x324b6f1aa034433fc4135e4a59115d29c6e01605#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: "Leave FirnBase's logic unset, or point it only at a post-quantum verifier if it is ever reactivated."
evidence_level: source
checks:
- id: withdraw
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: FirnLogic.sol
  line: 233
  has: "function withdraw(bytes32[N] calldata Y, bytes32[N] calldata C, bytes32 D, bytes32 u, uint64 epoch, uint32 amount, uint32 tip, bytes calldata proof, a"
  says: withdraw pays out on a proof
  for: [what, evidence-1]
- id: base
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: FirnLogic.sol
  line: 21
  has: "FirnBase immutable _base;"
  says: the logic acts on a fixed base contract that holds the funds
  for: [what, notes]
- id: ecadd
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: Utils.sol
  line: 85
  has: "if iszero(staticcall(gas(), 0x06, location, 0x80, r, 0x40)) {"
  says: the proofs use the BN254 addition precompile
  for: [what]
- id: gens
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: InnerProductVerifier.sol
  line: 21
  has: "Utils.Point memory gTemp = Utils.mapInto(\"g\");"
  says: the proof generators are hashed onto BN254, with no trusted setup
  for: [what, notes]
- id: base-addr
  source: "0x324b6f1aa034433fc4135e4a59115d29c6e01605"
  file: FirnLogic.sol
  line: 44
  has: "constructor(address payable base_, address deposit_, address transfer_, address withdrawal_) {"
  says: the immutable base address is a constructor argument, not a storage read
  for: [notes]
- id: base-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"]
  is: "0"
  says: this logic's own FirnBase (from its constructor args) holds no ETH
  for: [notes]
- id: base-logic
  storage: "0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"
  slot: "1"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: FirnBase's trusted logic address (slot 1) is unset; its onlyLogic functions revert for every caller
  for: [justification, action]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This older Firn logic contract pays confidential withdrawals from its base contract on a Bulletproof and Sigma
proof over BN254, with no trusted setup. Whoever finds a discrete log between the proof's generators opens a balance
two ways and withdraws more than was deposited.

## Evidence

- In the [verified source](https://etherscan.io/address/0x324b6f1aa034433fc4135e4a59115d29c6e01605#code), withdraw checks the withdrawal proof and pays from the immutable base; the generators are hashed onto BN254.

## Reviewer notes

### Mechanism

FirnLogic (FirnLogic.sol) runs deposit, transfer and withdraw against an immutable FirnBase that holds the ETH; the
proofs (InnerProductVerifier, Utils: ecAdd 0x06, ecMul 0x07) rest on discrete logs. FirnBase's address
(0x047a...8375) comes from this logic's own constructor arguments (Sourcify's canonical constructorArguments, not
Blockscout's auto-decode, which is misaligned for this contract); it is the same FirnBase the sibling card
firnlogic-853ea684 uses (identical constructor args). FirnBase gates every state-changing function (pay, setAcc,
setPending, ...) with `onlyLogic`, checking `msg.sender == _logic`; at the block, `_logic` (storage slot 1) is the
zero address, so no contract -- this one, the current Firn proxy's logic, or any other -- can call them, and
FirnBase itself holds 0 ETH. The current Firn proxy 0x6cb5...b701 (its own card, firn-6cb5b67e) points to a
different implementation (0x30fb...44ca) than either of these two retired FirnLogic addresses.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts; FirnBase's balance and slot 1.
- Sourcify's `transformationValues.constructorArguments` for this address (the canonical, non-misaligned decode).
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (this is not the proxy's current logic,
  and FirnBase trusts no logic address at all); rated LOW (nothing takeable now), confirmed.
