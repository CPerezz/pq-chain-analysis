---
id: sponsorpaymaster-03df76c8-paymaster-signer
format: 2
title: SponsorPaymaster deposit open to a quantum-forged ECDSA sponsor signature
status: candidate
severity: MEDIUM
justification: Any of its ECDSA signer keys authorizes spending the deposit; the owner can fix it by a UUPS upgrade, so MEDIUM.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0x03df76c8c30a88f424cf3cbbc36a1ca02763103b"
  name: "SponsorPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03df76c8c30a88f424cf3cbbc36a1ca02763103b#code
  proxy_of: "0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x199fc47fbcfd85d05b409d2333363b96beeeb0cf"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the implementation so that it verifies sponsor signatures with a post-quantum scheme.
evidence_level: source
checks:
- id: recover
  source: '0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 258
  has: '(address recovered, ECDSA.RecoverError error,) = ECDSA.tryRecover(hash, signature);'
  says: 'the sponsor signature is recovered with ECDSA'
  for:
  - what
  - evidence-1
- id: contains
  source: '0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 259
  has: 'if (error != ECDSA.RecoverError.NoError || !_containsVerifyingSigner(recovered)) {'
  says: 'the operation is sponsored if the recovered address is a verifying signer'
  for:
  - what
  - evidence-1
- id: allowlist
  source: '0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 239
  has: 'if ($.enabled && !$.allowedBundlers.contains(tx.origin)) {'
  says: 'when the allowlist is on, only an allowed bundler can submit the sponsored operation'
  for:
  - notes
- id: addsigners
  source: '0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05'
  file: 'src/paymaster/v1/permissioned/SponsorPaymaster.sol'
  line: 341
  has: 'function addVerifyingSigners(address[] calldata _newVerifyingSigners) external onlyOwner {'
  says: 'the owner adds signers by address, each again an ECDSA key'
  for:
  - evidence-2
  - justification
- id: upgrade
  source: '0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05'
  file: 'src/paymaster/BasePaymaster.sol'
  line: 61
  has: 'function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}'
  says: 'the owner authorizes UUPS upgrades, the fix path'
  for:
  - action
  - justification
- id: signers
  call: '0x03df76c8c30a88f424cf3cbbc36a1ca02763103b'
  fn: 'getAllSigners()(address[])'
  is:
  - '0xf194bde4a6961ebeae5e4baa0a69fb84bddd54c5'
  - '0xf281608be14d9a96ab417289737595c6c7de64ca'
  says: 'the verifying signers at the block'
  for:
  - notes
- id: allowlist-on
  call: '0x03df76c8c30a88f424cf3cbbc36a1ca02763103b'
  fn: 'isBundlerAllowlistEnabled()(bool)'
  is: 'true'
  says: 'the bundler allowlist is on at the block'
  for:
  - notes
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x03df76c8c30a88f424cf3cbbc36a1ca02763103b'
  is: '3645083281893720954'
  says: 'the paymaster''s deposit at EntryPoint v0.7, which pays the gas of the operations it sponsors'
  for:
  - what
  - justification
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This ERC-4337 paymaster pays gas for a user operation when its paymaster data carries an ECDSA signature by one of its verifying signers. A quantum attacker who derives a signer key signs sponsorships for its own operations and spends the paymaster's EntryPoint deposit.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05#code) recovers the sponsor with ECDSA tryRecover and accepts it if it is a verifying signer.
- [addVerifyingSigners](https://etherscan.io/address/0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05#code) lets the owner add other addresses, each again checked with ECDSA.
- The paymaster's [deposit at EntryPoint v0.7](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#readContract) is 3.6451 ETH at the block, what a forged sponsorship can spend.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to SponsorPaymaster 0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05. _validatePaymasterUserOp (line 227) first requires tx.origin to be an allowed bundler when the allowlist is on (line 239; it is on at the block), then recovers the sponsor with ECDSA.tryRecover (line 258) and accepts it if _containsVerifyingSigner (259). EntryPoint v0.7 then charges the gas to the deposit. The allowlist limits who submits the bundle, not whose operation is sponsored: a forged sponsorship goes through any allowed bundler, and bundler keys are ECDSA too. The verifying signers at the block are [0xf194bde4a6961EbEae5E4baa0A69Fb84bddd54C5, 0xF281608be14D9A96AB417289737595c6C7De64cA]. addVerifyingSigners (341, onlyOwner) adds addresses only; _authorizeUpgrade (BasePaymaster line 61, onlyOwner) gates the fix. Nothing here asks an ERC-1271 contract or a post-quantum signer.

### Checks

- Found among the paymasters named in UserOperationEvent logs of EntryPoint v0.6, v0.7 and v0.8 (XATU, blocks 17,000,000 to 26,589,000), ranked by sponsored operations; none had a card, entry or row on main.
- Value: value.usd counts what the address holds; the deposit it can lose sits in the EntryPoint (check `deposit`).
- eth_getCode at block 26,588,900: 133 bytes
- EIP-1967 implementation slot at block 26,588,900: 0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,900: 0x199fc47fbcfd85d05b409d2333363b96beeeb0cf
- Sourcify/Blockscout for 0x03df76c8c30a88f424cf3cbbc36a1ca02763103b: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xb717f3b4c4d3aa40da1ee9c92f3d5e291bfd8d05: verified, name SponsorPaymaster
- value at block 26,588,900: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
