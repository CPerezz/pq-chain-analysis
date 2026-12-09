---
id: railgunsmartwallet-c835f725-groth16-unshield
format: 2
title: Second Railgun shielded pool pays out on proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: "A forged proof could empty the pool; the fix takes new circuits and an upgrade by its admin's owner key"
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc835f7252338e1a7a533927c64fc148d6a940c5f"
  name: "RailgunSmartWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc835f7252338e1a7a533927c64fc148d6a940c5f#code
  proxy_of: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3eb5b3409bb444440afcf1b215d520f5be980a77"
value:
  usd: 1625
  whose: users
  basis: held
activity:
  txs_90d: 621
  last:
impact: funds-loss
action: "Prepare post-quantum circuits and verifier, and upgrade the pool through its ProxyAdmin before quantum computers arrive"
evidence_level: source
checks:
- id: pairing
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: Snark.sol
  line: 132
  has: "success := staticcall(sub(gas(), 2000), 8, input, PAIRING_INPUT_WIDTH, out, 0x20)"
  says: the proof check calls the BN254 pairing precompile at address 8
  for: [what, evidence-1]
- id: verifycall
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunLogic.sol
  line: 477
  has: "if (!Verifier.verify(_transaction)) return (false, \"Invalid Snark Proof\");"
  says: a transaction is valid only if its SNARK proof verifies
  for: [what, evidence-1]
- id: unshieldpay
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunLogic.sol
  line: 335
  has: "token.safeTransfer(address(uint160(uint256(_note.npk))), base);"
  says: an unshield sends the pool's ERC20 tokens to the address in the note
  for: [what, evidence-1]
- id: author
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunLogic.sol
  line: 23
  has: "* @author Railgun Contributors"
  says: the verified source names Railgun as its author
  for: [notes]
- id: unshield
  source: "0x51a87ccb1e1cc35013ceb967953edf94815ce923"
  file: RailgunSmartWallet.sol
  line: 115
  has: "RailgunLogic.transferTokenOut(_transactions[transactionIter].unshieldPreimage);"
  says: transact pays out the unshield of each validated transaction
  for: [what, evidence-1]
- id: impl
  storage: "0xc835f7252338e1a7a533927c64fc148d6a940c5f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000051a87ccb1e1cc35013ceb967953edf94815ce923"
  says: the proxy delegates to the RailgunSmartWallet implementation 0x51a8...e923
  for: [notes]
- {"id": "paused", "storage": "0xc835f7252338e1a7a533927c64fc148d6a940c5f", "slot": "0x8dea8703c3cf94703383ce38a9c894669dccd4ca8e65ddb43267aa0248711450", "is": 0, "says": "the proxy's paused flag is false, so transact is open", "for": ["what", "notes"]}
- {"id": "adminslot", "storage": "0xc835f7252338e1a7a533927c64fc148d6a940c5f", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000003eb5b3409bb444440afcf1b215d520f5be980a77", "says": "the proxy's admin is the ProxyAdmin 0x3eb5b340", "for": ["justification", "action", "notes"]}
- {"id": "pupgrade", "source": "0x3eb5b3409bb444440afcf1b215d520f5be980a77", "file": "contracts/proxy/Proxy.sol", "line": 140, "has": "function upgrade(address _newImplementation) external onlyOwner {", "says": "the proxy's admin can upgrade it", "for": ["justification", "action"]}
- {"id": "pa", "source": "0x3eb5b3409bb444440afcf1b215d520f5be980a77", "file": "contracts/proxy/ProxyAdmin.sol", "line": 40, "has": "function upgrade(PausableUpgradableProxy _proxy, address _newImplementation) external onlyOwner {", "says": "the ProxyAdmin's owner can upgrade the proxy", "for": ["justification", "action"]}
- {"id": "paowner", "call": "0x3eb5b3409bb444440afcf1b215d520f5be980a77", "fn": "owner()(address)", "is": "0xd2b485ae13b46cdef62c100ae8430ad63976d0e2", "says": "the ProxyAdmin's owner is the Delegator 0xd2b485ae", "for": ["justification", "notes"]}
- {"id": "delexec", "source": "0xd2b485ae13b46cdef62c100ae8430ad63976d0e2", "file": "contracts/governance/Delegator.sol", "line": 161, "has": "return _contract.call{ value: _value }(_data);", "says": "the Delegator forwards calls from its owner", "for": ["justification"]}
- {"id": "delowner", "call": "0xd2b485ae13b46cdef62c100ae8430ad63976d0e2", "fn": "owner()(address)", "is": "0xf57710ec707cce333df85d2c12b42e17b6f8d8fc", "says": "the Delegator's owner is 0xf57710ec", "for": ["justification", "notes"]}
- {"id": "ownerkey", "code": "0xf57710ec707cce333df85d2c12b42e17b6f8d8fc", "is": "empty", "says": "the Delegator's owner is a key, not a contract", "for": ["justification", "notes"]}
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateTransaction requires Verifier.verify (RailgunLogic 477, pairing at 8) and transact pays unshields (SmartWallet 115); unpaused; ProxyAdmin->Delegator->EOA owner"
  claims: "e8521cd095342879afc7942191168520b0944b11b046a76f0c20ef8bc25af6ac"
related: []
---

## What happens

This Railgun shielded pool, apart from Railgun's main pool, holds its users' tokens and pays out an unshield when a Groth16 proof over BN254 verifies. With the setup's trapdoor a quantum computer forges such proofs and empties the pool. The pool is not paused; its admin's owner key can upgrade it.

## Evidence

- In the [implementation's verified source](https://etherscan.io/address/0x51a87ccb1e1cc35013ceb967953edf94815ce923#code), each spend needs a BN254 Groth16 proof, and an unshield then sends the pool's tokens out.

## Reviewer notes

### Mechanism

A PausableUpgradableProxy (deployed at block 24,702,699 by 0x3674...3e29) delegating to RailgunSmartWallet 0x51a8...e923,
the same Railgun code as the main pool 0xfa70...a4b9 (carded) plus a bundler setting. transact validates each
transaction (RailgunLogic.validateTransaction -> Verifier.verify -> Snark.verify, pairing at 0x08) and pays unshields
with transferTokenOut. 621 calls in the 90 days to the block (XATU).

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.
- Paused slot is 0. Admin slot is the ProxyAdmin 0x3eb5b340, owned by a Delegator 0xd2b485ae, owned by 0xf57710ec, which has no code and has sent no transaction (presumed live): one key can upgrade, so the fix is an upgrade with new circuits. Which team holds that key is not read from the chain.

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: second reading: re-read the pause flag, admin slot and the ProxyAdmin -> Delegator -> key chain at the block, and the verifier and unshield lines; rated MEDIUM at step 3 (fix is a contract upgrade).
