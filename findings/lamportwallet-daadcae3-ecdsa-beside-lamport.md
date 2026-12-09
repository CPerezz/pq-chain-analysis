---
id: lamportwallet-daadcae3-ecdsa-beside-lamport
format: 2
title: This Lamport wallet still signs for itself with an ECDSA key
status: confirmed
severity: MEDIUM
justification: The fixed ECDSA key can sign for the wallet; removing that authority requires migration to a new wallet.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce"
  name: "LamportWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 67
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move assets and signing relationships to a wallet whose contract signatures require post-quantum authorization.
evidence_level: source
checks:
- id: 'erc1271'
  source: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  file: 'LamportWallet.sol'
  line: 399
  has: 'if (recoverSigner(_hash, _signature) == signer) {'
  says: 'isValidSignature answers valid when ECDSA recovers the stored signer'
  for:
  - what
  - evidence-1
  - justification
- id: 'ecrecover'
  source: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  file: 'LamportWallet.sol'
  line: 457
  has: '_signer = ecrecover('
  says: 'the recovery is plain ecrecover over a 65-byte signature'
  for:
  - what
  - evidence-1
- id: 'signer-set'
  source: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  file: 'LamportWallet.sol'
  line: 383
  has: 'signer = _signer;'
  says: 'the signer is set in the constructor; no other function writes it'
  for:
  - action
  - notes
- id: 'signer'
  call: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  fn: 'getSigner()(address)'
  is: '0x7139765c1912c635dba8ede1bf653f3cfecec7da'
  says: 'the wallet''s ECDSA signer'
  for:
  - what
  - evidence-2
- id: 'signer-code'
  code: '0x7139765c1912c635dba8ede1bf653f3cfecec7da'
  is: 'empty'
  says: 'the signer is a plain account, so its key is secp256k1'
  for:
  - what
  - evidence-2
- id: 'lamport-gate'
  source: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  file: 'LamportWallet.sol'
  line: 2029
  has: 'keccak256(abi.encodePacked(currentpub)) == pkh,'
  says: 'execute and sendEther need the Lamport key whose hash is stored'
  for:
  - justification
  - evidence-3
- id: 'no-reuse'
  source: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  file: 'LamportWallet.sol'
  line: 1976
  has: 'require(!usedPKHs[newPKH], "LamportBase: PKH already used");'
  says: 'a Lamport key hash used once is refused as the next key'
  for:
  - evidence-3
  - notes
- id: 'rotate'
  source: '0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce'
  file: 'LamportWallet.sol'
  line: 2042
  has: 'setPKH(nextPKH);'
  says: 'every Lamport-signed call moves the wallet to the next key'
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LamportWallet.sol:383,399-400,457-464 fixes an ECDSA signer for ERC-1271; Lamport gates on execute/sendEther do not protect that separate authority, and pinned reads confirm the signer."
  claims: "c4411151f0dc156e91835a58ab4026ad0c85ca6e8c730d177ddb23384651f709"
related: []
---

## What happens

This wallet requires Lamport signatures for its own calls, but answers ERC-1271 with a fixed ECDSA key. Once a signature exposes that key's public key, a quantum attacker can derive its secret and sign for the wallet at protocols that accept its contract signatures.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce#code) returns the magic value when ecrecover yields the stored signer.
- The wallet's [getSigner](https://etherscan.io/address/0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce#readContract) names a plain account with no code.
- [execute and sendEther](https://etherscan.io/address/0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce#code) need the current Lamport key and move the wallet to a new key that was never used.

## Reviewer notes

### Mechanism

The constructor fixes the ERC-1271 signer (383). isValidSignature accepts its ECDSA signature (393-404, 457-464), with the Ethereum signed-message prefix. execute and sendEther require onlyLamportOwner (2029-2042); setPKH rejects used next-key hashes (1976). These gates protect wallet-initiated calls, not external spending authorized through ERC-1271. The quantum claim is conditional on public-key exposure, not evidence of a signature already published. The signer cannot be replaced, so removing this authority requires a new wallet.

### Checks

- eth_getCode at block 26,588,000: 6,038 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xdaadcae35c1335b6e8d1aac7b9ce03ca7ac4f8ce: verified, name LamportWallet
- value at block 26,588,000: 0.00 ETH + 1 priced token = $67
- Same verified source for all seven wallets of factory 0x5d58355aefa81aad5672dd39d6d8c73fdba237a9 (found with XATU contracts by factory, eight contracts in all with the factory); each wallet has had calls (XATU traces).
- External approvals and permit integrations are not established here; no claim that the ECDSA path cannot spend assets rests on the finder's approval search.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #260.
- 2026-12-09: LOW to MEDIUM by the lead's ruling on #452: step 2 requires a new wallet; step 3 rates migration MEDIUM. Team identity remains unset.
