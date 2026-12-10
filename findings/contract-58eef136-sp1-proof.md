---
id: contract-58eef136-sp1-proof
format: 2
title: "An unverified contract trusts SP1 proofs classical computing can forge"
status: confirmed
severity: LOW
justification: "A forged proof gets a false gas quote attested; the gateway's owner can freeze the route, and nothing is held."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the quote to a proof system a classical attacker cannot forge; until then the gateway owner can freeze route 0x4388a21c.'
evidence_level: onchain
checks:
- id: consumed-hash
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "consumed(bytes32)(bool)"
  args: ['0x04d637e365073325e46b59e0e335d7269636150f0164d1e0de8eca0fd99cd7b4']
  is: true
  says: a proof that passed marked that request consumed
  for: [what, evidence-1]
- id: quote
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "quoteWei(uint256)(uint256)"
  args: [4000000]
  is: 168487459570112
  says: a gas figure is priced in wei from the two feeds at the block
  for: [what, evidence-2]
- id: eth-feed
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "ethUsdFeed()(address)"
  is: '0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419'
  says: the ETH/USD feed is Chainlink's aggregator
  for: [what, evidence-2]
- id: sol-feed
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "solUsdFeed()(address)"
  is: '0x4ffC43A60e009B551865A93d232E33Fce9f01507'
  says: the SOL/USD feed is Chainlink's aggregator
  for: [what, evidence-2]
- id: quote-event
  logs: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  topic: '0x7572155fce5fabb2cb0031e021fe41611983bf070c3fd6b522e7701d08357070'
  from: 26091435
  to: 26091435
  count: 1
  says: a passing proof emitted the quote event
  for: [what, evidence-2]
- id: replay-consumed
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  data: '0xdd560af1000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000001644388a21c0000000000000000000000000000000000000000000000000000000000000000002f850ee998974d6cc00e50cd0814b098c05bfade466d28573240d057f253520000000000000000000000000000000000000000000000000000000000000000297d57931d5dc598755b1b81ea5a829ac3054f61c7ea7ede9a2c9a4555ee851705a68bc0d4a404cd5d62eb5d32698b35968f934fc54e05877a3da1ad381dcf8206f59d8211a6c417ae52436c366291c50666ab6a30add2a981ca7b7820be61071de86057e2ae6090c868516604ca9cb40e5977cc1ac68654bebbbde972d7e3900e1ae1e52733a44717aacd568a6e20ec4a5601ee6cb5eb0f675898e05307dfae14ff241a024daf99923843a3ec8fd4008ca4796accf0b6a3f15fa74fe26b3ff10dd18912ad4e223688ea991815df6c729b231cf05754340d45fe1644ce5d78e724defa1c8b9e2b3ab49615928cc235def81ecb3be6ba89a714eb4b58b31a956b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120cdc01c87a0e3e388a84c50cd77a7376529211bc904d4b4c843b6e55531d09fd18de45dcf4a8b8c824b07b06662a368b8d9ab387914b3077a2dca24982fe1031a698bbe4d20f654d9d73b27dc073e453a819909753ea2f842fc034c82beed0f0bcdc01c87a0e3e388a84c50cd77a7376529211bc904d4b4c843b6e55531d09fd116c0e2024e268f8468ce6c077c206761f52f98eb09b5cf2daf609c35170760e6000000000000000000000000000000000000000000000000000000000000040500000000000000000000000000000000000000000000000000000000000000015dd53564909c8561e760dd83fad0bcb1874c615f478fb5490a1a764ffff7434d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1234567890123456789012345678901234567890'
  reverts_with: 'Deposit already settled'
  says: the same proof replayed by an unrelated sender is refused because its request is consumed, not by an owner check
  for: [what, notes]
- id: owner-empty
  code: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  is: empty
  says: the owner is an account without code
  for: [notes]
- id: owner-call
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "owner()(address)"
  is: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  says: that account is the owner at the block
  for: [notes]
- id: gateway-freeze
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: src/SP1VerifierGateway.sol
  line: 54
  has: 'function freezeRoute(bytes4 selector) external onlyOwner {'
  says: the gateway's owner can freeze the route this contract's proofs use, one known operator changing a setting
  for: [justification, action]
- id: gateway-in-code
  bytecode: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway as a constant
  for: [what, evidence-1]
- id: sp1-verifier
  call: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  fn: "sp1Verifier()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: its getter names the gateway, so the verifier the contract uses is that constant
  for: [what, evidence-1]
