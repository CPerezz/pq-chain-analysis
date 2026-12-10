---
id: contract-2299fe4d-wallet-owner-keys
format: 2
title: Smart account is controlled by two passkeys, checked on the P-256 curve
status: confirmed
severity: MEDIUM
justification: Both signers are P-256 passkeys; forging both moves the account's funds, and only its owners can replace them.
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x2299fe4d393bc0fe84f61ab83c652210d059cb68'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xd331e14aebcc7c687103aade31fb9753675a96ea9c9a285e62619e85acc2b622.sol
  proxy_of: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add post-quantum signers to the account and remove both passkeys, keeping its threshold met.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x2299fe4d393bc0fe84f61ab83c652210d059cb68'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: validate
  selector: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the account validates ERC-4337 operations
  for:
  - what
- id: add-signers
  selector: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  fn: addSigners(bytes[])
  says: signers can be added
  for:
  - what
  - action
- id: remove-signers
  selector: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  fn: removeSigners(bytes[])
  says: signers can be removed
  for:
  - what
  - action
- id: code-first
  bytecode: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  has: 630b135d3f
  says: the code asks signers with code through ERC-1271 (0x1626ba7e)
  for:
  - what
  - evidence-2
- id: verifier-path
  bytecode: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  has: 62495a6360e31b
  says: signers longer than an address go to a verifier contract (0x024ad318)
  for:
  - what
- id: recover
  bytecode: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code also holds an ECDSA recovery for signers without code
  for:
  - what
- id: signer-1
  logs: '0x2299fe4d393bc0fe84f61ab83c652210d059cb68'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26438784
  to: 26590000
  count: 2
  has: f54a4777e9661044c19d80adb13f2cece9ae6317eba8b4978b322c75f3e7bbe0
  says: two signers were added; one is a verifier-plus-key of 84 bytes (keccak matches)
  for:
  - what
  - evidence-1
- id: signer-2
  logs: '0x2299fe4d393bc0fe84f61ab83c652210d059cb68'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26438784
  to: 26590000
  count: 2
  has: 38906c936ee425f43c92c7de053574569c7ec403d250fd6dad806d636e7b3d19
  says: the other signer uses the same verifier with another 64-byte key
  for:
  - what
  - evidence-1
- id: threshold
  logs: '0x2299fe4d393bc0fe84f61ab83c652210d059cb68'
  topic: '0xa1bcbad4ca88e748de7f039cec105095bae000486ab6533efb33a31d79bdae5e'
  from: 26438784
  to: 26590000
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000002'
  says: the threshold was set once, to two
  for:
  - what
- id: impl-uups
  selector: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation carries an upgrade entry point
  for:
  - notes
  - evidence-2
- id: impl-proxiable
  selector: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  fn: proxiableUUID()
  says: it is a UUPS implementation
  for:
  - notes
- id: upgrade-gate
  bytecode: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  has: 3081149081156109b557
  says: the upgrade path compares the caller with the account itself, then with a second address
  for:
  - notes
- id: policy-call
  bytecode: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  has: 604051634f6fea2960e01b8152978893928492839291306004850161133e565b03915afa
  says: validateUserOp asks the policy with selector 0x4f6fea29 and the account's own address
  for:
  - notes
- id: policy-branch
  bytecode: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  has: 6001600160a01b03848116908114611413571561140a57
  says: the address the policy returns is branched on, one branch returning true for the operation
  for:
  - notes
- id: verifier-code
  code: '0x34d5ff1497d6a0e54c7da53723592c6177a83211'
  is: contract
  says: the verifier is a deployed contract
  for:
  - what
- id: verifier-fn
  bytecode: '0x34d5ff1497d6a0e54c7da53723592c6177a83211'
  has: 63024ad318
  says: the verifier exposes verify(bytes,bytes32,bytes)
  for:
  - what
  - evidence-2
- id: p256
  bytecode: '0x34d5ff1497d6a0e54c7da53723592c6177a83211'
  has: 6101005afa
  says: the verifier calls the P-256 precompile at 0x100
  for:
  - what
  - evidence-2
  - justification
- id: policy
  logs: '0x2299fe4d393bc0fe84f61ab83c652210d059cb68'
  topic: '0x568b4c9b7f3c071a59f53a2a5cd1f35ffa1590ab05142c43dcdeaa9c519becc5'
  from: 26438784
  to: 26590000
  count: 1
  has: 2a9ef20904777f2307827f05626e444cf3843b2c
  says: a policy contract 0x2a9ef209 was set at deployment
  for:
  - notes
- id: policy-threshold
  call: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  fn: threshold()(uint64)
  is: 2
  says: the policy is itself a multisig account with a threshold of two
  for: [notes]
- id: policy-signer-1
  logs: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26438783
  to: 26438783
  count: 2
  has: f54a4777e9661044c19d80adb13f2cece9ae6317eba8b4978b322c75f3e7bbe0
  says: the policy was created with the account's first passkey signer
  for: [notes]
