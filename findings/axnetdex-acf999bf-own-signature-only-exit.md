---
id: axnetdex-acf999bf-own-signature-only-exit
format: 2
title: AXNetDEX depositors whose accounts take real code can no longer withdraw
status: candidate
severity: INFORMATIONAL
justification: Withdrawals need the depositor's own ECDSA signature; real code at its account locks its balance.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  name: AXNETDEX
  label: AXNetDEX
  code: verified
  code_url: https://etherscan.io/address/0xacf999bfa9347e8ebe6816ed30bf44b127233177#code
  copies: 1
  admin: '0xb1c45187ec238431032ed0989b90d5c8acccabf4'
value:
  usd: 1784
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw every deposit through an admin before moving the depositor's account to real code.
evidence_level: source
checks:
- id: withdraw-sig
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 133
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: adminWithdraw pays out only when the signature recovers to the user named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-admin
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 128
  has: function adminWithdraw(address token, uint amount, address user, uint nonce, uint8 v, bytes32 r, bytes32
    s, uint feeWithdrawal) public onlyAdmin {
  says: the only withdrawal function is admin-only and takes the user's signature
  for:
  - action
  - justification
  - what
- id: send
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 143
  has: assert(user.send(amount));
  says: ether is paid with a 2,300-gas send
  for:
  - evidence-1
  - what
- id: no-fallback
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  lines:
  - 97
  - 99
  has: revert();
  says: the fallback reverts
  for:
  - justification
- id: eth-total
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  is: '839865800000000000'
  says: the contract holds 0.8399 ETH
  for:
  - evidence-2
  - whose
- id: eth-fee
  call: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x85705e200AC08C150bA560B5167078Ffcb4fCE0f'
  is: '127890611910038400'
  says: 0.1279 ETH of it is credited to the fee account; the rest to other depositors
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-acf999bf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AXNetDEX exchange (verified). Deposits leave only through the admin-only adminWithdraw, which needs
    the depositor''s own ECDSA signature (line 133). There is no withdraw, emergency, inactivity, rescue or selfdestruct
    path, no ERC-1271, and the fallback reverts; ETH goes out by a 2,300-gas send. Moved signed-shortcut-lost LOW
    -> own-signature-only-exit INFORMATIONAL PQ-16, funds-locked. Holds 0.84 ETH: 0.13 ETH is the fee account''s
    and the rest depositors'', so ''mixed''. The owner is a live account without code. Dormant (no calls in 90 days).
    Candidate: whether the admin side still runs. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw (AXNETDEX.sol:128-145) is the only payout, requires ecrecover == user (line 133), pays ETH by send; fallback reverts; no ERC-1271"
  claims: "3e3d0d33a56b0f8b19312400b2b60b45497d51988ddeb4d779fa833006d906ba"
related: []
---

## What happens

AXNetDEX holds deposits that leave only through adminWithdraw, which needs the depositor's own ECDSA signature. A depositor whose account takes real code can no longer sign it, so its balance stays locked; an EIP-7702 delegation keeps working. Ether is paid with a 2,300-gas send.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0xacf999bfa9347e8ebe6816ed30bf44b127233177#code) requires the signature to recover to the user and pays ether with send.
- [Contract](https://etherscan.io/address/0xacf999bfa9347e8ebe6816ed30bf44b127233177#code) holds 0.84 ETH, 0.13 ETH of it credited to the fee account.

## Reviewer notes

### Mechanism

deposit and depositToken credit tokens[token][msg.sender] (lines 114-126). The only function that debits a balance and pays it out is adminWithdraw (lines 128-149): it is onlyAdmin (owner or an admin, lines 105-108), recomputes sha256(this, token, amount, user, nonce) and requires ecrecover of its prefixed hash to equal user (line 133), then pays ether with user.send (line 143) or tokens with transfer. trade and cancelOrder (lines 163-191) also require the maker's and taker's or user's signatures but only move balances inside the contract. There is no ERC-1271 path and the fallback reverts (lines 97-99). Under EIP-8151 a depositor whose account has real code cannot produce a signature that recovers, so no admin can withdraw for it; the fee account's own balance leaves the same way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct withdraw by the depositor: the contract has no withdraw function besides onlyAdmin adminWithdraw (lines 114-191).
- Ruled out: an owner path that moves a user's balance without the user's signature: setAdmin and changeFeeAccount only change roles (lines 101-112).
- Ruled out: an ERC-1271 path for depositors with code: none in the source.

### Questions

- The contract had no calls in the 90 days before the block and its last recovery seen is at block 7,031,783; whether the owner (an EOA, nonce 33) still runs the admin side is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
