---
id: theroyalsghana-cd3261be-rotate-signer-before-migrating
format: 2
title: NFT presale signatures stop counting if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures come from the owner key; it stops counting if that account takes real code. Presale
  is off now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  name: TheRoyalsGhana
  code: verified
  code_url: https://etherscan.io/address/0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6dfd3e309b760023dca5a6406c2c5d43c5ddcb94'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the presale off, or hand ownership to an account that signs with ECDSA, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: checksig
  source: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  file: TheRoyalsGhana.sol
  lines:
  - 1075
  - 1080
  has: ECDSA.recover(
  says: the signature is recovered with ECDSA and compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  file: TheRoyalsGhana.sol
  lines:
  - 1065
  - 1067
  has: require(_checkSig(msg.sender, sig)
  says: the presale mint requires that signature
  for:
  - what
- id: owner
  call: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  fn: owner()(address)
  is: '0x6dFD3e309b760023dcA5a6406c2c5d43C5ddCB94'
  says: the signing key is the owner, 0x6dfd...cb94
  for:
  - justification
  - what
- id: owner-eoa
  code: '0x6dfd3e309b760023dca5a6406c2c5d43c5ddcb94'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - action
  - what
- id: transfer
  source: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  file: TheRoyalsGhana.sol
  lines:
  - 64
  - 67
  has: function transferOwnership(address newOwner) external virtual onlyOwner
  says: the owner can hand ownership, and so the signing key, to another account
  for:
  - action
- id: togglepre
  source: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  file: TheRoyalsGhana.sol
  lines:
  - 1132
  - 1134
  has: _onlyWhiteList = !_onlyWhiteList;
  says: the owner can switch the presale on again
  for:
  - action
- id: presale-off
  storage: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: presale flag is 0 and public sale flag is 1
  for:
  - justification
  - what
- id: withdraw
  source: '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  file: TheRoyalsGhana.sol
  lines:
  - 1123
  - 1126
  has: 'payable(msg.sender).call{value: address(this).balance'
  says: mint proceeds go to the owner on withdraw
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cd3261be, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT presale signatures stop counting if the owner''s account takes real code. The presale mints for
    buyers who carry a signature from the contract''s owner. If the owner''s account takes real code, its signatures
    stop counting; an EIP-7702 delegation keeps working. The presale is off and the public sale is on. Keep the
    presale off, or hand ownership to an account that signs with ECDSA, before the owner''s account INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

The presale mints for buyers who carry a signature from the contract's owner. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The presale is off and the public sale is on.

## Evidence

- [_checkSig](https://etherscan.io/address/0xcd3261befea8ce3daabdc9f98c6fe1df4abd69a8#code) recovers the signature with ECDSA and compares it with owner().

## Reviewer notes

### Mechanism

preMintAnkara and preMintKente (lines 1055-1073) require _onlyWhiteList and _checkSig(msg.sender, sig). _checkSig (lines 1075-1080) recovers the signer of keccak256(msg.sender) with ECDSA and compares it with owner(); there is no ERC-1271 branch. The only way to change that key is transferOwnership (line 64), which also moves every onlyOwner right and the royalty receiver. The owner is an EOA at the block (no code, nonce 17). togglePresale (line 1132) can turn the presale on again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _checkSig has none (lines 1075-1080).
- Ruled out: a direct path: the public mint (mintAnkara, mintKente, lines 1037-1053) needs no signature, so only the whitelist presale path is affected.
- Ruled out: breaks by itself: the only recovery is in _checkSig, behind the presale flag; no fixed gas amount near the precompile call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
