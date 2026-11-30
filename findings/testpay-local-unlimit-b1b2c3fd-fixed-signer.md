---
id: testpay-local-unlimit-b1b2c3fd-fixed-signer
format: 2
title: testpay deposits lock if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the fixed signer moves its own account to real code; the contract has no owner,
  setter or upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  name: testpay_local_unlimit
  code: verified
  code_url: https://etherscan.io/address/0xb1b2c3fda82979fa5639a334f695f5ff9f46395f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3125
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the ETH with unattend before moving signer 0xc5d8f043 to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecr
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 62
  has: ==0xc5D8f043b6a4983C8C2EE6A1eD5ca6bd35007A83);
  says: unattend needs the recovered signer to equal a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 86
  has: addr=ecrecover(b2, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - what
- id: exit
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 63
  has: who.transfer(amount);
  says: the transfer follows the signature check
  for:
  - evidence-1
  - what
- id: att
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  lines:
  - 24
  - 30
  has: function attend() public payable{
  says: attend accepts deposits
  for:
  - what
- id: noowner
  selector: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  fn: owner()
  absent: true
  says: no owner function
  for:
  - justification
  - what
- id: signercode
  code: '0xc5d8f043b6a4983c8c2ee6a1ed5ca6bd35007a83'
  is: empty
  says: the signer is an ordinary key at the block
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  is: '1731731111000000000'
  says: the contract holds 1.73 ETH
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b1b2c3fd, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: testpay_local_unlimit: the 1.73 ETH leave only through unattend, which needs a signature from
    the constant address 0xc5d8f043 (still active); no owner, setter or upgrade. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Candidate: whose deposits these are needs the attend logs. Refuter agreed with no objection.'
related: []
---

## What happens

testpay takes ETH deposits with attend and holds 1.73 ETH. ETH leaves only through unattend, which needs an ECDSA signature from one address fixed in the code. If that address takes real code, no withdrawal passes and the ETH stays locked; an EIP-7702 delegation keeps working.

## Evidence

- [unattend](https://etherscan.io/address/0xb1b2c3fda82979fa5639a334f695f5ff9f46395f#code) pays out only when the recovered address equals 0xc5D8f043, a constant.

## Reviewer notes

### Mechanism

attend (lines 24-30) credits deposits. unattend (54-65) checks a hash-lock preimage, then recovers a signature with ecrecover (decode, 68-87) and requires it to equal the constant 0xc5D8f043b6a4983C8C2EE6A1eD5ca6bd35007A83 before who.transfer(amount). receive() only accepts ETH; no other function sends ETH, and there is no owner, setter or proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: raw ecrecover only (line 86).
- Ruled out: another exit: only unattend transfers ETH (line 63).

### Questions

- Who deposited the 1.73 ETH (the signer's operator or outside users)? The reader's attend transactions would show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
