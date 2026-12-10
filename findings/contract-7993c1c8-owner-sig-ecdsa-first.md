---
id: contract-7993c1c8-owner-sig-ecdsa-first
format: 2
title: Old owner key still signs for this split after the owner migrates
status: confirmed
severity: LOW
justification: The split takes its owner's ECDSA signature before ERC-1271; one owner call to a keyless owner closes it.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  name: "PullSplit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x98254aedb6b2c30b70483064367f0ba24ca86244#code
  proxy_of: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  copies: 186
  family: "0x5d4e13e48656d23dc90eb39ccd604190b6a67dc53f64575e7b6e204d43299f1f"
  upgradeable: "no"
  admin: "0xa66020f4281df85c371dda88332b60c16568f313"
value:
  usd: 151
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Transfer ownership to an account with no ECDSA key, such as a post-quantum account at a new address.
evidence_level: source
checks:
- id: clone
  bytecode: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  has: "7398254aedb6b2c30b70483064367f0ba24ca862445af4"
  says: the account is a clone that delegates every call to the PullSplit implementation
  for: [proxy_of, name, upgradeable]
- id: name-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/splitters/pull/PullSplit.sol
  line: 17
  has: "contract PullSplit is SplitWalletV2 {"
  says: the implementation is PullSplit
  for: [name]
- id: owner-call
  call: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  fn: owner()(address)
  is: "0xa66020f4281df85c371dda88332b60c16568f313"
  says: the split's owner is 0xa66020f4281df85c371dda88332b60c16568f313
  for: [what, admin, action]
- id: owner-code
  code: "0xa66020f4281df85c371dda88332b60c16568f313"
  is: empty
  says: the owner is a plain address with no code
  for: [what, evidence-3]
- id: owner-nonce
  nonce: "0xa66020f4281df85c371dda88332b60c16568f313"
  min: 1
  says: the owner has sent transactions, so its public key is on chain
  for: [evidence-3, notes]
- id: checker-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/utils/ERC1271.sol
  lines: [50, 54]
  has: "signer: getSigner(), hash: replaySafeHash(hash), signature: signature"
  says: the split answers ERC-1271 by asking OpenZeppelin's SignatureChecker whether the signature is valid for getSigner()
  for: [what, evidence-1]
- id: getsigner-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/splitters/SplitWalletV2.sol
  lines: [131, 132]
  has: "function getSigner() internal view override returns (address) { return owner;"
  says: the signer asked for is the split's owner
  for: [what, evidence-1]
- id: tryrecover-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines: [24, 28]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); return (error == ECDSA.RecoverError.NoError && recovered == signer) || isValidERC1271SignatureNow(signer, hash, signature);"
  says: ECDSA is tried first for the owner's address, and ERC-1271 only if that fails
  for: [what, justification, evidence-1]
- id: warehouse
  call: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  fn: SPLITS_WAREHOUSE()(address)
  is: "0x8fb66f38cf86a3d5e8768f8f1754a24a6c661fb8"
  says: the split's warehouse is 0x8fb66f38cf86a3d5e8768f8f1754a24a6c661fb8
  for: [what, evidence-2]
- id: approve-by-sig
  source: "0x8fb66f38cf86a3d5e8768f8f1754a24a6c661fb8"
  file: src/tokens/ERC6909X.sol
  line: 168
  has: "function approveBySig("
  says: the warehouse grants an approval over an owner's balance on that owner's signature
  for: [what, evidence-2]
- id: warehouse-check
  source: "0x8fb66f38cf86a3d5e8768f8f1754a24a6c661fb8"
  file: src/tokens/ERC6909X.sol
  line: 290
  has: "if (!SignatureChecker.isValidSignatureNow({ signer: _owner, hash: messageHash, signature: _signature })) {"
  says: the warehouse checks that signature with SignatureChecker, which asks a contract owner such as the split through ERC-1271
  for: [what, evidence-2]
