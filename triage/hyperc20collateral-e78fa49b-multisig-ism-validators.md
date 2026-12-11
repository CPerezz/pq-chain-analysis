---
id: hyperc20collateral-e78fa49b-multisig-ism-validators
format: 2
title: Hyperlane USDT warp route pays out on forgeable Krown validator keys
status: candidate
severity: MEDIUM
justification: Forging both Krown validator keys releases the collateral; the owner can switch modules once a post-quantum one exists.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe78fa49be021e533cd8f6e10931b796d89cd80dd#code
  proxy_of: "0x821d321297972bb51386fbd9c16ce45fdde88b8b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xad253da53009a4f52c79d752e87b8347627d85be"
value:
  usd: 306845
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the route's Krown module at a post-quantum verifier once one exists, or stop accepting Krown transfers.
evidence_level: source
checks:
- id: token
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: wrappedToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the route's collateral token is USDT
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the token is USDT
  for:
  - evidence-3
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  is: 307031230509
  says: the route holds about 307,031 USDT
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the route takes messages from Hyperlane's Mailbox
  for:
  - what
  - evidence-1
- id: krown-router
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: routers(uint32)(bytes32)
  args:
  - '1983'
  is: '0x00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e'
  says: the route has a router enrolled on Krown, so it accepts transfers from Krown
  for:
  - what
  - evidence-1
