---
id: theeveryones-5a91f86c-fixed-signer
format: 2
title: The Everyones whitelist mint stops once its constant signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist route needs a constant signer, but mintNFT is the same mint at the same price with
  no signature.
category: migration-notice
pattern: PQ-17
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
- id: wl-gate
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 119
  has: require(block.timestamp > SALE_START_TIMESTAMP, "Sale has not started");
  says: whitelistMintNFT's only time check is the sale start, not disableWhitelistTimestamp
  for:
  - notes
- id: pub
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 103
  has: function mintNFT(uint256 numberOfNfts) public payable nonReentrant {
  says: a public mint needs no signature
  for:
  - action
  - what
- id: mint-gate
  source: '0x5a91f86c4eb5f113575770f99ba8241371961c85'
  file: contracts/TheEveryones.sol
  line: 104
  has: require(block.timestamp > disableWhitelistTimestamp, "Public Sale has not started");
  says: disableWhitelistTimestamp gates only mintNFT's own start, not the whitelist route
  for:
  - notes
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
- who: r-5a91f86c-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheEveryones: whitelistMintNFT trusts a constant WHITELIST_SIGNER (an operator key); its only
    time check is a passed lower bound (SALE_START_TIMESTAMP, line 119); disableWhitelistTimestamp gates only mintNFT''s
    start (line 104), so PR #96''s verifier''s ''whitelist ended'' does not hold: the path is dormant (sold out;
    the live owner''s setmaxSupply reopens it). mintNFT is the same mint at the same price unsigned. PQ-17 (a constant
    third-party signer), INFORMATIONAL. Re-rated MEDIUM to INFORMATIONAL. A third refuter round agreed.'
related: []
---

## What happens

whitelistMintNFT checks an ECDSA signature by a fixed signer; code there reverts the signed path. An EIP-7702 delegation keeps working. mintNFT is the same mint at the same price with no signature, so buyers keep it. Sold out; the owner can raise maxSupply.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x5a91f86c4eb5f113575770f99ba8241371961c85#code) compares the recovered address with the constant WHITELIST_SIGNER.

## Reviewer notes

### Mechanism

whitelistMintNFT (TheEveryones.sol 118-133) gates only on block.timestamp > SALE_START_TIMESTAMP (line 119, long past), pause, maxMint, the supply cap and price (124), then requires isWhitelisted (126), ecrecover (90) against constant WHITELIST_SIGNER (47, 85). disableWhitelistTimestamp gates only mintNFT's own start (line 104); whitelistMintNFT never reads it, so no whitelist-specific window has closed it. mintNFT (103-116) runs the identical supply-cap check and identical price check (109, same `price` variable) with no signature. Both routes draw from the same counter and the same maxSupply, which is sold out (totalSupply==maxSupply==2500); setmaxSupply (172, onlyOwner) reopens both, and the owner (nonce 872) is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isWhitelisted only compares the ecrecover result with the constant (line 85).
- Ruled out: a whitelist end-time closing the signed path: disableWhitelistTimestamp gates only mintNFT's start (line 104); whitelistMintNFT's only time check is SALE_START_TIMESTAMP (line 119), unaffected by disableWhitelistTimestamp, so there is no whitelist-specific window to be closed or reopened.
- Ruled out: not-affected (sold out = closed for good): the shared block is the supply cap, not a dead path; setmaxSupply is callable by the live owner (nonce 872), so the mint can reopen.
- Ruled out: PQ-19: the signature is a constant third party's and that signer has no direct way to make a whitelist mint; buyers keep the public mint, which is why nothing locks (PR #94's verifier on Toadkens).
- Ruled out: locked funds: the contract holds 0 ETH and withdraw is onlyOwner with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
