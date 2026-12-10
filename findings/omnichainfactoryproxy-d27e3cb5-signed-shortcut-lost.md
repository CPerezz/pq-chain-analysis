---
id: omnichainfactoryproxy-d27e3cb5-signed-shortcut-lost
format: 2
title: UnVault factory consents by signature stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code without ERC-1271; direct calls still vault and
  claim.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  name: OmnichainFactoryProxy
  project: unvault
  code: verified
  code_url: https://etherscan.io/address/0xd27e3cb5d673009c771919f6d61a39da6f416860#code
  copies: 1
  admin: '0x58d36cec908c95943537a14f99d7a7874700c0ce'
value:
  usd: 3
  basis: held
activity: {}
impact: liveness
action: Tell holders and claimants whose accounts take real code to answer ERC-1271 or use vaultExistingNFT and
  claimStrandedToken.
evidence_level: source
checks:
- id: route-views
  source: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 273
  has: sel == SEL_CLAIM_STRANDED_TOKEN_TO ||
  says: the proxy routes claimStrandedTokenTo to the views slot
  for:
  - evidence-3
  - what
- id: delegate
  source: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 313
  has: let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy runs the routed code by delegatecall with all gas
  for:
  - evidence-3
- id: views-slot
  storage: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  slot: '0xd1501c77696fcbfb85b83d2c306aa157f55afade0cf1ec80d2f4d28e97c2c5c1'
  is: '0x000000000000000000000000092f7ae18c53ff20bc02daffe240934514a583ad'
  says: the views slot holds FactoryViews 0x092f7ae1
  for:
  - evidence-3
  - what
- id: core-slot
  storage: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  slot: '0x789edde0928d765ffed36e39a4e57ccb9be377138fee03d6f8e911ffa5ea0b16'
  is: '0x000000000000000000000000925126916ec28525c1fa389f669f06756f654ffa'
  says: the core slot holds FactoryCore 0x92512691
  for:
  - evidence-2
  - evidence-3
- id: paused
  call: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  fn: paused()(bool)
  is: 'false'
  says: the factory is not paused
  for:
  - evidence-3
  - what
- id: consent
  source: '0x092f7ae18c53ff20bc02daffe240934514a583ad'
  file: ethereum/FactoryViews.sol
  line: 764
  has: if (!SignatureChecker.isValidSignatureNow(holder, digest, signature)) revert InvalidSignature();
  says: the holder's custody consent is checked with SignatureChecker
  for:
  - evidence-1
  - what
- id: stranded
  source: '0x092f7ae18c53ff20bc02daffe240934514a583ad'
  file: ethereum/FactoryViews.sol
  line: 855
  has: if (!SignatureChecker.isValidSignatureNow(claimant, digest, signature)) revert InvalidSignature();
  says: the claimant's redirect is checked with SignatureChecker
  for:
  - evidence-1
  - what