- id: handle
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: HypERC20Collateral.sol
  line: 112
  has: wrappedToken._transferTo(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: release-lib
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: TokenCollateral.sol
  lines:
  - 55
  - 60
  has: IERC20 token, address _recipient, uint256 _amount ) internal { token.safeTransfer(_recipient, _amount);
  says: the library sends the token to the recipient
  for:
  - what
  - evidence-1
- id: process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13150
  - 13152
  has: ism.verify(_metadata, _message)
  says: the Mailbox delivers a message only after the recipient's security module verifies it
  for:
  - what
  - evidence-2
- id: ism
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: interchainSecurityModule()(address)
  is: '0x103f0364b4b397808003eff122e1003eb850a357'
  says: the route's own security module is 0x103f0364
  for:
  - what
  - evidence-2
- id: route-1983
  call: '0x103f0364b4b397808003eff122e1003eb850a357'
  fn: module(uint32)(address)
  args:
  - '1983'
  is: '0xbf91d262fdf612ccdc62f7d557b582ccf0c2c5cf'
  says: routing module 0x103f0364 sends a Krown message to 0xbf91d262fd
  for:
  - what
  - evidence-2
- id: agg1
  call: '0xbf91d262fdf612ccdc62f7d557b582ccf0c2c5cf'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x0f4457519098a3f16b0b18493c919ae69eb13f78'
    - '0x8889ca7da10f30c548ab4bdaa6df610781bd2bbf'
    - '0xd886e5dea5591791f1bb656058a0378514689c8a'
  - 3
  says: 'module 0xbf91d262fd needs all 3 of: 0x0f4457, 0x8889ca7d, 0xd886e5de'
  for:
  - what
  - evidence-2
- id: route2
  call: '0x0f4457519098a3f16b0b18493c919ae69eb13f78'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x0f4457 sends a Krown message to the Mailbox's default module 0x9890de74
  for:
  - what
  - evidence-2
- id: agg2
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: route3
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  says: routing module 0x5777ee08 sends a Krown message to 0x602dac35
  for:
  - what
  - evidence-2
- id: agg3
  call: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0xb4017cb11313da30503e9448724dc9036571dcb0'
    - '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  - 1
  says: 'module 0x602dac35 needs 1 of 2 modules: 0xb4017cb1, 0xf1ba8ffa'
  for:
  - what
  - evidence-2
- id: validators
  call: '0xb4017cb11313da30503e9448724dc9036571dcb0'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: the message-id multisig module needs both of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: validators2
  call: '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: the merkle-root multisig module needs the same both of its 2 validators
  for:
  - justification
- id: recover
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: each validator signature is recovered with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: blacklist
  source: '0x8889ca7da10f30c548ab4bdaa6df610781bd2bbf'
  file: contracts/isms/BlacklistIsm.sol
  line: 45
  has: return !blacklistedIds[_message.id()];
  says: the blacklist module rejects only message IDs its owner has blacklisted
  for:
  - notes
- id: relayer
  call: '0xd886e5dea5591791f1bb656058a0378514689c8a'
  fn: trustedRelayer()(address)
  is: '0x74cae0ecc47b02ed9b9d32e000fd70b9417970c5'
  says: the trusted-relayer module requires delivery from 0x74cae0ec
  for:
  - notes
- id: relayer-verify
  source: '0xd886e5dea5591791f1bb656058a0378514689c8a'
  file: contracts/isms/TrustedRelayerIsm.sol
  line: 35
  has: return mailbox.processor(message.id()) == trustedRelayer;
  says: the trusted-relayer module passes a message only when the Mailbox recorded the trusted relayer as its deliverer
  for:
  - notes
- id: relayer-code
  code: '0x74cae0ecc47b02ed9b9d32e000fd70b9417970c5'
  is: empty
  says: the trusted relayer is an externally owned account
  for:
  - notes
- id: delivery-order
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13139
  - 13140
  has: deliveries[_id] = Delivery({
  says: the Mailbox records the delivering account before it calls verify
  for:
  - notes
- id: pause
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: this pausable module is not paused, so it passes
  for:
  - notes
- id: owner
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: owner()(address)
  is: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  says: the route's owner 0x3ea04c1c can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane warp route holds about 307,031 USDT as collateral and pays it to the recipient of a transfer from Krown. A Krown message passes when both of its two validators sign with ECDSA and a fixed relayer key delivers it, so a quantum attacker who derives those keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0x821d321297972bb51386fbd9c16ce45fdde88b8b#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has a router enrolled on Krown.
- For a Krown message its security modules reach the [multisig module](https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0), which needs both of its validators' [ECDSA signatures](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code).
- It holds about 307,031 [USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xe78fa49be021e533cd8f6e10931b796d89cd80dd).

## Reviewer notes

### Mechanism

Mailbox.process checks the message's version, destination and novelty, records deliveries[_id] = {processor: msg.sender} (Mailbox.sol 13139-13142), then requires ism.verify (13150) and calls handle on the recipient. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and HypERC20Collateral._transferTo pays them from the route's balance. For a message from Krown (domain 1983) the module path is 0x103f0364 (routing, module(1983)) -> 0xbf91d262fd (aggregation, 3 of 3) -> 0x0f4457 (routing) -> 0x9890de74 (aggregation, 2 of 2) -> 0x5777ee08 (routing) -> 0x602dac35 (aggregation, 1 of 2) -> 0xb4017cb1 (message-id multisig, 2 of 2) or 0xf1ba8ffa (merkle-root multisig, 2 of 2); the pausable module 0x123039db on the way is not paused. Both multisig types recover signatures with ECDSA and need both of their two validators (0x4f977a59, 0xa5962efa). The other two legs of the 3-of-3 are policy gates: the blacklist module 0x8889ca7d rejects only message IDs its owner blacklists, and the TrustedRelayerIsm 0xd886e5de requires the delivery transaction to come from 0x74cae0ec (an EOA), because the Mailbox records the processor before verify. A forger who holds the two validator keys and the relayer's key signs a checkpoint for any message, sender included, and delivers it.

### Checks

- Read with a dummy Krown-to-Ethereum message: version 3, origin 1983, sender the enrolled Krown router, recipient the route, empty body; the routing modules on the path decide by origin only.
- The aggregation and multisig modules are MetaProxy clones; their thresholds and sets were read on chain with modulesAndThreshold/validatorsAndThreshold and cross-checked against the metadata carried in their runtime code.
- The TrustedRelayerIsm is a delivery allowlist: verify passes only for deliveries from the trusted relayer, so it is a liveness dependency, not a way in.
- The route is the proxy 0xE78fA49b over the verified implementation 0x821d3212 (HypERC20Collateral), owner 0x3ea04c1c.
- Rated MEDIUM like the carded USDC route hyperc20collateral-e1de9910: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judgment and checks written (parithosh:01a25f3a-cd7a).