- id: deposit-public
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/splitters/pull/PullSplit.sol
  line: 108
  has: "function depositToWarehouse(address _token, uint256 _amount) external pausable {"
  says: anyone can move the split's own balance into its warehouse balance
  for: [what, notes]
- id: deposit-self
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/splitters/pull/PullSplit.sol
  line: 118
  has: "SPLITS_WAREHOUSE.deposit{ value: _amount }({ receiver: address(this), token: _token, amount: _amount });"
  says: the deposit credits the split itself in the warehouse
  for: [notes]
- id: transfer-ownership
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/utils/Ownable.sol
  line: 48
  has: "function transferOwnership(address _owner) public virtual onlyOwner {"
  says: the owner can hand the split to another owner by a direct call
  for: [justification, action]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature asks SignatureChecker, which tries ECDSA.tryRecover of the owner before ERC-1271 (lines 24-28); one transferOwnership to a keyless owner closes it: LOW"
  claims: "46eab4c6f997519a4ad91dcaac1437328f5be4be547265d1d96d232b46b768e1"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x98254aed, verified on Sourcify or Blockscout (#1114)"
  claims: "e2cbddbd43a954d11857bb94fa43740e4589be2389c31b09afa83e96b862b257"
related: []
---

## What happens

This split answers ERC-1271 for itself by asking whether its owner signed, trying ECDSA first. The Splits warehouse grants approvals over the split's balance on such a signature. A quantum attacker who forges the owner's key gets that approval, even after the owner migrates in place.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x98254aedb6b2c30b70483064367f0ba24ca86244#code) tries ECDSA against the owner first, and asks the owner's code through ERC-1271 only if that fails.
- The [warehouse's approveBySig](https://etherscan.io/address/0x8fb66f38cf86a3d5e8768f8f1754a24a6c661fb8#code) grants access to an owner's balance on a signature it checks through ERC-1271 for a contract such as this split.
- The [owner](https://etherscan.io/address/0xa66020f4281df85c371dda88332b60c16568f313) is a plain address that has sent transactions, so its public key is on chain.

## Reviewer notes

### Mechanism

The address is an 89-byte clone of PullSplit `0x98254aed`; its owner is `0xa66020f4` (no code, nonce 10). isValidSignature (ERC1271.sol lines 48-54) asks OpenZeppelin 4.9's SignatureChecker about getSigner(), the owner (SplitWalletV2.sol lines 131-132). That tries ECDSA.tryRecover first (SignatureChecker.sol lines 24-28) and asks ERC-1271 only when recovery fails or names another address. An owner that migrates in place keeps its address, so a signature made with its old ECDSA key still recovers to it and is accepted here. The warehouse `0x8fb66f38` (ERC6909X.sol) grants a spender or operator over an owner's balances in approveBySig (line 168) and temporaryApproveAndCallBySig, after SignatureChecker.isValidSignatureNow on that owner (line 290); for the split, a contract, that ends at the split's isValidSignature. With a forged operator approval, anyone can call the split's public depositToWarehouse (PullSplit.sol line 108), which credits the split itself (line 118), and then move that balance out of the warehouse.

### Checks

- Header facts at block 26,590,000; 186 clones of the post-snapshot proxy rows (#524) run this code. Splits whose owner() is 0 have no signer and nothing to forge; the family's richest split `0xee77666e` is one, so this entry is on the richest split with an owner, `0x7993c1c8` (0.107 ETH, about $151; nothing in the warehouse at the block).
- Rating: the fix is the owner's own call, transferOwnership (Ownable.sol line 48) to an account with no ECDSA key, or moving the balance out with execCalls: one known party changes a setting.
- Ruled out: the owner's direct calls (execCalls, transferOwnership) recover no signature; this entry is only the ERC-1271 path. Before the owner migrates, its key also controls the split directly, which is the owner's own key, not this contract's check.
- Related: `contract-7993c1c8-signed-shortcut-lost` is this split's EIP-8151 notice for the same path.

### History

- 2026-12-09: filed for #553 (lead's request): the owned splits of family `0x5d4e13e4` accept the owner's ECDSA signature before ERC-1271.
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
