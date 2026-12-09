---
id: sizesealed-00000051-sealed-bid-ecdh
format: 2
title: "Size sealed-bid auctions hide bids behind BN254 keys a quantum computer breaks"
status: confirmed
severity: LOW
justification: "One discrete logarithm reads sealed bids early; it moves no escrowed tokens, and only owners release them."
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  name: "SizeSealed"
  project: size-market
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000000512efefc2bce764a6690c87c83b6253fe0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop running sealed-bid auctions here; this contract's code cannot change."
evidence_level: source
checks:
- id: pubkey
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/SizeSealed.sol"
  lines: [194, 195]
  has: "ECCMath.Point memory pubKey = ECCMath.publicKey(privateKey); if (pubKey.x != a.params.pubKey.x || pubKey.y != a.params.pubKey.y"
  says: "reveal requires the seller's key to match the auction's public point"
  for: [what, evidence-1]
- id: shared
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/SizeSealed.sol"
  line: 260
  has: "ECCMath.Point memory sharedPoint = ECCMath.ecMul(b.pubKey, sellerPriv);"
  says: "finalize derives each bid's shared point from the bidder's public point"
  for: [what, evidence-1]
- id: decrypt
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/SizeSealed.sol"
  line: 264
  has: "bytes32 decryptedMessage = ECCMath.decryptMessage(sharedPoint, b.encryptedMessage);"
  says: "and decrypts the sealed bid with it"
  for: [what, evidence-1]
- id: ecmul
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/util/ECCMath.sol"
  line: 24
  has: "address(0x07).staticcall{gas: 6000}"
  says: "the curve maths is BN254 scalar multiplication, precompile 0x07"
  for: [what, evidence-1]
- id: open-reveal
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/SizeSealed.sol"
  lines: [185, 192]
  has: "atState(idToAuction[auctionId], States.RevealPeriod) { Auction storage a = idToAuction[auctionId]; if (a.data.privKey != 0) {"
  says: "reveal checks the auction state and key, not who calls"
  for: [notes]
- id: no-proxy
  storage: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [evidence-2, action]
- id: no-owner
  call: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner function"
  for: [evidence-2, action]
- id: team
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/SizeSealed.sol"
  line: 14
  has: "/// @author Size Market"
  says: "the source names Size Market as author"
  for: [notes, project]
- id: refund-owner-only
  source: "0x000000512efefc2bce764a6690c87c83b6253fe0"
  file: "src/SizeSealed.sol"
  lines: [351, 354]
  has: "if (msg.sender != b.sender) {"
  says: "refund (and withdraw the same way) pays out only to the bid's own owner, with no crypto check on that path"
  for: [justification]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reveal checks publicKey(privateKey) against the BN254 point (SizeSealed.sol:194-195); finalize decrypts bids via ecMul on 0x07 (260, 264); refund pays only b.sender (354); no proxy or owner"
  claims: "23a861441e48d7a4fda37a034944f28509a2344aa94ffe40f7c5556f6fad094f"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: size-market` is now backed by the existing `team` source check (line 14: \"/// @author Size Market\"), which re-runs ok at the block."
  claims: "be4ab7512f1a45bc1f4e9b5ac913fed31fb309e99d962dcd7d32b446b96b1e78"
related: [sizesealed-2a514dd3-sealed-bid-ecdh]
---

## What happens

Size's sealed-bid auctions encrypt each bid to the seller's auction key with Diffie-Hellman on BN254 (scalar multiplication, precompile 0x07) and decrypt the bids at reveal. One discrete logarithm of that public key, which a quantum computer computes, reads every bid before the auction closes.

## Evidence

- In the [verified source](https://etherscan.io/address/0x000000512efefc2bce764a6690c87c83b6253fe0#code), reveal checks the seller's key against the auction's BN254 point, and finalize decrypts each bid with a shared point from ecMul.
- The [contract](https://etherscan.io/address/0x000000512efefc2bce764a6690c87c83b6253fe0) has no owner, proxy or upgrade function.

## Reviewer notes

### Mechanism

createAuction stores the seller's BN254 public point; bid stores the bidder's point and a base amount encrypted with the shared point. reveal (185-195) requires publicKey(privateKey) to equal the stored point, and finalize recomputes each shared point with ecMul (260, precompile 0x07 in ECCMath) and decrypts the bid (264). A discrete logarithm of the seller's point, or of a bidder's, lets anyone read bids during the bidding and outbid them just above the clearing price. reveal has no sender check here, so the seller's key also lets anyone reveal and finalize in the seller's place; it does not move escrowed tokens, which refund and withdraw release only to their owners: LOW. There is no owner or proxy, so the check cannot change.

### Checks

- eth_getCode at block 26,588,000: 14,195 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x000000512efefc2bce764a6690c87c83b6253fe0: verified, name SizeSealed
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $5
- Source lines from the verified source; slot and owner reads at block 26,588,000.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; filled impact: funds-loss. Reading bids early (via the
  seller's or a bidder's discrete logarithm) lets an attacker bid just above the true clearing price, so a bidder
  who would otherwise have won at a fair price is displaced and the seller's clearing price is depressed; nothing
  locks and escrow still pays out normally, which is why severity stays LOW.
