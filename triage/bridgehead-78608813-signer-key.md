---
id: bridgehead-78608813-signer-key
format: 2
title: BridgeHead releases bridged NFTs on one allowed signer's ECDSA signature
status: candidate
severity: MEDIUM
justification: Forging the allowed signer's key exits the bridged NFTs; the control key can also move them, so a fix is a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x78608813de5852bbec6a07116026b369ebe18c47"
  name: "BridgeHead"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code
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
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1868
  has: address signer = ECDSA.recover(hash, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: allowed
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1869
  has: require(allowedSigner[signer]
  says: the recovered address must be an allowed signer
  for:
  - what
  - evidence-1
- id: minsig
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: minSignatures()(uint256)
  is: '1'
  says: one signature is enough at the block
  for:
  - what
  - justification
- id: setter
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines:
  - 1749
  - 1752
  has: onlyBridgeControl
  says: setAllowedSigners sets or clears signers and only the control key may call it
  for:
  - justification
  - notes
- id: control
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: bridgeControl()(address)
  is: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  says: the control key is this account
  for:
  - notes
- id: pay
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1938
  has: token.safeTransferFrom(currentOwner, _recipient, _tokenId);
  says: an approved exit transfers the bridged NFT out to the recipient
  for:
  - what
  - evidence-2
- id: dep
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1839
  has: IERC721(_tokenAddress).safeTransferFrom(msg.sender, bridgeData.getAddress("tokenHolder"), _tokenId, abi.encode(_otherCha
  says: deposits hold the bridged NFT with the bridge's token holder
  for:
  - whose
- id: holderexit
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 2047
  has: tokenHolder().externalCall(_remoteAddress, _callPayload);
  says: callAsHolder makes the token holder call any address with any payload
  for:
  - justification
  - notes
- id: bcgate
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1681
  has: msg.sender == address(this) || msg.sender == bridgeData.getAddress("bridgeControl")
  says: callAsHolder may be called by the contract itself or by the control key
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The bridge releases a bridged NFT on one allowed signer's ECDSA signature. Forging that key exits the NFTs its token holder keeps. The bridge itself holds no ETH and no material token at the block; the NFTs sit with the token holder.

## Evidence

- [processExitData](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) needs minSignatures, one, recovered with ECDSA and marked in allowedSigner.
- An approved exit [transfers](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) the NFT out to the recipient.
- [deposit](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) holds the bridged NFT with the bridge's token holder.

## Reviewer notes

### Mechanism

processExitData (BridgeHead.sol 1852-1878) needs at least minSignatures, one, signatures, recovers each with ECDSA.recover and requires allowedSigner[signer] in ascending order, then runs the payload against itself; exitERC721 (1890-) transfers the NFT from its current owner or token holder to the recipient (1938), and the ERC-1155 exits do the same for batches. deposit (1839) sends the NFT to the bridge's token holder (not the bridge). Other exits: callAsHolder (2043) lets the control key, or the contract itself, make the token holder call any address, so the control key can move the held NFTs without signatures (1681, 2047); setBridgeData (1708) is control-only. rescueToken and approveNFTrescue (2066-2080) are for the tokenAssignmentControl key and cover only what is stranded in the bridge itself. setAllowedSigners is control-only. The code is immutable: no proxy, no upgrade selector. The fix is a new deployment that the allowed signer and the control key move the held NFTs to; the token holder contract's own code was not read.

### Checks

- eth_getCode at block 26,600,000: 18,952 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x78608813de5852bbec6a07116026b369ebe18c47: verified, name BridgeHead
- value at block 26,600,000: 0 ETH and 0 priced tokens = $0 (scaffold). The bridge's NFTs sit with the token holder 0x02e4103b8a3c55acddf298311a9928f9fe27822c, not read; HEX balance 1 unit (dust).
- The control key replaces the allowed signers by a direct call; that installs another ECDSA key and does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