- id: policy-signer-2
  logs: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26438783
  to: 26438783
  count: 2
  has: 38906c936ee425f43c92c7de053574569c7ec403d250fd6dad806d636e7b3d19
  says: and with its second passkey signer
  for: [notes]
- id: policy-parent
  logs: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  topic: '0x568b4c9b7f3c071a59f53a2a5cd1f35ffa1590ab05142c43dcdeaa9c519becc5'
  from: 26438783
  to: 26438783
  count: 1
  has: ecc4bd1028c7bf2b8c5f519dfbc29157798294cb
  says: the policy itself defers to a parent policy 0xecc4bd10
  for: [notes]
- id: root-admin-signer
  logs: '0xecc4bd1028c7bf2b8c5f519dfbc29157798294cb'
  topic: '0x6f90e3333b36a43e9473b1faf6286d9e81782ed8df1110323511fbbc67a1e610'
  from: 26438781
  to: 26438781
  count: 1
  has: e61a5381543d2e7cdf3919dd22f9e26b7c7cf1aa
  says: the parent policy's creation logged 0xe61a5381 in event 0x6f90e333
  for: [notes]
- id: root-owner
  call: '0xecc4bd1028c7bf2b8c5f519dfbc29157798294cb'
  fn: owner()(address)
  is: '0xe61a5381543d2e7cdf3919dd22f9e26b7c7cf1aa'
  says: 0xe61a5381 owns the parent policy
  for: [notes]
- id: root-admin-code
  code: '0xe61a5381543d2e7cdf3919dd22f9e26b7c7cf1aa'
  is: contract
  says: 0xe61a5381 is a contract, not a single key
  for: [notes]
- id: root-admin-paths
  bytecode: '0x4d7ac4bfc3395b2c8bd08bbb2a1b00f9d717268e'
  has: '631499c592'
  says: the parent policy's code singles out setParent (0x1499c592) calls
  for: [notes]
- id: setparent-signer
  call: '0xecc4bd1028c7bf2b8c5f519dfbc29157798294cb'
  data: '0x4f6fea290000000000000000000000002a9ef20904777f2307827f05626e444cf3843b2c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000081499c59200000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000e2e95752e7a37b2f8cf0560d355d3c20512eeba'
  says: asked by the account's policy about a setParent call, the parent policy names 0x0e2e9575 as its signer
  for: [notes]
- id: admin-signers
  logs: '0x0e2e95752e7a37b2f8cf0560d355d3c20512eeba'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26438779
  to: 26438779
  count: 2
  has: d136f04a36d15ff6b9f0d6630fb371e174002939b96cdf27d0b52c0d52aaa05e
  says: 0x0e2e9575 has two signers, the passkey account 0xe61a5381 and the account 0x640b9d62 (keccak of each address)
  for: [notes]
- id: admin-threshold
  logs: '0x0e2e95752e7a37b2f8cf0560d355d3c20512eeba'
  topic: '0xa1bcbad4ca88e748de7f039cec105095bae000486ab6533efb33a31d79bdae5e'
  from: 26438779
  to: 26438779
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000002'
  says: and needs both
  for: [notes]
- id: passkey-account-signers
  logs: '0xe61a5381543d2e7cdf3919dd22f9e26b7c7cf1aa'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26438782
  to: 26590000
  count: 3
  has: 4139e489606c5ba9b00339a12a786102a72f6c6d877da33781d60071f6a8b696
  says: 0xe61a5381 holds three passkey signers on the same verifier, the account's two and a third (threshold two)
  for: [notes]
- id: ecdsa-signer
  logs: '0x640b9d62914b5d4c6cfbdf4507fb14b4670093c3'
  topic: '0x4b35ca4a0708fa3d38267e28bd9478214d7166d3483f78a0f35b00697219d2b2'
  from: 26246285
  to: 26246285
  count: 1
  has: f24b6d54f899
  says: 0x640b9d62 has one signer, verifier 0x8f442c14 with the 20-byte key 0x03713618
  for: [notes]
- id: ecdsa-verifier
  bytecode: '0x8f442c14c9d50db15c75686a5fa54b1a01ced9ba'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: that verifier checks ECDSA
  for: [notes]
- id: policy-batch-transfer
  call: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  data: '0x4f6fea290000000000000000000000002299fe4d393bc0fe84f61ab83c652210d059cb68000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a4e9ae5c53010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000002a9ef20904777f2307827f05626e444cf3843b2c'
  says: for a batch that moves a token, the policy names itself, the 2-of-2 of the same passkeys
  for: [what, notes]
- id: policy-single-refused
  call: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  data: '0x4f6fea290000000000000000000000002299fe4d393bc0fe84f61ab83c652210d059cb68000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a4e9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000034000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a single-call execute is refused (zero)
  for: [notes]
