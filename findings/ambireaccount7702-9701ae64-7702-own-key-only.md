---
id: ambireaccount7702-9701ae64-7702-own-key-only
format: 2
title: Ambire account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  add a key first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9701ae64b07b51050934c683d35265c53c60f481'
  name: AmbireAccount7702
  project: ambire
  code: verified
  code_url: https://etherscan.io/address/0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d#code
  copies: 172118
  family: f5967d8dcd9e2017576d3f8379176e12
value:
  usd: 217115
  whose: users
  basis: held
activity:
  txs_90d: 62
impact: funds-locked
action: Tell Ambire account holders to keep the EIP-7702 delegation, or add another key with setAddrPrivilege, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x9701ae64b07b51050934c683d35265c53c60f481'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the account's code is an EIP-7702 delegation to the verified AmbireAccount7702 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x9701ae64b07b51050934c683d35265c53c60f481'
  is: 253
  says: 'the account has a nonce of 253: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9701ae64b07b51050934c683d35265c53c60f481'
  is: '119198277487185178959'
  says: the account's ETH balance
  for:
  - evidence-3
- id: privself
  call: '0x9701ae64b07b51050934c683d35265c53c60f481'
  fn: privileges(address)(bytes32)
  args:
  - '0x9701ae64b07b51050934c683d35265c53c60f481'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the account's own address holds privilege 2
  for:
  - evidence-1
  - what
- id: privep
  call: '0x9701ae64b07b51050934c683d35265c53c60f481'
  fn: privileges(address)(bytes32)
  args:
  - '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000007171'
  says: the EntryPoint holds only the marker privilege
  for:
  - notes
- id: ambnonce
  call: '0x9701ae64b07b51050934c683d35265c53c60f481'
  fn: nonce()(uint256)
  is: '0'
  says: the account's signed-execute counter is 0
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9701ae64b07b51050934c683d35265c53c60f481'
  is: '1116121000000000000'
  says: the account holds 1.116 WETH
  for:
  - evidence-3
- id: name
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount7702.sol
  line: 13
  has: contract AmbireAccount7702 is AmbireAccount {
  says: the verified logic is Ambire's AmbireAccount7702
  for:
  - action
  - name
  - what
- id: own
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount7702.sol
  line: 17
  has: if (key == address(this)) return bytes32(uint256(2));
  says: the logic grants the account's own address a privilege in its code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: epmark
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount7702.sol
  line: 20
  has: if (key == ENTRY_POINT) return ENTRY_POINT_MARKER;
  says: the EntryPoint constant gets only the marker privilege
  for:
  - notes
- id: stored
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount7702.sol
  line: 22
  has: return getAmbireStorage().privileges[key];
  says: every other key's privilege is read from the account's storage
  for:
  - action
  - evidence-1
  - what
- id: setpriv
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount.sol
  lines:
  - 97
  - 101
  has: require(msg.sender == address(this), 'ONLY_ACCOUNT_CAN_CALL');
  says: setAddrPrivilege writes a key's privilege and only the account itself can call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount.sol
  lines:
  - 156
  - 165
  has: require(privileges(signerKey) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: execute recovers the signer and requires it to hold a privilege
  for:
  - evidence-2
  - what
- id: multi
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount.sol
  line: 179
  has: for (uint256 i = 0; i != toExec.length; i++) execute(toExec[i].calls, toExec[i].signature);
  says: executeMultiple runs each bundle through the signature-checked execute
  for:
  - notes
- id: bysender
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount.sol
  lines:
  - 187
  - 192
  has: require(privileges(msg.sender) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');
  says: executeBySender runs calls only for a privileged caller
  for:
  - what
- id: uop
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount.sol
  lines:
  - 347
  - 352
  has: if (privileges(signer) == bytes32(0)) return SIG_VALIDATION_FAILED;
  says: user operations need a signature that recovers to a privileged key
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/AmbireAccount.sol
  lines:
  - 254
  - 261
  has: 'if (uint256(privileges(recovered)) > (usedUnprotected ? 1 : 0)) {'
  says: the account's ERC-1271 reply needs a signature that recovers to a privileged key
  for:
  - evidence-2
- id: ecdsa
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/libs/SignatureValidator.sol
  line: 113
  has: signerKey = ecrecover(hash, v, r, s);
  says: the standard signature modes recover the signer with ecrecover
  for:
  - evidence-2
  - what
- id: smartwallet
  source: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  file: contracts/libs/SignatureValidator.sol
  lines:
  - 149
  - 159
  has: require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), 'SV_WALLET_INVALID');
  says: the SmartWallet mode asks a signer with code through ERC-1271 and returns that signer as the key
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: privlogs
  logs: '0x9701ae64b07b51050934c683d35265c53c60f481'
  topic: '0x08ac40e0195c5998554e98853c23964a13a24309e127b2d016e8ec4adecf5e83'
  from: 26098033
  to: 26438999
  count: 0
  says: no LogPrivilegeChanged from this account since it delegated (block 26,098,033)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9701ae64-own, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 253; 119.20 ETH, 1.12 WETH) delegated to Ambire''s AmbireAccount7702
    0x5a7f...6f6d since its own type-4 transaction at block 26,098,033. The code gives the account itself privilege
    2 and the EntryPoint a non-signer marker; other keys come only from storage the account writes (setAddrPrivilege,
    reverts for anyone else). Re-rated LOW -> INFORMATIONAL PQ-20 notice, impact funds-locked: as real code its
    own key recovers nothing (SV_ZERO_SIG), executeBySender needs a privileged caller, the EntryPoint path needs
    a privileged signer, and EIP-3607 stops it sending. Fix: keep the delegation or add a key with setAddrPrivilege
    first (succeeds from the account at the block). Reader correction: answered the author''s question by scanning
    LogPrivilegeChanged (topic 0x08ac...5e83) from Pectra (22,431,084) to 26,438,999 in 10,000-block windows: none;
    added a logs check from its delegation block (count 0), removed the question, so the card is confirmed. Refuter
    agreed with no objection; its note that earlier blocks were unscanned is answered by the reader''s scan from
    Pectra. The pre-review card findings/ambire-5a7fc113-fixed-signer.md names a fixed relayer key the code does
    not contain; listed for the owner.'