- id: verify-selector
  bytecode: '0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc'
  has: 020a49e360e51b
  says: the code builds SP1's verifyProof selector 0x41493c60 (0x020a49e3 shifted into the top word)
  for: [what, evidence-1]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what, evidence-2]
- id: no-proxy
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [evidence-2, notes]
- id: no-proxy-admin
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [evidence-2, notes]
- id: no-beacon
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [evidence-2, notes]
- id: no-eip1822
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [evidence-2, notes]
- id: no-zos
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [evidence-2, notes]
- id: no-zos-admin
  storage: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [evidence-2, notes]
- id: no-upgrade
  selector: "0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function of its own
  for: [evidence-2, notes, justification]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-read at block 26,588,000: consumed(0x04d637e3\u2026) is true and the deployer's own calldata replayed from another sender reverts 'Deposit already settled', so the proof path is public and the request is consumed; a passing proof prices the figure from Chainlink's ETH/USD and SOL/USD feeds and emits the quote event; the verifier is a constant with no proxy slot and no upgrade function; the gateway's owner can freeze the route. LOW is the row for a setting one known operator can change, and the contract holds and releases nothing."
  claims: "97fb8a054ff6435750ee419e4f62bacf4c64bad6938ba5c38e5de459a2d8fa4a"
related: []
---

## What happens

An unverified quote oracle verifies an SP1 proof of a gas figure with Succinct's gateway, marks the request consumed, prices it with Chainlink's ETH/USD and SOL/USD feeds, and returns the quote to the caller and as an event. It holds and moves nothing.

## Evidence

- Its [code](https://etherscan.io/address/0x58eef136f00c12aa2dbb80ba2673bd754b09b3cc#code) holds the SP1 gateway as a constant, builds its verifyProof call, and marks request 0x04d637e3… consumed when a proof passes; a replay from any sender is refused.
- A passing proof prices the figure from Chainlink's [ETH/USD](https://etherscan.io/address/0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419#code) and SOL/USD feeds: quoteWei(4,000,000) answers 168,487,459,570,112 wei.

## Reviewer notes

### Mechanism

The runtime code carries Succinct's SP1 gateway 0x397a5f7f as a constant and SP1's verifyProof selector (0x41493c60); the function at 0xdd560af1 takes two byte strings, the proof and its public values, staticcalls the gateway, and reverts where the gateway reverts, so the only proofs that pass are ones the gateway's route accepted. It then marks consumed[request] for the event's first indexed topic (the same calldata replayed from another sender at the block reverts "Deposit already settled"), reads ethUsdFeed and solUsdFeed with their max ages, emits the quote event, and returns the same figure to the caller. It holds no ETH and no token, and nothing on chain consumes the returned quote: the deployer's three tests at block 26,091,435 are the only successful proof calls it ever received, and it has emitted no event in any 30,000-block window after 26,121,136 (17 windows to the block). The verifier is a constant with no proxy and no upgrade function; the owner can repoint the two feeds but not it; the gateway's owner can freeze route 0x4388a21c. One known operator: LOW. A forged proof attests a false gas quote, and the only money it can cost is a payment someone makes on that quote; no such payer is on chain.

### Checks

- code at block 26,588,000: 3,299 bytes, not verified on Sourcify or Blockscout; the reads are bytecode and calls
- sp1Verifier() = 0x397a5f7f; routes(0x4388a21c) = (0xb69f2584, false); the v6.1.0 verifier embeds BN254's modulus
- the function at 0xdd560af1 has no access control: the deployer's exact calldata replayed from 0x1234…7890 reverts "Deposit already settled"
- consumed(0x04d637e3…) = true; quoteWei(4,000,000) = 168,487,459,570,112 wei; ethUsdFeed and solUsdFeed are Chainlink's ETH/USD and SOL/USD aggregators, max ages 5,400 s and 93,600 s
- one quote event in block 26,091,435 (the three tests), and no event of this contract in 17 later 30,000-block windows
- value at the block: 0 wei and 0 priced tokens, $0; owner() = 0x4b7ccecc, an account without code
- the six proxy slots (EIP-1967 implementation and admin, beacon, EIP-1822, two ZeppelinOS) are empty and there is no upgradeTo selector

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: verifier link checked at block 26,588,000 (sp1Verifier, gateway route, BN254, verifyProof selector in code); wording moved to classical computing; the impact question remained open.
- 2026-12-09: answered on #899: a passing proof consumes the request, prices it from the two feeds, emits the quote and returns it, and moves nothing; the deployer's three test calls at block 26,091,435 are the only ones ever made. Rated LOW: nothing is held or released, and the gateway's owner can freeze the route.