- id: policy-batch-upgrade
  call: '0x2a9ef20904777f2307827f05626e444cf3843b2c'
  data: '0x4f6fea290000000000000000000000002299fe4d393bc0fe84f61ab83c652210d059cb68000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c4e9ae5c530100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000002299fe4d393bc0fe84f61ab83c652210d059cb680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000644f1ef286000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000e2e95752e7a37b2f8cf0560d355d3c20512eeba'
  says: a batch that upgrades the account needs 0x0e2e9575, which needs more than the two passkeys
  for: [notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25f8a-6f27-738c-83f9-a5be1abcf876, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all checks ok: two 84-byte verifier+key signers, threshold 2, verifier 0x34d5ff14 calls the P-256 precompile 0x100, policy names the same 2-of-2 passkeys for fund-moving batches"
  claims: "7be5d381fc14422ff6b104409b3aae7d4df0b1a547637ad78738c16626a194cc"
- who: "skylenet:T-01a25f8a-6f27-738c-83f9-a5be1abcf876, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signer-1/signer-2, threshold and p256 checks confirm two 84-byte verifier+key passkeys, threshold 2, verifier 0x34d5ff14 calling the P-256 precompile 0x100"
  claims: "81ba8ee7aa327db4f330944518f29ce60cc768bbb74a3172128de719addd74c8"
- who: "skylenet:T-01a25f8a-6f27-738c-83f9-a5be1abcf876, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: two 84-byte P-256 verifier+key passkeys at threshold 2 settled by signer-1/signer-2/threshold/p256 checks; decompiled code shows no path around the self/EntryPoint-gated signer and upgrade functions"
  claims: "fae2d88620ef15ce55aa89abe22114d5357a587205e5823b05f4fe234b0f7973"
related: []
---

## What happens

This ERC-4337 account needs both of its two signers. Each signer is a 64-byte public key checked by a verifier contract that calls the P-256 precompile, as passkeys are. A quantum computer, or enough classical computing, that recovers those keys could sign for the account.

## Evidence

- Its [two signers](https://etherscan.io/address/0x2299fe4d393bc0fe84f61ab83c652210d059cb68#code) were added at deployment as one verifier address followed by a 64-byte public key each.
- The [verifier](https://etherscan.io/address/0x34d5ff1497d6a0e54c7da53723592c6177a83211#code) has one function, verify, and calls the P-256 precompile.

## Reviewer notes

### Mechanism

Same account code as 0x0e2e9575 (ERC-7913 multisig; ECDSA only for 20-byte signers without code). The two signers from creation tx 0xc2c0d5fe are 84 bytes each: verifier 0x34d5ff14 plus a 64-byte key, so the account calls verifier.verify; the verifier uses SHA-256 (0x02) and the P-256 precompile (0x100), as a WebAuthn check does. Threshold 2. validateUserOp STATICCALLs policy 0x2a9ef209 (0x4f6fea29, at 0x13cd) and branches on the address it returns (History, 2026-12-10). The implementation is UUPS (upgradeToAndCall and proxiableUUID), and its upgrade path admits only the account itself or the EntryPoint 0x43370900 (0x087c), so only a call the account has validated can upgrade it.

### Checks

- eth_getCode at block 26,590,000: 130 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x2299fe4d393bc0fe84f61ab83c652210d059cb68: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Signers decoded from the creation call and matched to the event topics by keccak256.
- No ecrecover runs for these signers: they are longer than 20 bytes.
- Holdings: none on Blockscout.

### History

- 2026-12-10: answered for #1122 by skylenet: at the block the policy names itself for batch executes that move value and for signer changes, 0x0e2e9575 for upgrade, setParent and setPolicy (also in a batch), and refuses single and delegate executes. No call reaches a weaker signer than the two passkeys: MEDIUM holds.
- 2026-12-10: corrected for #1040 by skylenet: 0xe61a5381 owns the parent policy, but the signer the chain returns for setParent is 0x0e2e9575, a 2-of-2 of 0xe61a5381 (two of three passkeys) and 0x640b9d62 (one ECDSA key via verifier 0x8f442c14). Nothing changed after creation but one passkey added to 0xe61a5381. Narrowed to the execute branch.
- 2026-12-10: read for #1040 by skylenet: at 0x13dd, no policy or an all-ones answer goes to the two-signer threshold, zero fails, and any other answer R is valid on R's own signature. The policy 0x2a9ef209 is a 2-of-2 of the same passkeys under parent 0xecc4bd10.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562; filed under PQ-9 (P-256 passkeys), MEDIUM as the Coinbase passkey wallets: the owners must replace their signers.
- 2026-12-09: the upgradeability question answered at block 26,590,000: the implementation is UUPS (upgradeToAndCall, proxiableUUID) and its upgrade path admits only the account itself (0x087c) or the EntryPoint, so the signers decide.