related: []
---

## What happens

This account runs Ambire's wallet logic through an EIP-7702 delegation, which keeps working. The logic trusts the account's own key, and other keys only if the account adds them; it has added none. As real code it could not sign for itself, and EIP-3607 stops it sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d#code) grants the account itself a privilege in code; other keys come from storage only the account writes.
- Its [signed paths](https://etherscan.io/address/0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d#code) (execute, user operations, ERC-1271) recover the signer with ECDSA and require a privileged key.
- The [account](https://etherscan.io/address/0x9701ae64b07b51050934c683d35265c53c60f481) delegates to this logic and holds 119.20 ETH and 1.12 WETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 253) whose code is the EIP-7702 indicator to AmbireAccount7702 0x5a7f...6f6d. privileges(key) (lines 16-23) returns 2 for address(this), the marker 0x7171 for the EntryPoint constant, and otherwise the value stored for the key, which only the account itself writes (setAddrPrivilege, lines 97-101). execute (lines 140-172) recovers the signer through SignatureValidator (ecrecover, line 113, in the standard modes) and requires a privilege; validateUserOp and isValidSignature do the same. executeBySender (lines 187-192) needs a privileged caller; the EntryPoint reaches it only after validateUserOp, and its paymaster-sponsored executeMultiple mode still runs the signature-checked execute (line 179). The account's signed-execute counter is 0 at the block. As a delegation it keeps recovering under EIP-8151. If the account took this logic as real code, its own key would recover nothing, and EIP-3607 would stop it sending, so it could not call executeBySender itself either: unless it first added another key, nothing could move what it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 172,118 addresses run this code.
- Ruled out: another key: other privileges come from storage (line 22) only the account writes (lines 97-101); it added none: no LogPrivilegeChanged since it delegated at block 26,098,033 (reader's log read). Signed-execute counter: 0.
- Ruled out: the EntryPoint: it holds only the marker (line 20); validateUserOp needs a privileged signer (lines 347-352), and sponsored executeMultiple still checks signatures in execute (line 179).
- Ruled out: ERC-1271: SmartWallet mode asks a privileged contract key (SignatureValidator 149-159); the account's own reply recovers its own key (254-261).
- Ruled out: unused-implementation: a live account (nonce 253, 119.2 ETH), not the logic; the logic 0x5a7fc113... and the other ~172,000 accounts delegating to it are their own rows.
- Ruled out: breaks-by-itself: plain ecrecover with all gas; replays 0xe8a16b54, 0xa1f284e5 pass under EIP-8151 alone.
- Ruled out: conflict: findings/ambire-5a7fc113-fixed-signer.md and the earlier cards for 0x9701ae64/0x66b71dc6 (LOW) name a fixed relayer key; the code fixes only the account itself (lines 16-23). Their exit, executeBySender, needs a privileged caller; real code cannot send (EIP-3607).
- Ruled out: signed-shortcut-lost here: keys the account adds keep the SmartWallet (ERC-1271) mode and executeBySender after taking real code; only the own key's loss remains, this card. That row is proposed not-affected.
- Ruled out: reader: the open question on its LogPrivilegeChanged logs is answered by the reader's scan from its delegation block 26,098,033 (the earliest block its code is this delegation) to 26,438,999: none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
