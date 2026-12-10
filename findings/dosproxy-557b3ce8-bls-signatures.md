---
id: dosproxy-557b3ce8-bls-signatures
format: 2
title: DOS Network oracle answers on BN254 group keys classical computing recovers
status: confirmed
severity: MEDIUM
justification: "A forged group signature answers any query or random request; nothing here can change, so clients need a new oracle."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  name: "DOSProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Deploy an oracle that verifies a post-quantum group signature and move any remaining client to it."
evidence_level: source
checks:
- id: verify
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 629
  has: "bool passVerify = BN256.pairingCheck(p1, p2);"
  says: a group result counts only if its BLS signature passes a BN254 pairing against the group key
  for: [what, evidence-1]
- id: hash
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 626
  has: "p1[1] = BN256.hashToG1(message);"
  says: the message is hashed to G1 and checked against the group public key
  for: [what]
- id: callback
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 669
  has: "UserContractInterface(ucAddr).__callback__(requestId, result);"
  says: a verified query result is delivered to the requesting contract
  for: [what, evidence-1]
- id: random
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 676
  has: "requestId, uint(keccak256(abi.encodePacked(sig[0], sig[1]))));"
  says: a random number is the hash of the group signature
  for: [what, evidence-1]
- id: bridge
  call: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  fn: "addressBridge()(address)"
  is: "0x98a0e7026778840aacd28b9c03137d32e06f5ff1"
  says: the address bridge it reads
  for: [notes, evidence-2]
- id: current
  call: "0x98a0e7026778840aacd28b9c03137d32e06f5ff1"
  fn: "getProxyAddress()(address)"
  is: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  says: DOS Network's address bridge names this proxy as the current one
  for: [notes, evidence-2]
- id: staking-gate
  source: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  file: DOSProxy.sol
  line: 270
  has: "require(DOSStakingInterface(addressBridge.getStakingAddress()).isValidStakingNode(msg.sender),"
  says: only a registered staking node may submit a group signature
  for: [what, notes]
- id: no-impl-slot
  storage: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the contract cannot be upgraded
  for: [justification, action, notes]
- id: no-admin-slot
  storage: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: no-beacon
  storage: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: last-tx
  tx: "0xbfa2802b5b82776331927466a1b365a4b850176c1447702b8f055ce01600b8b4"
  to: "0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c"
  ok: true
  says: the last transaction to the proxy that succeeded was a signalGroupFormation in block 12,239,567 (2021-04-14)
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: triggerCallback delivers a result or random number only after a BN254 pairing check of the group's BLS signature, and the contract is not a proxy and has no upgrade function."
  claims: "ddb86dbcb73a19d0c63b6f94e4030e9303a3c476b5072da40425aef688a1fa8c"
related: []
---

## What happens

DOS Network's oracle delivers query results and random numbers when a node group's BLS signature over BN254 verifies.
A group's secret key follows from its public key once BN254 falls, so classical computing can sign any result. The
owner sets parameters; nothing changes the scheme.

## Evidence

- In the [verified source](https://etherscan.io/address/0x557b3ce8891d4ef5d6ad2a66445993a035fedb5c#code), triggerCallback checks the group's BLS signature with a pairing and then calls the client's `__callback__`.
- DOS's [address bridge](https://etherscan.io/address/0x98a0e7026778840aacd28b9c03137d32e06f5ff1#code) still names this proxy as the current one; its last successful transaction was in 2021.

## Reviewer notes

### Mechanism

triggerCallback (DOSProxy.sol 640-710) is open only to a registered staking node (fromValidStakingNode) and runs
validateAndVerify: it hashes (data || msg.sender) to G1, builds the two-pair check with the handling group's public key
and runs BN256.pairingCheck (line 629, the BN254 precompiles), then calls the client's __callback__ with the result, or
with keccak(signature) for a random request (669, 676). Group public keys come from the nodes' group formation and
DKG; the owner can set the group size, thresholds, durations and limits but no function changes the signature scheme,
and the contract is not a proxy and has no upgrade function. A CRQC breaks the group key from the public key, and the
staking-node identity with it. No call in the 90 days to the block; the last successful transaction is a
signalGroupFormation in 2021-04-14, and no query or random request is in the recent history, so no client contract is
identified. Rated MEDIUM: the fix is a new oracle deployment that any remaining client moves to, not a protocol change.

### Checks

- eth_getCode at block 26,588,000: 23,880 bytes
- EIP-1967 implementation and admin, beacon, EIP-1822 and both ZeppelinOS slots empty at block 26,588,000: the contract
  cannot be upgraded
- Sourcify/Blockscout for 0x557b3ce8: verified, name DOSProxy (one flat source file)
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source; addressBridge() here and getProxyAddress() on the bridge at block
  26,588,000
- 50 transactions on the latest page, all staking signals; the last successful one is a signalGroupFormation in block
  12,239,567 (2021-04-14), and a later unregisterNode in block 12,912,913 (2021-07-28) failed, per Blockscout
- Clients: none identified. A client is any contract that calls query or random and implements __callback__; nothing
  on chain names one, and the bridge still points at this proxy, so a new client would get forged results.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: answered the open question for #918: no client contract is identified and the proxy has been dormant
  since 2021-04-14 while the bridge still names it current; rated MEDIUM (a new oracle deployment clients move to), the
  #666 ruling that absent readers do not lower the rating.
