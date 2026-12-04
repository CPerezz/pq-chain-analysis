---
id: contract-688fb924-rotate-signer-before-migrating
format: 2
title: Nexus account must add another owner before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes real code before adding another owner; its EIP-7702 delegation
  keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  code: verified
  code_url: https://etherscan.io/address/0x000000000032ddc454c3bdcba80484ad5a798705#code
  copies: 75579
  family: 1b879468be69c602340cc59144f01635
value:
  usd: 145
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or add another owner with OwnableValidator's addOwner, before this account
  takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  is: delegation
  target: '0x000000000032ddc454c3bdcba80484ad5a798705'
  says: the account's code is an EIP-7702 delegation to the verified Nexus logic
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  is: 1
  says: 'the account has nonce 1: an EOA'
  for:
  - whose
- id: accountid
  call: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account names itself biconomy.nexus.1.2.0
  for:
  - what
- id: initialized
  call: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  fn: isInitialized()(bool)
  is: 'true'
  says: the account is initialized
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  is: '80138941147727116'
  says: the account holds 0.080 ETH
  for:
  - what
  - whose
- id: validators-empty
  call: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no validator besides the default is installed
  for:
  - what
- id: executors
  call: '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 20
  is:
  - - '0x00000000005ad9ce1f5035fd62ca96cef16adaaf'
  - '0x0000000000000000000000000000000000000001'
  says: one executor module, 0x00000000005ad9ce...adaaf, is installed
  for:
  - evidence-3
  - what
- id: imm
  bytecode: '0x000000000032ddc454c3bdcba80484ad5a798705'
  has: 7f000000000000000000000000000000000013fdb5234e4e3162a810f54d9f7e98
  says: the Nexus code holds OwnableValidator 0x...13fdb5...7e98 as a constant, its default validator
  for:
  - evidence-2
  - what
- id: n-validate
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/Nexus.sol
  lines:
  - 140
  - 142
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: Nexus hands each user operation to a validator module
  for:
  - evidence-2
  - what
- id: n-default
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/base/ModuleManager.sol
  lines:
  - 610
  - 616
  has: return _DEFAULT_VALIDATOR;
  says: a zero validator in the nonce selects the default validator
  for:
  - evidence-2
  - what
