---
id: w3ak5auc3-f30925b5-bls-bounty
format: 2
title: "NFT puzzle pays its prize to a BN254 BLS signature a classical attacker forges"
status: confirmed
severity: LOW
justification: "A forged signature from a listed key takes the prize; it is only the operator's own money, which it can stop putting up."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  name: "W3ak5auc3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf30925b5a884db6cc4124a264aaceba7d697035e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop funding this puzzle: a forged signature from a listed key takes any future prize, and its code cannot change."
evidence_level: source
primitive: bn254
checks:
- id: code
  code: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  is: contract
  bytes: 22989
  says: "the address runs a 22,989-byte contract, not a 23-byte minimal proxy"
  for: [notes]
- id: listed
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 40
  has: "require(isValidPubK(_proof, _pubK), \"Not a valid public key\");"
  says: "the key must be in the puzzle's Merkle list"
  for: [what, evidence-1]
- id: verify
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 41
  has: "require(verify(_sig, _pubK), \"Invalid signature\");"
  says: "and its signature must verify"
  for: [what, evidence-1]
- id: pay
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 42
  has: "(bool sent, ) = payable(msg.sender).call{value: address(this).balance}(\"\");"
  says: "then the caller gets the whole balance"
  for: [what, evidence-1, justification]
- id: bls
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 62
  has: "return CryptoLibrary.Verify(_nMsg, _sig, _pubK);"
  says: "the signature is checked with CryptoLibrary's BLS verify"
  for: [what, evidence-1]
- id: pairing
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "CryptoLibrary.sol"
  line: 208
  has: "success := staticcall(not(0), 0x08, input, 384, result, 32)"
  says: "which ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: solve
  tx: "0x86c74d0a0a155d284e10a1eb51fb004ec44c45f76f5930082f53f8bfadb170f2"
  to: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  ok: true
  says: "a soulve transaction succeeded against this contract at block 14,270,533"
  for: [what, evidence-2]
- id: key-listed
  call: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: "isValidPubK(bytes32[],uint256[4])(bool)"
  args: [[
    "0x2e6ea193ae520b197f87fddd70e504f2017a4c2a19476ad4d936ee3cb21a5923",
    "0xcae77315b198bf737da755f431999faac788a7e2507560d93de071fc64d7e108",
    "0xeff30b144a5a88b3169cac13ade5fb45e122f5174dc25dc26f2431d5cbd471e6",
    "0xd32e15d5ae87a6660d8379bf428f244bc916c28edc12dfdd0260d23b600e3c38",
    "0x4e89a1e4d99f9123f2eb4d758f38590ca26635266d612eab0a9287ffc08a9a3d",
    "0x036136a121a835ba3d5d18c7fc686557267ed95dc3511151789319c0d9cece1c",
    "0xce65d3d8a4d9c7272ef8a578ed2478a76a54576249f83ce43aaf1002cfb2b711",
    "0xda75acc8dd6dcbb0e475ce48471df9e56c5c0f722ece9606a3a53fc48e02c9fc",
    "0x5a60c42b4cbb827de4b232296c1192e5b43eb2423ce8d552dbaf9d558e94b70b",
    "0xe89fffedaeb7b575c62043e2f081cdde0b10381fd61aa09b1d094aed1e64bd62",
    "0xf62ec170b8c6e9bd312a254cee2e07a521965622191d5165dc19e6de0f182550",
    "0x84452214a266f8da2562dd39ccb38373de13b4369301f40d38c8ae8cee7955bb"
  ], [
    "0x02f656e8928c6338a198f0ebd8a0d09b026ba765d9ddf572cd0d4aa0abcd410c",
    "0x1381e6c2fe160c330d8f826239cfe1887a1cc707f9bff0a019348d2f6de8679d",
    "0x082e40db56ef545bc16b76ba4397e924f07198cca4d85d2788b38fc8b266424d",
    "0x2023a36e26cbd1c018d32c7c6a449e98fc676f8cd04fe4f371a6fec9c89047f6"
  ]]
  is: true
  says: "the proof and public key in that solve's calldata are in the puzzle's list"
  for: [what, evidence-2]
- id: still-open
  call: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: "soulved()(bool)"
  is: false
  says: "the solved flag was never set, so minting stays open"
  for: [evidence-2, justification, action]
- id: prize-only
  source: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  file: "WeakSauce.sol"
  line: 76
  has: "function fundPuzzle() public payable returns (string memory) {"
  says: "ETH enters only through this public prize funder and 1-wei mints: no user deposit is pooled"
  for: [whose, notes]
- id: no-proxy
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [justification, notes]
- id: no-proxy-admin
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty"
  for: [notes]
- id: no-proxy-beacon
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: "the EIP-1967 beacon slot is empty"
  for: [notes]
