---
id: sp1ics07tendermint-4bb8a05d-sp1-proof
format: 2
title: 'This IBC client trusts SP1 proofs of the Cosmos Hub a BN254 attacker can forge'
status: confirmed
severity: LOW
justification: 'A forged proof lets the IBC router release bridged escrow; the router''s authority can migrate the client.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  name: "SP1ICS07Tendermint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 431680
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Migrate the cosmoshub-0 client to one whose proofs a post-quantum verifier checks, once one exists.'
evidence_level: source
checks:
- id: gateway-routing-source
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: src/SP1VerifierGateway.sol
  lines: [25, 33]
  has: 'ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);'
  says: the gateway calls the configured verifier for an unfrozen route
  for: [what, evidence-1, notes]
- id: groth16-source
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: src/v6.1.0/SP1VerifierGroth16.sol
  lines: [61, 80]
  has: 'this.verifyProof(proof, inputs);'
  says: the verifier checks a Groth16 proof over program key and public-values digest
  for: [what, evidence-1, notes]
- id: pairing-source
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: src/v6.1.0/Groth16Verifier.sol
  lines: [556, 559]
  has: 'success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)'
  says: the Groth16 verifier checks the BN254 pairing equation
  for: [what, evidence-1, notes]
- id: router-submitter
  call: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xbd893629a699470e4ec82a5715bb4981fdaacc5d0a728bf5f55b801d8f4ef10b', '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7']
  is: true
  says: the router can submit client proofs
  for: [what, notes]
- id: receive-role
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ['0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7', '0x5ebd10ca']
  is: 1
  says: recvPacket requires role 1
  for: [what, notes]
- id: exposed-relayer-role
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  fn: hasRole(uint64,address)(bool,uint32)
  args: [1, '0xc4c09a23ddbd1ff0f313885265113f83622284c2']
  is: [true, 0]
  says: this relayer holds role 1 with no execution delay
  for: [what, notes]
- id: relayer-nonce
  nonce: '0xc4c09a23ddbd1ff0f313885265113f83622284c2'
  is: 11974
  says: the relayer has exposed its public key by signing transactions
  for: [what, notes]
- id: relayer-code
  code: '0xc4c09a23ddbd1ff0f313885265113f83622284c2'
  is: empty
  says: the relayer is an account without code
  for: [what, notes]
- id: verifier
  call: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: VERIFIER()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the client's verifier is Succinct's SP1 verifier gateway
  for:
  - what
  - evidence-1
- id: verify
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: node_modules/@cosmos/solidity-ibc-eureka/contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 524
  has: 'VERIFIER.verifyProof(proof.vKey, proof.publicValues, proof.proof);'
  says: every update and membership proof goes to that verifier
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: node_modules/@cosmos/solidity-ibc-eureka/contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 40
  has: 'ISP1Verifier public immutable VERIFIER;'
  says: the client's verifier is fixed at deployment
  for:
  - justification
  - notes
- id: update
  source: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  file: node_modules/@cosmos/solidity-ibc-eureka/contracts/light-clients/sp1-ics07/SP1ICS07Tendermint.sol
  line: 135
  has: '_consensusStateHashes[output.newHeight.revisionHeight] = keccak256(abi.encode(output.newConsensusState));'
  says: a proven update stores the counterparty's consensus state
  for:
  - what
  - notes
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 verifier, unfrozen
  for:
  - what
  - notes
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for:
  - what
- id: router-client
  call: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  fn: getClient(string)(address)
  args: ['cosmoshub-0']
  is: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  says: the IBC router uses this client for cosmoshub-0
  for:
  - what
  - evidence-2
- id: router-recv
  source: '0x17fa3a98d0239a399927c7c3ccde142e08deb7b5'
  file: ICS26Router.sol
  line: 172
  has: 'getClient(msg_.packet.destClient).verifyMembership(membershipMsg);'
  says: the router accepts an incoming packet once the client verifies it
  for:
  - what
  - evidence-2
- id: migrate
  source: '0x17fa3a98d0239a399927c7c3ccde142e08deb7b5'
  file: utils/ICS02ClientUpgradeable.sol
  lines: [142, 148]
  has: 'restricted'
  says: the router's authority can migrate a client to another address
  for:
  - justification
  - action
- id: transfer-app
  call: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  fn: getIBCApp(string)(address)
  args: ['transfer']
  is: '0xa348cfe719b63151f228e3c30eb424ba5a983012'
  says: the router's transfer app
  for:
  - evidence-3
  - notes
- id: escrow
  call: '0xa348cfe719b63151f228e3c30eb424ba5a983012'
  fn: getEscrow(string)(address)
  args: ['cosmoshub-0']
  is: '0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89'
  says: the transfer app's escrow for cosmoshub-0
  for:
  - evidence-3
  - notes
- id: escrow-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args: ['0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89']
  is: 25984590635668152079
  says: the escrow holds 25.98 WETH
  for:
  - evidence-3
  - whose
- id: escrow-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args: ['0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89']
  is: 712521938
  says: the escrow holds 7.13 WBTC
  for:
  - evidence-3
  - whose
- id: escrow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89']
  is: 4379093138
  says: the escrow holds 4,379 USDT
  for:
  - evidence-3
  - whose
- id: router-authority
  call: '0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7'
  fn: authority()(address)
  is: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  says: the router's restricted functions are governed by this AccessManager
  for:
  - justification
  - notes
- id: migrate-role
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ['0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7', '0xcce0b265']
  is: 0
  says: migrateClient needs the AccessManager's admin role
  for:
  - justification
  - notes
- id: admin-holder
  call: '0x3fa3f45ace1645614c80679aeece0a82a93c77ec'
  data: '0xd1f856ee0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the timelock holds the admin role, with no execution delay of its own
  for:
  - justification
  - notes
