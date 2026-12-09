---
id: leftoverexchanger-6ea77f83-signed-shortcut-lost
format: 2
title: Exchanger's owner signatures stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner key moves to real code; the owner can still act by calling the contract
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  name: LeftoverExchanger
  code: verified
  code_url: https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the owner's direct calls instead of signed orders before moving the owner account to real code.
evidence_level: source
checks:
- id: erc1271
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  line: 74
  has: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
  says: a signature counts only if it recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  line: 19
  has: address private immutable _OWNER;
  says: the owner is immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 25
  - 27
  has: _OWNER = owner;
  says: the owner is set only in the constructor
  for:
  - what
- id: onlyowner
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  line: 30
  has: if(msg.sender != _OWNER) revert OnlyOwner();
  says: owner functions check the caller, not a signature
  for:
  - what
  - whose
- id: rescue
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/BalanceManager.sol
  lines:
  - 203
  - 204
  has: function rescueEther() external onlyOwner {
  says: funds held go to the owner
  for:
  - whose
- id: recover-gas
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: '@1inch/solidity-utils/contracts/libraries/ECDSA.sol'
  line: 125
  has: pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))
  says: the recovery gets all gas
  for:
  - what
- id: owner-in-code
  bytecode: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  has: 7f000000000000000000000000a98f85f55f259ef41548251c93409f1d60e804e4
  says: the runtime code embeds the owner key
  for:
  - notes
- id: owner-eoa
  code: '0xa98f85f55f259ef41548251c93409f1d60e804e4'
  is: empty
  says: the owner key's account has no code
  for:
  - notes
- id: owner-live
  nonce: '0xa98f85f55f259ef41548251c93409f1d60e804e4'
  min: 12906
  says: the owner key is live
  for:
  - notes
- id: direct-calls
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/BalanceManager.sol
  line: 45
  has: function arbitraryCalls(address[] calldata targets, bytes[] calldata arguments, uint256[] calldata values)
    public payable onlyOwner {
  says: the owner can make the contract call anything directly
  for:
  - action
  - justification
  - what
- id: makecalls
  source: '0x6ea77f83ec8693666866ece250411c974ab962a8'
  file: contracts/LeftoverExchanger.sol
  line: 57
  has: function makeCalls(Call[] calldata calls) public payable onlyOwner {
  says: a second direct call path for the owner
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This exchanger signs for itself (ERC-1271) only when the signature recovers to its owner key, fixed at deployment. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still do the same by calling the contract directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code) accepts a signature only if ECDSA recovers the immutable owner.

## Reviewer notes

### Mechanism

isValidSignature (LeftoverExchanger.sol line 74) returns the magic value only when ECDSA.recover(hash, signature) equals _OWNER, an immutable set in the constructor (lines 19, 25-27). ECDSA.recover calls the precompile with all gas (gas()). The runtime code embeds 0xa98f85f55f259ef41548251c93409f1d60e804e4 as the immutable; that account has no code and nonce 12,906 at the block. No setter, no proxy, no delegatecall: the key cannot be replaced. Every owner function (arbitraryCalls, transfer, rescueEther, ...) checks msg.sender == _OWNER, which a contract account still passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: ECDSA.recover forwards gas() to the precompile (ECDSA.sol line 125).
- Ruled out: an upgrade or setter: the tool found no proxy slots, no delegatecall and no upgrade selector; _OWNER is immutable.
- Ruled out: unset key: the owner is an EOA with 12,906 transactions.
- Ruled out: signer-upgrade-only: nothing, not even an upgrade, replaces the key, so it is the fixed-signer issue.
- Ruled out: what is at stake: the address holds nothing at the block and had no calls in the 90 days to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