- id: no-proxy-1822
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: "the EIP-1822 implementation slot is empty"
  for: [notes]
- id: no-proxy-zos
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: "the ZeppelinOS implementation slot is empty"
  for: [notes]
- id: no-proxy-zos-admin
  storage: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: "the ZeppelinOS admin slot is empty"
  for: [notes]
- id: no-owner
  selector: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: owner()
  absent: true
  says: "no owner() selector in the runtime code"
  for: [justification, action]
- id: no-admin
  selector: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: admin()
  absent: true
  says: "no admin() selector in the runtime code"
  for: [notes]
- id: no-upgrade
  selector: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: upgradeTo(address)
  absent: true
  says: "no upgradeTo(address) selector in the runtime code"
  for: [justification, action]
- id: no-upgrade-and-call
  selector: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: "no upgradeToAndCall(address,bytes) selector in the runtime code"
  for: [notes]
- id: no-transfer-owner
  selector: "0xf30925b5a884db6cc4124a264aaceba7d697035e"
  fn: transferOwnership(address)
  absent: true
  says: "no transferOwnership(address) selector in the runtime code"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled at block 26,588,000: soulve requires a listed key and its BN254 BLS signature then pays the balance (40-42, 62), the solve's own proof and key verify, soulved stays false, and no owner or upgrade selector exists."
  claims: "4d86ef5918115176acb492c3ab228068e9d2ad7c2f0734edc1245608732a50b5"
related: []
---

## What happens

This NFT puzzle pays its whole balance to whoever signs a message with a BLS key from a hidden list, checked by a
BN254 pairing. A solver put a listed key in public calldata, so an attacker who breaks BN254 recovers its secret,
mints two tokens and takes any later prize.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf30925b5a884db6cc4124a264aaceba7d697035e#code), soulve
  checks a listed key and its BLS signature (pairing precompile 0x08), then sends the caller the contract's whole
  balance.
- A [solve](https://etherscan.io/tx/0x86c74d0a0a155d284e10a1eb51fb004ec44c45f76f5930082f53f8bfadb170f2)
  published a listed public key in its calldata; the solved flag stays false, so minting stays open.

## Reviewer notes

### Mechanism

soulve (39-44) requires a Merkle proof that the hashed public key is under groupsRoot (45-49) and a BLS signature over
a message built from the caller's two puzzle NFTs (50-72), checked by CryptoLibrary.Verify (MadBase's library, pairing
precompile 0x08 at line 208); it then sends the caller the whole balance (42). soulve never writes soulved (declared at line 21), so mint (24-37: 1 wei each, two per address) and fundPuzzle (76) stay open. The ETH this can
reach is a prize, not a deposit: fundPuzzle is public and payable with no accounting, and mints cost 1 wei each, so
nothing of users' is pooled. The prize was put up in one fundPuzzle call of 0.5 ETH at block 14,250,318
(0xb8ece112b5) and solved at block 14,270,533; the solve's calldata carries a public key that isValidPubK accepts
(check below), so that key and its signature are public. An attacker who breaks BN254's discrete log recovers the
key's secret, mints two tokens and calls soulve for whatever the contract holds. No owner, admin, proxy or upgrade
function exists and every proxy slot is empty: the contract cannot change. Rated LOW at step 3 of the
classical-exposure table: the money at risk is the operator's own prize, put up voluntarily, the contract holds none
at the block, and one known party decides whether to fund it again. CRITICAL and HIGH need pooled or users' funds;
MEDIUM needs a redeployment users move to, and nobody has to move here.

### Checks

- eth_getCode at block 26,588,000: 22,989 bytes, not an EIP-1167 clone
- EIP-1967 implementation, admin and beacon slots, EIP-1822 and the two ZeppelinOS ones: empty at the block
- no owner, admin, upgradeTo, upgradeToAndCall or transferOwnership selector in the code; no DELEGATECALL
- soulved() at block 26,588,000: false, long after the solve
- the explorer's transactions into it: one fundPuzzle call of 0.5 ETH at block 14,250,318, six 2-wei mints, then a
  soulve at block 14,270,533
- the solve's proof and public key, replayed against isValidPubK at block 26,588,000: true
- the pairing line is in CryptoLibrary.sol, MadBase's library verified with this address, not a file of its own
- Sourcify for 0xf30925b5a884db6cc4124a264aaceba7d697035e: verified, name W3ak5auc3; the source names no team
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines from the verified source; the transaction, soulved, isValidPubK, slot and code reads at block 26,588,000

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: re-rated CRITICAL to LOW at step 3 of the classical-exposure table, and confirmed for #798 by a
  participant other than the finder (qu0b:coord-20261209): the prize is the operator's own money, funded voluntarily
  into an immutable puzzle that holds nothing at the block; the word "quantum computer" was replaced by the classical
  BN254 attack.
