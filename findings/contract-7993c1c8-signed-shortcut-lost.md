---
id: contract-7993c1c8-signed-shortcut-lost
format: 2
title: 0xSplits split owner loses ERC-1271 confirmations once its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; execCalls still runs its direct calls.
category: migration-notice
pattern: PQ-19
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
impact: liveness
action: Call execCalls directly, or make the owner's new code answer ERC-1271 for 0xSplits' message format.
evidence_level: source
checks:
- id: clone
  bytecode: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  has: "7398254aedb6b2c30b70483064367f0ba24ca862445af4"
  says: the account is a clone that delegates every call to the PullSplit implementation
  for: [proxy_of, name, what, upgradeable]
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
  for: [what, evidence-1, admin]
- id: owner-code
  code: "0xa66020f4281df85c371dda88332b60c16568f313"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-nonce
  nonce: "0xa66020f4281df85c371dda88332b60c16568f313"
  is: 10
  says: the owner has nonce 10
  for: [notes]
- id: isvalid-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/utils/ERC1271.sol
  line: 48
  has: "function isValidSignature(bytes32 hash, bytes calldata signature) public view virtual returns (bytes4 result) {"
  says: the split answers ERC-1271 requests about its owner's signature
  for: [what]
- id: checker-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/utils/ERC1271.sol
  lines: [50, 54]
  has: "signer: getSigner(), hash: replaySafeHash(hash), signature: signature"
  says: OpenZeppelin's SignatureChecker is asked whether the signature is valid for the owner
  for: [what, evidence-1]
- id: getsigner-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/splitters/SplitWalletV2.sol
  lines: [131, 132]
  has: "function getSigner() internal view override returns (address) { return owner;"
  says: the signer asked for is the split's own owner
  for: [what, evidence-1]
- id: tryrecover-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines: [24, 28]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); return (error == ECDSA.RecoverError.NoError && recovered == signer) || isValidERC1271SignatureNow(signer, hash, signature);"
  says: ECDSA is tried first for the owner's address, with ERC-1271 as a fallback
  for: [what, evidence-1]
- id: ecrecover-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines: [139, 140]
  has: "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {"
  says: ecrecover returns no address for an owner with real code, which tryRecover reports as an error
  for: [what, evidence-1]
- id: exec-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/utils/Wallet.sol
  line: 68
  has: "if (caller != owner) revert Unauthorized();"
  says: execCalls accepts only a direct call from the owner, with no signature
  for: [evidence-2, action, justification]
- id: exec-owner
  call: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  data: "0xf69e64b2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a66020f4281df85c371dda88332b60c16568f313000000000000000000000000000000000000000000000000017d074e8829200000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa66020f4281df85c371dda88332b60c16568f313"
  is: "0x000000000000000000000000000000000000000000000000000000000195bb300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: the owner can call execCalls directly to move the split's balance
  for: [evidence-2, justification, action]
- id: exec-other
  call: "0x7993c1c87c88a926cedce20535e7a52bac6d8aae"
  data: "0xf69e64b2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a66020f4281df85c371dda88332b60c16568f313000000000000000000000000000000000000000000000000017d074e8829200000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: another address cannot
  for: [notes]
- id: transfer-src
  source: "0x98254aedb6b2c30b70483064367f0ba24ca86244"
  file: src/utils/Ownable.sol
  line: 48
  has: "function transferOwnership(address _owner) public virtual onlyOwner {"
  says: the owner can name a new owner directly
  for: [evidence-2, action]
- id: no-owner-richest
  call: "0xee77666e21c38bab8dd43d4b94065b46110aeba6"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the family's richest split has no owner and so no signer at all
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature tries ECDSA on the owner then ERC-1271 (SplitWalletV2 131-132); execCalls takes a direct owner call; owner 0xa660 plain, all checks ok."
  claims: "723fbc4b7d093f7325ffed2c3fa1785e27e26fd60498f46735f67895d2ff3eff"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x98254aed, verified on Sourcify or Blockscout (#1114)"
  claims: "134fcdde7db6e6610dc248b31e3cd42a2ee29603b8a9147fb71dd46dc7f9e438"
related: []
---

## What happens

This 0xSplits PullSplit answers ERC-1271 requests by trying ECDSA against its owner first, then asking the owner's
own code. If the owner's account takes real code that answers no ERC-1271, confirmations stop; the owner can still
move the balance or hand the split to a new owner directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x98254aedb6b2c30b70483064367f0ba24ca86244#code) tries ECDSA against the owner first, then asks the owner's own code through ERC-1271.
- [execCalls](https://etherscan.io/address/0x98254aedb6b2c30b70483064367f0ba24ca86244#code) accepts only a direct call from the owner, with no signature, and moves the split's balance.

## Reviewer notes

### Mechanism

The address is a 89-byte clone that delegates to PullSplit `0x98254aed`. Its owner, read from the split's owner()
accessor, is `0xa66020f4`, a plain address with nonce 10. isValidSignature (ERC1271.sol line 48) asks OpenZeppelin's
SignatureChecker whether the signature is valid for getSigner() (SplitWalletV2.sol lines 131-132), which returns the
stored owner. SignatureChecker.isValidSignatureNow (lines 24-28 of OpenZeppelin's SignatureChecker 4.9) tries
ECDSA.tryRecover first; under EIP-8151 an owner with real code makes ecrecover return address 0 (ECDSA.sol lines
139-140), which tryRecover reports as an error, so the check falls through to ask the owner's own code through
ERC-1271. The split holds no stored key of its own beside the owner slot, and its own execCalls (Wallet.sol line
68) and transferOwnership (Ownable.sol line 48) accept only a direct call from that same owner, with no signature:
the owner moves funds or replaces itself without ever needing isValidSignature to answer.

### Checks

- Header facts at block 26,590,000; 186 proxies of the post-snapshot proxy rows (#524) run this clone code. Splits
  with no owner (owner() returns 0) have no signer and so no path EIP-8151 touches; the family's richest split,
  `0xee77666e`, is one such case, so this card is filed on the richest split that does have an owner, `0x7993c1c8`
  ($151).
- The 89-byte clone body is only the fixed delegatecall pattern to the immutable implementation address; it has no
  storage write and no selector dispatch, so the family is immutable (no card field for admin beyond the owner,
  which can only transfer itself out).
- Ruled out: a fixed gas: ecrecover and the ERC-1271 staticcall both get the remaining gas in OpenZeppelin's
  SignatureChecker.
- Ruled out: a signature someone else relies on later: isValidSignature is a view call answered at the moment it
  is asked, not a step another party acted on beforehand.
- Ruled out: a locked balance: the owner's direct execCalls and transferOwnership succeed at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #553, family F9 of the post-snapshot proxy rows).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