- id: n-1271
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/Nexus.sol
  lines:
  - 390
  - 393
  has: try IValidator(validator).isValidSignatureWithSender(msg.sender, hash, signature_) returns (bytes4 res) {
  says: the account's ERC-1271 replies come from a validator module
  for:
  - what
- id: n-execute
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/Nexus.sol
  line: 150
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: execute is callable only by the EntryPoint
  for:
  - evidence-2
  - what
- id: n-entrypoint
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: onlyEntryPoint refuses any other caller
  for:
  - evidence-2
  - what
- id: n-executor
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/base/ModuleManager.sol
  line: 76
  has: require(_getAccountStorage().executors.contains(msg.sender), InvalidModule(msg.sender));
  says: executeFromExecutor needs an installed executor module
  for:
  - what
- id: n-gate
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/Nexus.sol
  lines:
  - 315
  - 316
  has: if (_amIERC7702()) {
  says: the own-key initialization runs only for an EIP-7702 account
  for:
  - notes
- id: n-own
  source: '0x000000000032ddc454c3bdcba80484ad5a798705'
  file: contracts/Nexus.sol
  line: 332
  has: require(ECDSA.recover(initDataHash, signature) == address(this), InvalidSignature());
  says: that initialization compares the recovery with the account itself
  for:
  - notes
- id: v-owners
  call: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  fn: getOwners(address)(address[])
  args:
  - '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  is:
  - '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  says: the validator's only owner for this account is the account itself
  for:
  - evidence-1
  - justification
  - what
- id: v-threshold
  call: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  fn: threshold(address)(uint256)
  args:
  - '0x688fb924b082d02ffb97ac7b1acdfb67701474bf'
  is: '1'
  says: one owner signature is enough
  for:
  - action
  - evidence-1
  - what
- id: v-userop
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 268
  - 269
  has: userOp.sender, ECDSA.toEthSignedMessageHash(userOpHash), userOp.signature
  says: validateUserOp checks the operation against the sender account's owner list
  for:
  - evidence-1
  - what
- id: v-1271
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 298
  has: bool isValid = _validateSignatureWithConfig(msg.sender, hash, data);
  says: ERC-1271 requests are checked against the calling account's owner list
  for:
  - what
- id: v-config
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 394
  has: if (owners.contains(account, signers[i])) {
  says: only recovered signers in the account's owner list count
  for:
  - evidence-1
  - what
- id: cs-ecdsa
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: CheckNSignatures.sol
  line: 63
  has: '_signer = ECDSA.tryRecover({ hash: dataHash, v: v, r: r, s: s });'
  says: an ordinary signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cs-1271
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: CheckNSignatures.sol
  line: 118
  has: ISignatureValidator(_signer).isValidSignature(dataHash, contractSignature)
  says: a v=0 signature asks the named signer through ERC-1271, here the account itself
  for:
  - what
- id: v-add
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 182
  - 202
  has: owners.push(account, owner);
  says: addOwner adds an owner to the calling account's list
  for:
  - action
  - justification
- id: v-add-sender
  source: '0x000000000013fdb5234e4e3162a810f54d9f7e98'
  file: src/OwnableValidator/OwnableValidator.sol
  line: 184
  has: address account = msg.sender;
  says: addOwner acts for the account that calls it
  for:
  - action
- id: tx
  tx: '0x81808e4e118d8e40cfa350e853cf2c5d02f0c81472c42ed61d776bed021699e3'
  to: '0x00000000005ad9ce1f5035fd62ca96cef16adaaf'
  ok: true
  says: an intent for the account ran through its executor at block 25,697,863 (2026-08-06)
  for:
  - evidence-3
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-688fb924, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''only its executor module could still move funds'' is wrong. The installed executor
    is a Rhinestone IntentExecutor that checks the account''s own signature through ERC-1271 (the same validator),
    and its fixed caller has Permit2 verify the account''s signature first. Write: ''With real code that key stops
    counting and it cannot send; its intent executor also needs the account''s signature, so nothing moves the funds.''
    If a session or emissary key is set, say so instead.; impact: funds-locked c (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on Nexus 1.2.0 (75,579 addresses), re-filed as rotate-signer: user operations
    need OwnableValidator''s stored owner, which is the account itself (addOwner can change it); its Rhinestone
    intent executor also needs the account''s signature via ERC-1271 back to the same validator, so as real code
    its 0.080 ETH locks (no session or emissary key found); last activity found 2026-08-06. LOW -> INFORMATIONAL
    PQ-17, funds-locked, candidate. Refuter''s what-3 fix applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This account runs Nexus 1.2.0 by EIP-7702 delegation, which keeps working; it holds 0.080 ETH. Its user operations need a signature of its validator's sole owner: the account itself. As real code that key stops counting and it cannot send; its intent executor needs the same signature, so funds stay.

## Evidence

- [OwnableValidator](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) counts a signature only when it recovers a listed owner; this account lists only itself, threshold 1.
- [Nexus](https://etherscan.io/address/0x000000000032ddc454c3bdcba80484ad5a798705#code) runs execute only for the EntryPoint, after that validator approves the operation.
- Its last activity found is an intent run on 2026-08-06 in this [transaction](https://etherscan.io/tx/0x81808e4e118d8e40cfa350e853cf2c5d02f0c81472c42ed61d776bed021699e3).

## Reviewer notes

### Mechanism

EOA (nonce 1) delegated by EIP-7702 to Nexus 0x000000000032ddc454c3bdcba80484ad5a798705 (biconomy.nexus.1.2.0), initialized. validateUserOp (Nexus 140-142) uses the validator named in the nonce; zero selects the immutable default (ModuleManager 610-616), OwnableValidator 0x...13fdb5...7e98 per the bytecode; no other validator is installed. OwnableValidator (268-269, 298) recovers each signature by ECDSA (CheckNSignatures 63) or, for v=0, asks the named signer by ERC-1271 (118), and counts signers in the account's owner list (394): only the account itself, threshold 1. With real code the recovery returns nothing, and an ERC-1271 request to the account returns through Nexus.isValidSignature (390-393) to the same list. execute is onlyEntryPoint (Nexus 150, BaseAccount 44). addOwner (182-205) lets the account add any owner. executeFromExecutor is open to installed executors (ModuleManager 76); one is installed and ran the account's last intents.

### Checks

- Header facts: this address alone, at block 26,438,999; 75,579 addresses run this code.
- Ruled out: the old root issue and the earlier removal: Nexus's own-address recoveries (initializeAccount 316/332, PREP mode) need a 7702 delegation or an uninitialized account; the real gate is OwnableValidator's stored owner list, which addOwner can extend, so it is filed as an owner key to rotate, as for the Coinbase 7702 account 0x96732e45.
- Ruled out: an ERC-1271 route for the own key with real code: a v=0 signature asks the account itself, which runs the same validator and owner list.
- Ruled out: a break with nobody migrating: a delegation still recovers under EIP-8151; no replay is listed and tryRecover passes all but 1/64 of the gas.
- Ruled out: use: no call in the 90 days to the block; last activity found 2026-08-06 (block 25,697,863); it holds 0.080 ETH, so it is not dropped.
- Ruled out: copies: 75,579 accounts run this code; EIP-7702 accounts get no copy rows.

### Questions

- The installed executor 0x00000000005ad9ce1f5035fd62ca96cef16adaaf (beacon proxy, implementation 0x32dd9e5b14bca03100d0bc1d241fed71b7e49536 unverified) has a function (0xbc325d1f) that, for the fixed caller 0x000000000006e2569caf8ff021810790e0a0d740 (unverified proxy), runs a batch on the account with no signature check of its own. If that caller does not require the account's signature, funds could still move and impact would be liveness.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
