---
id: erc20custody-0bad40d9-tss-withdrawer-releases-pool
format: 2
title: ZetaChain custody releases ERC-20 pool on one TSS key
status: candidate
severity: MEDIUM
justification: One secp256k1 TSS key authorises every withdrawal; the admin can re-point the role to a PQ verifier, none exists yet.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  name: "ERC20Custody"
  project: zetachain
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bad40d9e9c369f2223c835e108f43a45fd223b5#code
  proxy_of: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xaeb6ddb7708467814d557e340283248be8e43124"
value:
  usd: 101581
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Re-point WITHDRAWER_ROLE to a contract verifying post-quantum threshold signatures from the ZetaChain validators.
evidence_level: source
checks:
- id: withdraw-role
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 131
  has: onlyRole(WITHDRAWER_ROLE)
  says: withdraw runs only for the withdrawer role
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-transfer
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 136
  has: IERC20(token).safeTransfer(to, amount);
  says: the withdrawer moves any whitelisted token to any address
  for:
  - evidence-1
  - what
- id: withdraw-whitelist
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 134
  has: if (!whitelisted[token]) revert NotWhitelisted();
  says: withdrawals are limited to whitelisted tokens
  for:
  - what
- id: init-grant
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 63
  has: _grantRole(WITHDRAWER_ROLE, tssAddress_);
  says: initialization grants the withdrawer role to the TSS address
  for:
  - what
- id: role-tss
  call: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x10dac8c06a04bec0b551627dad28bc00d6516b0caacd1c7b345fcdb5211334e4", "0x70e967acfcc17c3941e87562161406d41676fd83"]
  is: true
  says: the TSS key holds the withdrawer role
  for:
  - evidence-1
  - what
- id: role-admin
  call: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xaeb6ddb7708467814d557e340283248be8e43124"]
  is: true
  says: 0xaeb6ddb7708467814d557e340283248be8e43124 holds the admin role, so it can upgrade and re-point the TSS
  for:
  - admin
  - action
- id: update-tss
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 84
  has: function updateTSSAddress(address newTSSAddress) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can re-point the TSS
  for:
  - action
- id: authorize-upgrade
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 70
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }
  says: the admin can upgrade the implementation
  for:
  - action
- id: tss-nonce
  nonce: "0x70e967acfcc17c3941e87562161406d41676fd83"
  min: 1
  says: the TSS key has signed on chain
  for:
  - evidence-1
- id: tss-code
  code: "0x70e967acfcc17c3941e87562161406d41676fd83"
  is: empty
  says: the TSS is a plain key, so its authorisation is one secp256k1 signature
  for:
  - justification
- id: zeta-addresses
  ref: https://github.com/zeta-chain/protocol-contracts-evm/blob/68e25bf468565a8c139a413232da4aabfdd970db/data/addresses.mainnet.json
  says: ZetaChain's contract repository lists this address as its erc20Custody on Ethereum
  for:
  - project
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related:
- zetaconnectoreth-000007cf-tss-unlock-pool
---

## What happens

ZetaChain holds users' ERC-20 in this custody; only the TSS key can withdraw, and the TSS can whitelist any token it wants to move. Whoever recovers that one secp256k1 key from its public signatures drains the pool to any address.

## Evidence

- [withdraw transfers any whitelisted token](https://etherscan.io/address/0x245a2e9a284f9c8c04ecdaf90908b54a05e34232#code) only for the withdrawer role.
- [The TSS key holds that role](https://etherscan.io/address/0x0bad40d9e9c369f2223c835e108f43a45fd223b5#code), and initialization grants it.
- [The admin can re-point the role or upgrade](https://etherscan.io/address/0x245a2e9a284f9c8c04ecdaf90908b54a05e34232#code) the custody.

## Reviewer notes

### Mechanism

withdraw (lines 124-139) requires WITHDRAWER_ROLE (line 131), a non-paused contract (line 132) and a whitelisted token (line 134), then safeTransfers to any address (line 136). Initialization (lines 58-66) grants WITHDRAWER, PAUSER and WHITELISTER to the TSS address and the admin roles to a deployer address; the admin role later moved to 0xaeb6ddb7708467814d557e340283248be8e43124 (hasRole at the block; the deployer 0xc81656b7bc994958c089bd1aa2d3be524718055f no longer holds it). updateTSSAddress (lines 84-96) revokes WITHDRAWER and WHITELISTER from the old TSS and grants them to the new one. The contract is a UUPS proxy: _authorizeUpgrade (line 70) is admin-only. The TSS key 0x70e967acfcc17c3941e87562161406d41676fd83 is a plain EOA (nonce 79,221, empty code) that has signed tens of thousands of transactions, so a quantum attacker recovers it and calls withdraw on every whitelisted token in the pool. Because the same key is also the WHITELISTER, it can whitelist anything not yet whitelisted. The same key gates ZetaConnectorEth (related card). The fix path is in ZetaChain's hands: point WITHDRAWER_ROLE at a contract verifying a post-quantum threshold signature.

### Checks

- Header facts from the scaffold at block 26,610,000; holdings re-read by the scaffold (0.00 ETH + 7 priced tokens = $101,581).
- hasRole read for WITHDRAWER (0x10dac8c0…), PAUSER (0x65d7a28e…) and WHITELISTER (0x8619cecd…) on the TSS, and for the admin role (0x0000…0000) on 0xaeb6ddb7… and on the deployer 0xc81656b7…, all at the block: true, true, true, true, false.
- The proxy was created at block 21,116,813 in tx 0x92f1728924eed7e51735faf5250ab5ac5b908417fbb73d1352ae4639061f3938 with the initialization in the same transaction.
- Ruled out: pause does not stop the key from holding the role; unpause is one call by the PAUSER, which the TSS also holds.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
