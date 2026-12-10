---
id: contract-2299fe4d-wallet-owner-keys
format: 2
title: Smart account is controlled by two passkeys, checked on the P-256 curve
status: candidate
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
- id: remove-signers
  selector: '0xb0cb6e71dce856b0f5eb6e9cabfb1ede8d2049df'
  fn: removeSigners(bytes[])
  says: signers can be removed
  for:
  - what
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
  says: the parent policy named 0xe61a5381 its admin signer (AdminSignerUpdated) at creation
  for: [notes]
- id: root-owner
  call: '0xecc4bd1028c7bf2b8c5f519dfbc29157798294cb'
  fn: owner()(address)
  is: '0xe61a5381543d2e7cdf3919dd22f9e26b7c7cf1aa'
  says: the same 0xe61a5381 owns the parent policy
  for: [notes]
- id: root-admin-code
  code: '0xe61a5381543d2e7cdf3919dd22f9e26b7c7cf1aa'
  is: contract
  says: the admin signer is a contract, not a single key
  for: [notes]
- id: root-admin-paths
  bytecode: '0x4d7ac4bfc3395b2c8bd08bbb2a1b00f9d717268e'
  has: '631499c592'
  says: the parent policy's code singles out setParent (0x1499c592) calls
  for: [notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This ERC-4337 account needs both of its two signers. Each signer is a 64-byte public key checked by a verifier contract that calls the P-256 precompile, as passkeys are. A quantum computer, or enough classical computing, that recovers those keys could sign for the account.

## Evidence

- Its [two signers](https://etherscan.io/address/0x2299fe4d393bc0fe84f61ab83c652210d059cb68#code) were added at deployment as one verifier address followed by a 64-byte public key each.
- The [verifier](https://etherscan.io/address/0x34d5ff1497d6a0e54c7da53723592c6177a83211#code) has one function, verify, and calls the P-256 precompile.

## Reviewer notes

### Mechanism

Same account code as 0x0e2e9575 (ERC-7913 multisig; ECDSA only for 20-byte signers without code). The two signers from creation tx 0xc2c0d5fe are 84 bytes each: verifier 0x34d5ff14 plus a 64-byte key, so the account calls verifier.verify; the verifier uses SHA-256 (0x02) and the P-256 precompile (0x100), as a WebAuthn check does. Threshold 2. validateUserOp STATICCALLs policy 0x2a9ef209 (0x4f6fea29, at 0x13cd) and branches on the address it returns (History, 2026-12-10). The implementation is UUPS (upgradeToAndCall and proxiableUUID), and its upgrade path compares the caller with the account's own address and implementation (0x087c), so only the account itself, through its own validated call, can upgrade it.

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

- 2026-12-10: read for #1040 by skylenet: the branch at 0x13dd is read. No policy, or a policy answer of the all-ones address, sends validation to the two-signer threshold at 0x1215; an answer of zero fails it; any other answer R is valid when helper 0x1a89 accepts R's own signature (0x13f8 to 0x1409), with no other signer. The policy 0x2a9ef209 is a 2-of-2 account with the same two passkeys and defers to 0xecc4bd10, whose admin signer and owner is the contract 0xe61a5381. Narrowed to who controls 0xe61a5381.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562; filed under PQ-9 (P-256 passkeys), MEDIUM as the Coinbase passkey wallets: the owners must replace their signers.
- 2026-12-09: the upgradeability question answered at block 26,590,000: the implementation is UUPS (upgradeToAndCall, proxiableUUID) and its upgrade path admits only the account itself (0x087c) or the EntryPoint, so the signers decide.

### Questions

- Which keys control 0xe61a5381? The account's policy 0x2a9ef209 is a 2-of-2 account with the same two passkeys, and defers to its parent 0xecc4bd10, whose admin signer and owner is 0xe61a5381, a contract. The parent returns that admin signer for some calls (setParent and transferOwnership in its code); validateUserOp then accepts the operation on that one signer's signature, without the two passkeys. If 0xe61a5381 answers to other keys, they control those calls and the card must name them.
