---
id: contract-153eff6f-fixed-signer
format: 2
title: Bot contract's three fixed ERC-1271 signers fail once they take real code
status: candidate
severity: INFORMATIONAL
justification: Works while one of three fixed keys has no real code; the keys are constants and nothing replaces
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  code: bytecode
  code_url: https://etherscan.io/address/0x153eff6f64ca509ff051ca6d448eddafa8dd445f#code
  copies: 2
  family: 234b6604dfc66e564f199bb785aadd32
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep at least one of the three keys free of real code, or deploy a replacement with new signers before they
  all move.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
- id: precompile
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: ecrecover-key
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a168114
  says: a recovered address is compared with the fixed key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller-key
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a16331415
  says: functions require the caller to be the fixed key
  for:
  - what
- id: key-eoa
  code: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: empty
  says: the key's account has no code at the block
  for:
  - justification
  - what
- id: key-nonce
  nonce: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: 1810
  says: the key's account has sent 1,810 transactions
  for:
  - notes
- id: key2-compare
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000dc63a9ec408a9422325121b43f933b17ed70274281168214
  says: the recovered signer is also compared with the fixed key 0xdc63a9ec408a9422325121b43f933b17ed702742
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key3-compare
  bytecode: '0x153eff6f64ca509ff051ca6d448eddafa8dd445f'
  has: 7f000000000000000000000000baf6a7c5c76dfce2df7d4bac9c68b15da962de341614
  says: the recovered signer is also compared with the fixed key 0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key2-eoa
  code: '0xdc63a9ec408a9422325121b43f933b17ed702742'
  is: empty
  says: the second key's account has no code
  for:
  - what
- id: key3-eoa
  code: '0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34'
  is: empty
  says: the third key's account has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-153eff6f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title/evidence-1: isValidSignature accepts ECDSA from three fixed keys (0x072c...c09a,
    0xdc63...2742, 0xbaf6...de34), not one.; what-2/justification: a key taking real code stops only its own signatures;
    the contract keeps answering yes for the other two until all three take code.; what-3: direct calls are accepted
    from any of the three keys.; action: no redeploy needed while one of the three keys stays an EOA or uses EIP-7702;
    say that. (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading-bot contract: isValidSignature answers yes only when ecrecover (all gas) returns
    one of three PUSH32 constants (0x072c…c09a, 0xdc63…2742, 0xbaf6…de34); no proxy slot, no setter. Moved signer-upgrade-only
    MEDIUM -> fixed-signer INFORMATIONAL PQ-17. The author proposed PQ-19 (the key also calls directly); the reader
    changed it to PQ-17 before the refuter, since the direct-call functions were not read and are not shown to do
    what a signed answer authorises, as for this lane''s two other bot rows. Reader corrections from the refuter:
    the card named one key; it now names the three the code accepts (refuter''s key2/key3 compare and code checks
    added), says the answer fails only once all three have code, and the action keeps one key plain or redeploys.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recovered signer compared with exactly the three named keys (ecrecover-key, key2/key3-compare), all keyless EOAs at the block; other PUSH constants are routers/tokens"
  claims: "74ca7e0dbecc2da6e89bbd580e49f5313a0ecb2c5a44d73c2cb4c2ec8fa46511"
related: []
---

## What happens

Its ERC-1271 isValidSignature says yes only when ECDSA recovers one of three keys fixed in its code. A key whose account takes real code stops counting; with all three, the answer is always no. An EIP-7702 delegation keeps working. Its other functions answer a direct call from the first key.

## Evidence

- [The code](https://etherscan.io/address/0x153eff6f64ca509ff051ca6d448eddafa8dd445f#code) compares the recovered signer with three fixed keys, 0x072c…c09a, 0xdc63…2742 and 0xbaf6…de34.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The selector 0x1626ba7e (isValidSignature(bytes32,bytes)) is present. The code calls precompile 0x01 with all remaining gas, then masks the result to an address and compares it with the immutable 0x072c6b591f17c650beb0b9777588d3d0824ec09a (PUSH32 at pc 6698). The same immutable is pushed at 17 other places, each followed by AND CALLER EQ ISZERO JUMPI: the other external functions require msg.sender to be that key. The key is an immutable, so no function can change it; the tool finds no proxy slots, no DELEGATECALL opcode and no upgrade selector. The key's address has no code and nonce 1810 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signed-shortcut-lost (PQ-19): the key's direct calls are not shown to do what a signed ERC-1271 answer authorises (the code is unverified and the direct-call functions were not read), so the card names the fixed key (PQ-17), as for the two other bot contracts of this lane.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL to 0x01).
- Ruled out: an ERC-1271 or code-size branch for a key with code: the recovered address is only compared with the immutable.

### Questions

- Which contracts or orders rely on this contract's ERC-1271 answer (for example limit orders where it is the maker) needs logs; the code is unverified, so what each direct-call function does is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
