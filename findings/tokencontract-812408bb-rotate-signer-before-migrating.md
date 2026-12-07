---
id: tokencontract-812408bb-rotate-signer-before-migrating
format: 2
title: NFT mint by signature stops if its signer keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a key holder moves its account to real code; the config owner can replace the
  admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  name: TokenContract
  code: verified
  code_url: https://etherscan.io/address/0x812408bbd307b839d153b42c19f5b33f780d1db9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the admin key with setAdmin, and the owner key with transferOwnership, on the config contract before
  either account takes real code.
evidence_level: onchain
checks:
- id: recover
  source: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  file: contracts/TokenContract.sol
  line: 22
  has: address recoveredAddress = ECDSA.recover(generatedHash, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: validate
  source: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  file: contracts/TokenContract.sol
  line: 23
  has: validateRecoveredSignatureAddress(recoveredAddress)
  says: the recovered address must be accepted by the config contract
  for:
  - evidence-1
  - what
- id: adminmint
  source: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  file: contracts/TokenContract.sol
  line: 29
  has: canMint(msg.sender)
  says: adminMint mints for a sender the config contract approves, with no signature
  for:
  - notes
- id: setcfg
  source: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  file: contracts/TokenContract.sol
  line: 34
  has: function setConfigContract(address configContract) external onlyOwner
  says: the token's owner can replace the config contract
  for:
  - notes
- id: cfg
  storage: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  slot: 7
  is: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  says: the config contract the token asks is this address
  for:
  - evidence-2
  - what
- id: owner-token
  call: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  fn: owner()(address)
  is: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  says: the token's owner
  for:
  - notes
- id: owner-cfg
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: owner()(address)
  is: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  says: the config contract's owner
  for:
  - what
- id: admin
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: getAdmin()(address)
  is: '0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  says: the config contract's admin key
  for:
  - notes
- id: v-admin
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  is: true
  says: the admin key is accepted
  for:
  - evidence-2
  - justification
  - what
- id: v-owner
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: true
  says: the owner key is accepted
  for:
  - evidence-2
  - justification
  - what
- id: v-other
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: validateRecoveredSignatureAddress(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: false
  says: another address is not accepted
  for:
  - evidence-2
  - what
- id: setadmin-owner
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  data: '0x704b6c02000000000000000000000000ae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  from: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: 0x
  says: setAdmin(address) called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setadmin-other
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  data: '0x704b6c02000000000000000000000000ae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: setAdmin(address) called by another address reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-owner
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  data: '0xf2fde38b000000000000000000000000ed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  from: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: 0x
  says: transferOwnership(address) called by the owner succeeds
  for:
  - action
- id: transfer-other
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  data: '0xf2fde38b000000000000000000000000ed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: transferOwnership(address) called by another address reverts
  for:
  - action
- id: canmint-admin
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: canMint(address)(bool)
  args:
  - '0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  is: true
  says: the admin may call adminMint
  for:
  - notes
- id: canmint-owner
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: canMint(address)(bool)
  args:
  - '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: true
  says: the owner may call adminMint
  for:
  - notes
- id: enabled
  call: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: getIsEnabled(address)(bool)
  args:
  - '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  is: true
  says: transfers and mints are enabled for the token
  for:
  - notes
- id: tx-mint
  tx: '0x21fff1771ac57552a6bda0da47d50ed6e715036797e5ade112a13c6044d2494a'
  to: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  ok: true
  says: a call to the token's mint succeeded in block 15,970,967
  for:
  - evidence-3
- id: tx-90d
  tx: '0x7323fe001faf739d8343b725b551b109c6d9d9b0d139506dd19c7200f1da0c6a'
  to: '0x812408bbd307b839d153b42c19f5b33f780d1db9'
  ok: true
  says: the one call in the last 90 days succeeded
  for:
  - notes
- id: code-admin
  code: '0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15'
  is: empty
  says: the admin key's account has no code
  for:
  - notes
- id: code-owner
  code: '0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df'
  is: empty
  says: the owner key's account has no code
  for:
  - notes
- id: sel-transfer
  selector: '0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d'
  fn: transferOwnership(address)
  says: the config contract has transferOwnership(address)
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-812408bb, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: dormancy: the card says 1 call in 90 days but that call is a transfer (selector 0xb88d4fde); the
    last traced mint-by-signature is block 16,324,751 (Jan 2023), not stated on the card; minor, not a wrong fact
    (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT mint by signature stops if its signer keys move to real code. A caller mints a token by presenting
    an ECDSA signature from the owner or admin key of the contract''s config contract. If either key''s account
    moves to real code, its signatures stop working; an EIP-7702 delegation keeps working. The config owner can
    replace the admin key. Replace the admin key with setAdmin, and the owner key with transferOwnership, on the
    config contract before INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

A caller mints a token by presenting an ECDSA signature from the owner or admin key of the contract's config contract. If either key's account moves to real code, its signatures stop working; an EIP-7702 delegation keeps working. The config owner can replace the admin key.

## Evidence

- [mint](https://etherscan.io/address/0x812408bbd307b839d153b42c19f5b33f780d1db9#code) recovers the signature with ECDSA and asks the config contract if the recovered address is valid.
- The [config contract](https://etherscan.io/address/0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d#code) accepts its owner and its admin as signers; only its owner can change the admin.
- [A mint by signature](https://etherscan.io/tx/0x21fff1771ac57552a6bda0da47d50ed6e715036797e5ade112a13c6044d2494a) went through in block 15,970,967.

## Reviewer notes

### Mechanism

TokenContract.mint (lines 20-26) hashes address(this), tokenId and msg.sender, recovers the signer with OpenZeppelin ECDSA.recover and requires IConfigContract(_configContract).validateRecoveredSignatureAddress(recovered). The config contract (storage slot 7 of the token) is unverified in the dossier; its bytecode (disassembled) returns recovered == owner() or recovered == admin (slot 1), and setAdmin (0x704b6c02) writes slot 1 behind an Ownable owner check, shown by calls from the owner (succeeds) and a stranger (reverts). A signer whose account takes real code recovers nothing under EIP-8151 and ECDSA.recover then reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: mint (lines 20-26) has none.
- Ruled out: a direct call without a signature: adminMint (line 29) lets an address that the config contract's canMint accepts mint directly; it accepts the owner and the admin, so minting does not stop if a key holder migrates, only the signed path does.
- Ruled out: the key unset: the admin and the owner are set and neither account has code at the block.
- Ruled out: a second route to swap the checker: the token's owner (the same address as the config's owner) can point the token at a new config contract with setConfigContract (line 34).
- Ruled out: dormancy: transfers and mints are enabled at the block (getIsEnabled true); the one call in the last 90 days is a safeTransferFrom (tx 0x7323fe00...0c6a), not a mint. The contract holds no ETH or priced tokens.
- Ruled out: a rated issue beside the notice: no fixed gas amount to the precompile in the source and no replay in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
