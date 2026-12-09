---
id: firnlogic-853ea684-bulletproof-elgamal-balances
format: 2
title: Older Firn logic pays withdrawals on BN254 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "FirnBase accepts calls only from another address (an account, 0xfc6b83ea) that its owner Safe set, not from this one."
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x853ea6841c8e49a8e70d70cac6456de1bc6b0609"
  name: "FirnLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x853ea6841c8e49a8e70d70cac6456de1bc6b0609#code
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
action: "Point FirnBase's logic only at a contract whose proofs are post-quantum, never back at this one."
evidence_level: source
checks:
- id: withdraw
  source: "0x853ea6841c8e49a8e70d70cac6456de1bc6b0609"
  file: FirnLogic.sol
  line: 234
  has: "function withdraw(bytes32[N] calldata Y, bytes32[N] calldata C, bytes32 D, bytes32 u, uint64 epoch, uint32 amount, uint32 tip, bytes calldata proof, a"
  says: withdraw pays out on a proof
  for: [what, evidence-1]
- id: base
  source: "0x853ea6841c8e49a8e70d70cac6456de1bc6b0609"
  file: FirnLogic.sol
  line: 21
  has: "FirnBase immutable _base;"
  says: the logic acts on a fixed base contract that holds the funds
  for: [what, notes]
- id: ecadd
  source: "0x853ea6841c8e49a8e70d70cac6456de1bc6b0609"
  file: Utils.sol
  line: 85
  has: "if iszero(staticcall(gas(), 0x06, location, 0x80, r, 0x40)) {"
  says: the proofs use the BN254 addition precompile
  for: [what]
- id: gens
  source: "0x853ea6841c8e49a8e70d70cac6456de1bc6b0609"
  file: InnerProductVerifier.sol
  line: 21
  has: "Utils.Point memory gTemp = Utils.mapInto(\"g\");"
  says: the proof generators are hashed onto BN254, with no trusted setup
  for: [what, notes]
- id: base-addr
  source: "0x853ea6841c8e49a8e70d70cac6456de1bc6b0609"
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
- id: logic-slot
  storage: "0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"
  slot: "3"
  is: "0x000000000000000000000000fc6b83ea4023edc4b185ae438e75e5e802b84fce"
  says: FirnBase's trusted logic (slot 3) is a different address, not this one
  for: [justification, action]
- id: logic-decl
  source: "0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"
  file: FirnBase.sol
  line: 10
  has: "address _logic;"
  says: FirnBase inherits EpochTree (root/blackHeight pack slot 0, nodes mapping slot 1), so _owner is slot 2 and _logic is slot 3, not slot 1
  for: [justification, notes]
- id: owner-slot
  storage: "0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"
  slot: "2"
  is: "0x000000000000000000000000a14664a2e58e804669e9ff1dfbc1bd981e13b0dc"
  says: FirnBase's owner (slot 2), who alone can repoint _logic via administrate
  for: [justification, action]
- id: administrate-gate
  source: "0x047ad931277c2cac84b3204dfa94c3bdf5fb8375"
  file: FirnBase.sol
  line: 41
  has: "function administrate(address owner_, address logic_) external onlyOwner {"
  says: only the owner can repoint _logic, and only together with (re)setting the owner
  for: [justification, action]
- id: owner-is-safe
  call: "0xa14664a2e58e804669e9ff1dfbc1bd981e13b0dc"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: FirnBase's owner is a 2-of-2 Gnosis Safe, a known operator
  for: [justification, action]
- id: safe-nonce
  call: "0xa14664a2e58e804669e9ff1dfbc1bd981e13b0dc"
  fn: "nonce()(uint256)"
  is: "71"
  says: the owner Safe has executed 71 transactions, not dead
  for: [justification]
- id: logic-is-account
  code: "0xfc6b83ea4023edc4b185ae438e75e5e802b84fce"
  is: empty
  says: "the address FirnBase trusts as its logic is a plain account, not a contract"
  for: [justification, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (FirnLogic.sol:234) pays via _base.pay, setAcc, setPending, all onlyLogic on the shared FirnBase; slot 3 there holds an EOA, not this contract, so those calls revert today"
  claims: "9c7171ccfcd520c427362d9b8965eced10422be71b0ab43150c2f69a239e4e22"
related: []
---

## What happens

This older Firn logic contract pays confidential withdrawals from its base contract on a Bulletproof and Sigma
proof over BN254, with no trusted setup. Whoever finds a discrete log between the proof's generators opens a balance
two ways and withdraws more than was deposited.

## Evidence

- In the [verified source](https://etherscan.io/address/0x853ea6841c8e49a8e70d70cac6456de1bc6b0609#code), withdraw checks the withdrawal proof and pays from the immutable base; the generators are hashed onto BN254.

## Reviewer notes

### Mechanism

FirnLogic (FirnLogic.sol) runs deposit, transfer and withdraw against an immutable FirnBase that holds the ETH; the
proofs (InnerProductVerifier, Utils: ecAdd 0x06, ecMul 0x07) rest on discrete logs. FirnBase's address
(0x047a...8375) comes from this logic's own constructor arguments (Sourcify's canonical constructorArguments, not
Blockscout's auto-decode, which is misaligned for this contract); it is the same FirnBase the sibling card
firnlogic-324b6f1a uses (identical constructor args). FirnBase (`contract FirnBase is EpochTree`) gates every
state-changing function (pay, setAcc, setPending, ...) with `onlyLogic`, checking `msg.sender == _logic`; EpochTree
packs root/blackHeight into slot 0 and its `nodes` mapping into slot 1, so FirnBase's own `_owner` is slot 2 and
`_logic` (FirnBase.sol 10) is slot 3, not slot 1. At the block, slot 3 holds 0xfc6b83ea4023edc4b185ae438e75e5e802b84fce
-- an account with no code, not this contract or the sibling card's -- so this FirnLogic's calls are refused and nothing can
be taken through its proof here. `_logic` is set only via `administrate` (FirnBase.sol 41, onlyOwner), and the
owner (slot 2) is a 2-of-2 Gnosis Safe (0xa146...3b0dc, 71 executed transactions) that could repoint it back here;
that keeps this LOW (one known operator's setting), not a stronger guarantee. The current Firn proxy 0x6cb5...b701
(its own card, firn-6cb5b67e) points to a different implementation (0x30fb...44ca) than either of these two retired
FirnLogic addresses.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts; FirnBase's slots 2 and 3.
- Sourcify's `transformationValues.constructorArguments` for this address (the canonical, non-misaligned decode).
- Activity from XATU traces, grouped by call type.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; closed the question (this is not the proxy's current logic,
  and FirnBase trusts no logic address at all); rated LOW (nothing takeable now), confirmed.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1 after a model-check rejection: slot 1 is EpochTree's `nodes`
  mapping, not `_logic`; `_logic` is slot 3 (FirnBase.sol 10) and holds 0xfc6b83ea..., which FirnBase accepts
  instead. Conclusion unchanged (FirnBase trusts another logic, not this one); rated LOW unchanged.
- 2026-12-09: corrected for #666 by CPerezz:01a257f1 after a second model-check rejection: 0xfc6b83ea is a plain
  account, not a logic contract, and `_logic` is set, so the action no longer says to leave it unset. LOW unchanged.
