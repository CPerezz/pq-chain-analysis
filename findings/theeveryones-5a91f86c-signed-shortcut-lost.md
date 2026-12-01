---
id: theeveryones-5a91f86c-signed-shortcut-lost
format: 2
title: The Everyones whitelist mint loses its signed shortcut, not access
status: confirmed
severity: INFORMATIONAL
justification: The whitelist route needs a constant signer, but mintNFT is the same mint at the same price with
  no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  name: TheEveryones
  code: verified
  code_url: https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code
  copies: 1
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Point whitelist buyers to mintNFT, which needs no signature, before the signer account takes real code.
evidence_level: source
checks:
- id: const
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 47
  has: address public constant WHITELIST_SIGNER = 0x9Ae97e577C40AE33443917828E4485C6c3894741;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 85
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: the recovered address must equal the constant
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 126
  has: require(isWhitelisted(msg.sender, signature), "Address not whitelisted");
  says: whitelistMintNFT requires the signature
  for:
  - what
- id: pub
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 103
  has: function mintNFT(uint256 numberOfNfts) public payable nonReentrant {
  says: a public mint needs no signature
  for:
  - action
  - what
- id: price-wl
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 124
  has: require(msg.value >= price * numberOfNfts, "Not Enough ETH");
  says: whitelistMintNFT prices off the shared `price` variable
  for:
  - justification
  - what
- id: price-pub
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 109
  has: require(msg.value >= price * numberOfNfts, "Not Enough ETH");
  says: mintNFT prices off the same `price` variable, same check
  for:
  - justification
  - what
- id: setmax
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 172
  has: function setmaxSupply(uint256 _newMaxSupply) public onlyOwner {
  says: the owner can change the supply cap
  for:
  - what
- id: supply
  call: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  fn: totalSupply()(uint256)
  is: '2500'
  says: 2,500 tokens are minted
  for:
  - what
- id: max
  call: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  fn: maxSupply()(uint256)
  is: '2500'
  says: the cap is 2,500
  for:
  - what
- id: owner
  call: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  fn: owner()(address)
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: the owner
  for:
  - what
- id: owner-eoa
  nonce: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  is: '872'
  says: the owner is a used account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-5a91f86c-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TheEveryones: whitelistMintNFT trusts a fixed WHITELIST_SIGNER, but mintNFT is the same mint at
    the same price and cap with no signature, so the signed path is only a shortcut; sold out today but the owner
    can raise maxSupply (dormant); holds 0 ETH. Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL, like Toadkens.
    The first refuter''s objection was applied; a second round agreed.'
related: []
---

## What happens

whitelistMintNFT checks an ECDSA signature by a fixed signer; code there reverts the signed path. An EIP-7702 delegation keeps working. mintNFT is the same mint, same price, no signature; a migrated buyer only loses the shortcut. Sold out; owner can raise maxSupply.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code) compares the recovered address with the constant WHITELIST_SIGNER.

## Reviewer notes

### Mechanism

whitelistMintNFT (TheEveryones.sol 118-133) checks sale start, pause, maxMint, supply and price (line 124: msg.value >= price * numberOfNfts), then requires isWhitelisted(msg.sender, signature) (line 126), which recovers with ecrecover (line 90) and compares with the constant WHITELIST_SIGNER (lines 47, 85). mintNFT (103-116) runs the identical supply-cap check and the identical price check (line 109: same `price` variable) with no signature argument at all. Both routes mint from the same counter and compete for the same remaining supply, so a signer that takes real code only removes the signed shortcut; the same tokens stay mintable through mintNFT at the same price. Supply is sold out (totalSupply == maxSupply == 2500); the owner (nonce 872) can call setmaxSupply to reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isWhitelisted only compares the ecrecover result with the constant (line 85).
- Ruled out: PQ-17 (signer can be rotated or the path is a one-off grant): mintNFT already lets anyone complete the identical mint by a direct call at the same price, so nothing locks for the operator or the buyer; this is a signed shortcut, not a gate on a unique act.
- Ruled out: locked funds: the contract holds 0 ETH and withdraw is onlyOwner with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
