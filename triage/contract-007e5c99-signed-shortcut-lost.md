---
id: contract-007e5c99-signed-shortcut-lost
format: 2
title: NFT marketplace sellers lose signed listings if their accounts take code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a seller's account takes real code; listNFT lists the same token by direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x007e5c993c87b44ee20e397fedeea9c29533a8a3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x007e5c993c87b44ee20e397fedeea9c29533a8a3#code
  proxy_of: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd9547392a4178e0de433c058aa8878ffb3530a1b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: List NFTs by direct call once the seller's account takes real code; the signed sale path stops.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: "0x007e5c993c87b44ee20e397fedeea9c29533a8a3"
  has: "d9547392a4178e0de433c058aa8878ffb3530a1b"
  says: the proxy embeds its admin 0xd9547392
  for: [what]
- id: verify-sel
  selector: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  fn: verify(address,uint256,string,uint256,bytes)
  says: the implementation dispatches verify
  for: [what, evidence-1]
- id: recover
  bytecode: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  has: "5b9391614f6693614f5c91614f6193876122a2565b614ef5565b614f77565b6001600160a01b0390811691161490565b608060009160ff614f89602095614fb1565b6040805195865293168785015291830152606082015282805260015afa15"
  says: verify recovers the signer with ecrecover and compares it with the address named in the call
  for: [what, evidence-1]
- id: siglen
  bytecode: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  has: "6041815103614fd0"
  says: verify requires a 65-byte signature
  for: [what]
- id: no-1271
  bytecode: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  has: "1626ba7e"
  absent: true
  says: the implementation never asks an account for an ERC-1271 signature
  for: [what]
- id: no-1271-shl
  bytecode: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  has: "630b135d3f60e11b"
  absent: true
  says: nor builds that selector by a shift
  for: [what]
- id: list-sel
  selector: "0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279"
  fn: listNFT(uint256,address,uint256,uint256,uint256)
  says: the implementation also dispatches the direct listNFT
  for: [justification, action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a2613d-cf40-70f4-8673-fb563edbe5be (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFT marketplace accepts a listing signed by the seller: it recovers the signer with ecrecover and requires the address named in the call. listNFT lists a token for a caller that owns it, with no signature. A seller whose account takes real code loses the signed path and keeps the direct one.

## Evidence

- [The marketplace](https://etherscan.io/address/0x007e5c993c87b44ee20e397fedeea9c29533a8a3#code) recovers the listing signer with ecrecover and requires the address named in the call; it has no ERC-1271 path.
- [listNFT](https://etherscan.io/address/0x007e5c993c87b44ee20e397fedeea9c29533a8a3#writeContract) lists a token by direct call from its owner, with no signature.

## Reviewer notes

### Mechanism

The proxy delegatecalls 0xff2c73b7, an unverified marketplace. saleToken (0x0962668e), acceptBId (0x04bec32b) and saleWithToken (0xd418c3f2) build the listing digest and call verify (0x60525ebc), which recovers the signature with ecrecover (pc 0x4fa6) and requires the recovered address to be the signer named in the call (pc 0x4f66); the signature must be 65 bytes (pc 0x4fb1). listNFT (0xb85acc89) lists a token by direct call, taking it from msg.sender. No path checks the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 402 of the post-snapshot proxy rows (#524), family 0x5b4b200d.
- The proxy is upgradeable by 0xd9547392; the implementation 0xff2c73b7 is unverified.
- listNFT's direct path takes the token from msg.sender; the signed entries name the signer in the call.
- eth_getCode at block 26,590,000: 1,089 bytes
- EIP-1967 implementation 0xff2c73b740cf1a8f6e8e7999f6d810d1b5abc279, admin 0xd9547392a4178e0de433c058aa8878ffb3530a1b
- Sourcify/Blockscout for 0x007e5c993c87b44ee20e397fedeea9c29533a8a3: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