- id: timelock-delay
  call: '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock waits three days before it executes
  for:
  - notes
- id: proposer-role
  call: '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0x7b96cd54aa750ef83ca90ea487e0ba321707559a']
  is: true
  says: the timelock's proposer role is held by that Safe at the block
  for:
  - notes
- id: proposer-grant
  logs: '0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0x0000000000000000000000007b96cd54aa750ef83ca90ea487e0ba321707559a']
  from: 22188631
  to: 22188631
  count: 1
  says: the proposer role was granted once, to that Safe, in the timelock's creation block
  for:
  - notes
- id: proposer-safe
  call: '0x7b96cd54aa750ef83ca90ea487e0ba321707559a'
  fn: getThreshold()(uint256)
  is: 4
  says: the proposer is a Safe that needs 4 of its owners
  for:
  - notes
- id: freeze-route
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: src/SP1VerifierGateway.sol
  line: 54
  has: 'function freezeRoute(bytes4 selector) external onlyOwner {'
  says: the gateway's owner can freeze the route a forged proof would use
  for:
  - justification
  - notes
- id: no-proxy-admin
  storage: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty, so no beacon upgrade reaches the client
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #364 second-reading follow-ups: every check re-read passes; the exit claim is now a question, and the added authority facts are each backed by a call or source check."
  claims: "ee3b88118e58ac15fe5c61bca24fcdce87cf6e48767a3a40b9b8f1c53ceca43c"
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim's check passed: VERIFIER is the immutable gateway (0x397a5f7f) routing to the unfrozen v6.1.0 Groth16/BN254 verifier, and the router releases the checked escrow on verified membership"
  claims: "0d55f820f85af4526f6bf575d6d1367082641fbd4c882f791b4c4875aab424c3"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the immutable gateway routes to the BN254 verifier, a verified packet releases the escrow, and one Safe (4 of 7) behind a 3-day timelock, or the gateway's owner, can close the path."
  claims: "63a5590e4067ba9429dc019ea9858a47b36fa831897e93ce790d9844340b6a0e"
related: []
---

## What happens

This light client lets Ethereum's IBC router trust the Cosmos Hub: it verifies packets with SP1 proofs, through
Succinct's gateway to a Groth16 verifier on BN254, whose pairing is weaker than Ethereum's own keys. A forged proof
releases the router's escrowed tokens.

## Evidence

- The [client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) sends every update and membership proof to its immutable verifier, the SP1 gateway, which routes it to the v6.1.0 Groth16 verifier.
- The [IBC router](https://etherscan.io/address/0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7#code) uses it as client cosmoshub-0 and accepts an incoming packet once it verifies.
- The transfer app's [cosmoshub-0 escrow](https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89) holds 25.98 WETH, 7.13 WBTC and 4,379 USDT.

## Reviewer notes

### Mechanism

updateClient (111-145) checks the update program key, stores the new consensus state hash (135) and verifies the proof
(142); verifyMembership and verifyNonMembership go through _membership (274, 329) to _verifySP1Proof, which calls
VERIFIER.verifyProof (524). VERIFIER (40) is immutable: the gateway 0x397a5f7f, whose route 0x4388a21c goes to v6.1.0.
The ICS26 router (proxy 0x3af13430, implementation 0x17fa3a98) calls getClient(destClient).verifyMembership on
recvPacket (172), and the transfer app releases escrowed tokens for a returning denomination, so a forged update and
membership proof releases the cosmoshub-0 escrow. Submission is gated by AccessManager roles held by ECDSA keys a
quantum computer also recovers. The router's authority can repoint the client: migrateClient (0xcce0b265) needs the
AccessManager 0x3fa3f45a admin role, held by TimelockController 0xb3999b2d with a three-day delay, whose proposer is
one Safe (0x7b96cd54…559a, 4 of 7). The gateway's owner can also freeze the route. One known operator at each step.

### Checks

- eth_getCode at block 26,588,000: 12,029 bytes
- not a proxy: the EIP-1967 implementation, admin and beacon slots are zero at the block, and the code has no
  upgradeTo or upgradeToAndCall selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout: verified, name SP1ICS07Tendermint
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- VERIFIER() is the gateway; routes(0x4388a21c) is v6.1.0, unfrozen
- Router getClient(cosmoshub-0) is this client; getIBCApp(transfer) is 0xa348cfe7, whose cosmoshub-0 escrow is
  0x0fa75c2c, holding 25.98 WETH, 7.13 WBTC, 4,379 USDT and 138 USDC; value.usd ($431,680, basis escrow) is that
  escrow's ETH and priced holdings, users' tokens sent to the Hub over IBC
- the timelock's proposer is the Safe 0x7b96cd54…559a (4 of 7): PROPOSER_ROLE was granted once, in block 22,188,631,
  and no later RoleGranted or RoleRevoked touches it
- the gateway's owner can freeze the v6.1.0 route (SP1VerifierGateway.sol:54)
- migration: the AccessManager admin role went to the timelock; an earlier holder 0x28c252bd has since been revoked

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed LOW.
- 2026-12-09: value.basis set to escrow, value.usd to the cosmoshub-0 escrow's priced holdings (lead on #364).
- 2026-12-09: second reading on #364: the migration authority recorded; LOW kept provisionally.
- 2026-12-09: confirmed for #850. The proposer question is answered at the block: one Safe with 4 of 7 owners,
  granted once in its creation block. The team is not named (`project` empty; the source is the
  @cosmos/solidity-ibc-eureka package). Title and What happens now say what a BN254 attacker can do, not what a
  quantum computer could. LOW kept: users' $431,680 escrow is released by a forged proof, and the 3-day timelock or
  the gateway's owner can close the path.
