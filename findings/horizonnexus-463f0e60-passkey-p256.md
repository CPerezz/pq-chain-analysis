---
id: horizonnexus-463f0e60-passkey-p256
format: 2
title: Passkey-only smart account; whoever forges its P-256 key takes its funds
status: confirmed
severity: MEDIUM
justification: One P-256 passkey controls the account; its owner can fix it by installing a post-quantum validator.
category: classical-exposure
pattern: PQ-9
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  name: HorizonNexus
  project: null
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x00000000029d9c8b864dd51d6bb0d99fb72d650b
  proxy_of: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Install a post-quantum validator with a passkey-signed operation, then uninstall WebAuthnValidator.
evidence_level: source
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  is: '1672992584514656'
  says: the account holds 0.0017 ETH
  for:
  - evidence-3
- id: accountid
  call: '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  fn: accountId()(string)
  is: Gemini Horizon-1.0.0
  says: the account runs Gemini Horizon 1.0.0
  for:
  - what
- id: validators
  call: '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  - '0x0000000000000000000000000000000000000001'
  says: WebAuthnValidator is the only installed validator
  for:
  - what
  - evidence-2
  - justification
- id: executors
  call: '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no executor is installed
  for:
  - notes
- id: hook
  call: '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  fn: getActiveHook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no hook is installed
  for:
  - notes
- id: pubkey
  call: '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  fn: webAuthnValidatorStorage(address)(uint256,uint256)
  args:
  - '0x463f0e60f935b1766be802a80a6b632bc229bf1a'
  is:
  - '15291333920790657351884082816707800029045612346430134738465097783230259668155'
  - '93191908504848818686374711109464262794780107944184136882724612816021820413494'
  says: the validator stores the account's P-256 public key on chain
  for:
  - what
  - evidence-2
- id: default
  bytecode: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  has: 7f0000000000000000000000007ab16ff354acb328452f1d445b3ddee9a91e9e69
  says: the implementation's default validator is the same WebAuthnValidator
  for:
  - notes
  - what
- id: wa-validate
  source: '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  file: WebAuthnValidator.sol
  line: 87
  has: return _verifySignature(msg.sender, _userOpHash, _userOp.signature);
  says: validateUserOp checks the operation's signature
  for:
  - evidence-1
  - what
- id: wa-verify
  source: '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  file: WebAuthnValidator.sol
  line: 121
  has: bool isValid = WebAuthn.verifySignature(
  says: the signature is a WebAuthn assertion
  for:
  - evidence-1
  - what
  - justification
- id: p256
  source: '0x7ab16ff354acb328452f1d445b3ddee9a91e9e69'
  file: P256.sol
  line: 10
  has: address constant PRECOMPILED_VERIFIER = 0x0000000000000000000000000000000000000100;
  says: the curve is P-256, through the precompile
  for:
  - evidence-1
  - what
- id: nx-validate
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: Nexus.sol
  line: 141
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: Nexus asks the validator
  for:
  - what
- id: nx-execute
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: Nexus.sol
  line: 149
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook {
  says: execute needs the EntryPoint
  for:
  - evidence-3
- id: nx-install
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: Nexus.sol
  line: 231
  has: function installModule(uint256 moduleTypeId, address module, bytes calldata initData) external payable virtual override
    onlyEntryPointOrSelf {
  says: modules change through a validated operation
  for:
  - action
  - justification
- id: no-upgrade
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: HorizonNexus.sol
  line: 136
  has: revert DirectUpgradeDisabled();
  says: direct upgrades are disabled
  for:
  - notes
- id: mm-uninstall
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: ModuleManager.sol
  line: 236
  has: validators.pop(prev, validator);
  says: uninstalling a validator has no last-validator guard
  for:
  - notes
- id: mm-default
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: ModuleManager.sol
  line: 70
  has: _DEFAULT_VALIDATOR = _defaultValidator;
  says: the default validator is immutable in the singleton
  for:
  - notes
- id: mm-fallback
  source: '0x00000000029d9c8b864dd51d6bb0d99fb72d650b'
  file: ModuleManager.sol
  line: 645
  has: return _DEFAULT_VALIDATOR;
  says: an operation whose nonce encodes the zero validator validates against the default even when it is not installed
  for:
  - notes
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WebAuthnValidator is the account's only validator and checks one P-256 passkey whose public key sits on chain; no other signature path is installed."
  claims: "613a4b40a3bcec521f48efabbadf52e79320c150642af301391ae4a26afe86b6"
- who: "skylenet:T-01a26047-4b23-77e1-8498-a99fa98a3df9, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check holds on the node: WebAuthnValidator is the account's only validator and stores its P-256 key; Nexus validates through it and execute runs only via the EntryPoint"
  claims: "057058ab498049fa65f7efde48428c0b39d127919ff83603063e09de4c6d09d5"
related: []
---

## What happens

This HorizonNexus account ("Gemini Horizon") accepts operations signed by one P-256 passkey, checked by its only validator, WebAuthnValidator. Whoever recovers that passkey's private key from its public key, stored on chain, signs as the owner and moves the account's funds.

## Evidence

- [WebAuthnValidator](https://etherscan.io/address/0x7ab16ff354acb328452f1d445b3ddee9a91e9e69#code) validates every user operation as a WebAuthn P-256 signature against the account's stored public key.
- The [account](https://etherscan.io/address/0x463f0e60f935b1766be802a80a6b632bc229bf1a#readProxyContract) has WebAuthnValidator as its only validator, and the validator stores its P-256 public key.
- The account holds 0.0017 ETH; Nexus [execute](https://etherscan.io/address/0x00000000029d9c8b864dd51d6bb0d99fb72d650b#code) runs only through the EntryPoint after validation.

## Reviewer notes

### Mechanism

An ERC-1967 proxy of HorizonNexus 0x00000000029d9c8b864dd51d6bb0d99fb72d650b, a Nexus 1.2.0 fork whose immutable default validator is also WebAuthnValidator 0x7ab16ff354acb328452f1d445b3ddee9a91e9e69. validateUserOp hands the operation to the validator (Nexus.sol 139-141); WebAuthnValidator verifies a WebAuthn assertion with P256 (the 0x100 precompile or Daimo's verifier) against webAuthnValidatorStorage[account] (WebAuthnValidator.sol 87, 121). execute is onlyEntryPoint (Nexus.sol 149); modules change only through the EntryPoint or the account itself (231). Direct upgrades are disabled (HorizonNexus.sol 136); upgradeToLatest needs the account's own operation and consent. No executor and no hook are installed.

### Checks

- The default validator is immutable in the singleton and answers even when it is not installed, and uninstalling a validator has no last-validator guard: WebAuthnValidator can be uninstalled once another validator is installed, but the default cannot be retired.
- Header facts: this address alone, at block 26,590,000.
- Ruled out: an ECDSA path: the only validator, installed and default, is WebAuthnValidator.
- Ruled out: executors or hooks that move funds: none is installed.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source and on-chain calls (task #557, row 43 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading; the uninstall and default-validator questions answered from ModuleManager.sol (task #849).
- 2026-12-10: code_url points at the implementation's Sourcify page, where its verified source is; Etherscan has no source for the proxy (task #1249).