- id: stranded-release
  source: '0x092f7ae18c53ff20bc02daffe240934514a583ad'
  file: ethereum/FactoryViews.sol
  line: 861
  has: UnVaultCollection(unvaultAddress).unvault(tokenId, to,
  says: the signed redirect releases the claimant's stranded token to the chosen address
  for:
  - notes
- id: sigchecker-version
  source: '0x092f7ae18c53ff20bc02daffe240934514a583ad'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.8.0
  says: the library is OpenZeppelin 4.8
  for:
  - evidence-1
- id: sigchecker-ecdsa
  source: '0x092f7ae18c53ff20bc02daffe240934514a583ad'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: ECDSA.tryRecover(hash, signature);
  says: ECDSA is tried first
  for:
  - justification
  - what
- id: sigchecker-1271
  source: '0x092f7ae18c53ff20bc02daffe240934514a583ad'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: IERC1271.isValidSignature.selector, hash, signature
  says: ERC-1271 is asked only when ECDSA did not match
  for:
  - action
  - justification
  - what
- id: direct-vault
  source: '0x925126916ec28525c1fa389f669f06756f654ffa'
  file: ethereum/FactoryCore.sol
  lines:
  - 477
  - 478
  has: IERC721(existingCollection).safeTransferFrom(msg.sender, unvaultAddress, tokenId);
  says: vaultExistingNFT pulls the caller's own token into the wrapper without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-claim
  source: '0x925126916ec28525c1fa389f669f06756f654ffa'
  file: ethereum/FactoryCore.sol
  line: 608
  has: if (msg.sender != claimant) revert NotStrandedClaimant();
  says: claimStrandedToken lets the claimant claim by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-claim-release
  source: '0x925126916ec28525c1fa389f669f06756f654ffa'
  file: ethereum/FactoryCore.sol
  line: 614
  has: UnVaultCollection(unvaultAddress).unvault(tokenId, claimant,
  says: the direct claim releases the stranded token to the claimant
  for:
  - notes
- id: team
  source: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 131
  has: keccak256("unvault.factory-core.v1")
  says: the verified source names the UnVault protocol
  for:
  - project
- id: no-collections
  call: '0xd27e3cb5d673009c771919f6d61a39da6f416860'
  fn: totalCollections()(uint256)
  is: '0'
  says: no collection is registered at the block
  for:
  - what
- id: create-open
  source: '0x925126916ec28525c1fa389f669f06756f654ffa'
  file: ethereum/FactoryCore.sol
  line: 113
  has: function createCollection(DeploymentParams memory params, uint256 salt) external payable whenNotPaused nonReentrant
  says: anyone can create a collection while the factory is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d27e3cb5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $3 (0.00154 ETH at the proxy) is credited to no user and the cited checks concern
    NFTs in wrappers; whose should be left empty (not established); what/notice: totalCollections() is 0 at the
    block, so no holder or stranded claimant exists yet; the notice should say no collection is registered yet (the
    card was edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UnVault omnichain factory proxy (runs FactoryViews 0x092f7ae1 by delegatecall): holder custody
    consent and stranded-token redirect check own signatures through OZ 4.8 SignatureChecker (ECDSA first); direct
    vaultExistingNFT and claimStrandedToken stay open. No collection registered yet (totalCollections 0), not paused,
    so dormant. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter''s whose and dormancy objections fixed.
    The collection owner''s ECDSA-only bridge signature is a separate issue.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: consent and redirect use OZ 4.8 SignatureChecker, ECDSA first (FactoryViews.sol:764, 855); direct vaultExistingNFT and claimStrandedToken (FactoryCore.sol:477-478, 608-614) remain; not paused"
  claims: "bd28a88884d386daafea5939e68732a02df60914187202256de596f367acebbd"
related: []
---

## What happens

UnVault's factory checks an NFT holder's signed bridge consent and a stranded claimant's signed redirect. No collection is registered yet; anyone can create one, and it is not paused. ECDSA is tried before ERC-1271: real code without ERC-1271 loses both. Direct calls still vault and claim.

## Evidence

- [The custody consent and claimStrandedTokenTo](https://etherscan.io/address/0x092f7ae18c53ff20bc02daffe240934514a583ad#code) check the signer with OpenZeppelin 4.8 SignatureChecker.
- [vaultExistingNFT and claimStrandedToken](https://etherscan.io/address/0x925126916ec28525c1fa389f669f06756f654ffa#code) let the holder and the claimant act by a direct call.
- [The factory](https://etherscan.io/address/0xd27e3cb5d673009c771919f6d61a39da6f416860#code) runs that code by delegatecall and is not paused.

## Reviewer notes

### Mechanism

The proxy routes vaultExistingForMove, consumeCustodyConsent and claimStrandedTokenTo to the views slice (slot 0xd1501c77... holds 0x092f7ae1...), everything else to FactoryCore (0x92512691...), by delegatecall. vaultExistingForMove (lzSender only) and consumeCustodyConsent (the collection's wrapper only) call _consumeCustodyConsent, which checks the holder's EIP-712 consent with SignatureChecker.isValidSignatureNow (FactoryViews line 764). claimStrandedTokenTo checks the recorded claimant's EIP-712 redirect the same way (line 855) and releases the token to the chosen address. OpenZeppelin 4.8 SignatureChecker tries ECDSA.tryRecover first and asks ERC-1271 only when that does not match the signer (lines 30-40). Under EIP-8151 a signer with real code recovers nothing, so its signature counts only if its new code answers ERC-1271. Direct paths: FactoryCore.vaultExistingNFT pulls the caller's own token into the wrapper (lines 477-478); FactoryCore.claimStrandedToken lets the claimant itself claim, releasing to the claimant (lines 608, 614), not to another address. At the block the factory is not paused and its owner is a Safe. totalCollections() is 0 at the block, so no holder or stranded claimant exists yet; the paths are not closed, since createCollection has no caller gate beyond whenNotPaused and the factory is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271-first check: OpenZeppelin 4.8 SignatureChecker tries ECDSA first and ERC-1271 only on mismatch (lines 30-40); an account whose new code answers ERC-1271 keeps the signed paths.
- Ruled out: a gas amount fixed in code: SignatureChecker and ECDSA forward all gas; the proxy delegates with gas().
- Ruled out: FactoryCore.bridgeExistingCollectionWithOwnerSignature checks a collection owner's signature with ECDSA only (FactoryCore lines 300-301), and no function registers an existing collection without it: a separate notice (entry by own signature) for the reader to file beside this one.
- Ruled out: RoyaltySplitter's beneficiary redirect (SignatureChecker) runs in splitter clones, separate contracts, not at this address.
- Ruled out: the LZ receive slice (0x53da86af...) and the recovery slice (0x3734c5b0...) hold no recovery of their own apart from the RoyaltySplitter source they include.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
