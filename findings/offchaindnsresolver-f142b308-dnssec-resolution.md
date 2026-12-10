---
id: offchaindnsresolver-f142b308-dnssec-resolution
format: 2
title: ENS lookups of DNS names trust DNSSEC keys a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged DNSSEC record redirects any name under com, net, org, io or xyz; only an ENS DAO vote switches it off.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf142b308cf687d4358410a4cb885513b30a42025"
  name: "OffchainDNSResolver"
  project: ens
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf142b308cf687d4358410a4cb885513b30a42025#code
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
  txs_90d:
  last:
impact: funds-loss
action: Prepare a vote to switch off the RSA and P-256 verifiers, and resolve DNS names through an oracle that can take
  post-quantum keys.
evidence_level: source
checks:
- id: com-resolver
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xac2c11ea5d4a4826f418d3befbf0537de7f13572d2a433edfe4a7314ea5dc896'
  is: '0xf142b308cf687d4358410a4cb885513b30a42025'
  says: the ENS registry names this contract the resolver of the com node (namehash of com)
  for:
  - what
  - evidence-3
- id: oracle
  call: '0xf142b308cf687d4358410a4cb885513b30a42025'
  fn: oracle()(address)
  is: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  says: the resolver trusts the DNSSEC oracle at 0x0fc31529
  for:
  - what
  - evidence-1
- id: verify-call
  source: '0xf142b308cf687d4358410a4cb885513b30a42025'
  file: contracts/dnsregistrar/OffchainDNSResolver.sol
  line: 99
  has: (bytes memory data, ) = oracle.verifyRRSet(rrsets);
  says: resolveCallback has the oracle verify the DNSSEC records the gateway returned
  for:
  - notes
  - what
  - evidence-1
- id: ens1-record
  source: '0xf142b308cf687d4358410a4cb885513b30a42025'
  file: contracts/dnsregistrar/OffchainDNSResolver.sol
  line: 178
  has: if (txt.length < 5 || !txt.equals(0, "ENS1 ", 0, 5)) {
  says: the answer comes from a verified TXT record that starts with ENS1
  for:
  - notes
  - what
  - evidence-1
- id: alg-rsa256
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: algorithms(uint8)(address)
  args:
  - 8
  is: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  says: the oracle verifies RSASHA256 (algorithm 8) signatures with the contract at 0xaee0e2c4
  for:
  - notes
  - evidence-2
  - justification
- id: alg-p256
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: algorithms(uint8)(address)
  args:
  - 13
  is: '0xb091c4f6fac16edda5ee1e0f4738f80011905878'
  says: the oracle verifies ECDSA P-256 (algorithm 13) signatures with the contract at 0xb091c4f6
  for:
  - notes
  - evidence-2
- id: rsa-modexp
  source: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  file: contracts/dnssec-oracle/algorithms/RSAVerify.sol
  line: 17
  has: return ModexpPrecompile.modexp(S, E, N);
  says: the RSA verifier raises the signature to the key's exponent modulo the key's modulus with modexp
  for:
  - notes
  - what
  - evidence-2
- id: oracle-owner
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: owner()(address)
  is: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
  says: the oracle's owner is the ENS DAO timelock at 0xfe89cc7a
  for:
  - justification
  - action
- id: set-algorithm
  source: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  file: contracts/dnssec-oracle/DNSSECImpl.sol
  line: 64
  has: function setAlgorithm(uint8 id, Algorithm algo) public owner_only {
  says: the owner can replace or remove the verifier of each algorithm
  for:
  - action
  - justification
- id: team-line
  source: "0xf142b308cf687d4358410a4cb885513b30a42025"
  file: contracts/dnsregistrar/OffchainDNSResolver.sol
  line: 42
  has: "ENS public immutable ens;"
  says: the verified source holds the ENS registry it resolves for
  for: [project]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveCallback trusts ENS1 TXT records the oracle verifies with RSA and P-256 only (lines 67, 99, 178); the oracle's owner is the DAO timelock, so the fix is a vote: MEDIUM."
  claims: "7c9daee39e6c88a48c1d05973a0dea772547b393ff2c1cb5d44736dbd0aa467a"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolution checks DNSSEC against the ENS registry it holds; the verified source names ENS, which backs the project"
  claims: "52909525ddcad80dbafea6379c5170d1dda5a6741e73d5698ffe013bcdf6cafe"
related:
- dnsregistrar-b32cb567-dnssec-claims
---

## What happens

This resolver answers ENS lookups of DNS names under the top-level nodes it serves, com among them, from DNSSEC-signed `ENS1` TXT records; no claim is needed. The chain is signed with RSA and P-256 keys from the DNS root down; a quantum attacker who forges one redirects such a name.

## Evidence

- [resolveCallback](https://etherscan.io/address/0xf142b308cf687d4358410a4cb885513b30a42025#code) has the oracle verify the returned DNSSEC records, then resolves through the `ENS1` TXT record they hold.
- The [oracle](https://etherscan.io/address/0x0fc3152971714e5ed7723fafa650f86a4baf30c5#readContract) verifies RSA and P-256 signatures; it has no post-quantum algorithm.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#readContract) names this contract the resolver of the com node.

## Reviewer notes

### Mechanism

resolve (lines 27 and 60) reverts with an offchain lookup to the oracle gateway; resolveCallback (line 67) has the oracle verify the returned RRsets (line 99), then scans the TXT records for one that starts with `ENS1 ` (line 178) and resolves the name through the resolver and data it names. A lookup needs no claim: it covers every name under a top-level node whose resolver is this contract. The oracle checks each RRSIG with the verifier of its algorithm: RSASHA1 and RSASHA256 through modexp, P-256 through the precompile at 0x100. Whoever derives the private key of a key on the path signs a record that sends lookups of the name to its own address.

### Checks

- eth_getCode at block 26,588,000: 8,024 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xf142b308cf687d4358410a4cb885513b30a42025: verified, name OffchainDNSResolver
- value at block 26,588,000: 0.00 ETH + 1 priced token = $0
- Read at the block: the registry also names this contract the resolver of the io, org, xyz and net nodes; it uses the same oracle as the DNS registrar, whose verifiers and owner are listed in the related entry.
- Project: the verified source is ENS's dnsregistrar code, and the ENS registry names it the resolver of top-level nodes.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #269.
- 2026-12-09: checked by parithosh:01a257b2-46d3. Impact stays funds-loss (step 1: a forged record sends payments to a looked-up name to the forger; value never changes the rating). MEDIUM stays (steps 2-3: the oracle's owner is the DAO timelock, so the fix is a vote).
- 2026-12-09: the new resolver of ENS's pending proposal gets its own entry once in use; it does not bear on this card.
