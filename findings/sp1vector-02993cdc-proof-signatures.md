---
id: sp1vector-02993cdc-proof-signatures
format: 2
title: Avail header bridge trusts validator signatures a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged Ed25519 votes prove false Avail roots that mint AVAIL; the guardian can only freeze or swap the program.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  name: "SP1Vector"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02993cdc11213985b9b13224f3af289f03bf298d#code
  proxy_of: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7f2f87b0efc66fea0b7c30c61654e53c37993666"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Agree with Avail how validator signatures move to post-quantum keys, and freeze the contract if that cannot come first.
evidence_level: source
checks:
- id: program-key
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: vectorXProgramVkey()(bytes32)
  is: '0x001541b598ce955da73db74ddd8780608a8123fc41e3e51379b805890d90ec58'
  says: the contract pins one program by its key
  for:
  - what
  - notes
- id: verify-proof
  source: '0xc6217f1549cab6f22ac4ac56d42e6c248731a33d'
  file: src/SP1Vector.sol
  line: 277
  has: 'verifier.verifyProof(vectorXProgramVkey, publicValues, proof);'
  says: commitHeaderRange accepts a header range when the SP1 proof of the pinned program verifies
  for:
  - what
  - evidence-1
- id: guardian-sets-key
  source: '0xc6217f1549cab6f22ac4ac56d42e6c248731a33d'
  file: src/SP1Vector.sol
  line: 141
  has: 'function updateVectorXProgramVkey(bytes32 _vectorXProgramVkey) external onlyGuardian {'
  says: the guardian can replace the program key
  for:
  - action
  - justification
  - evidence-3
- id: guardian-freeze
  source: '0xc6217f1549cab6f22ac4ac56d42e6c248731a33d'
  file: src/SP1Vector.sol
  line: 146
  has: 'function updateFreeze(bool _freeze) external onlyGuardian {'
  says: the guardian can freeze the contract, which stops new header ranges
  for:
  - evidence-3
  - action
  - justification
- id: avail-bridge
  call: '0x054fd961708d8e2b9c10a63f6157c74458889f0a'
  fn: vectorx()(address)
  is: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  says: Avail's bridge contract reads its roots from this contract
  for:
  - notes
- id: guardian
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  is: true
  says: the Safe 0x7f2f87b0 holds the guardian role
  for:
  - admin
  - justification
- id: timelock
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05'
  - '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  is: true
  says: the same Safe holds the timelock role, which upgrades the proxy
  for:
  - admin
  - upgradeable
- id: guardian-code
  code: '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  is: contract
  says: the guardian is a contract (a multisig)
  for:
  - notes
- id: ed25519
  ref: 'https://github.com/succinctlabs/sp1-vector/blob/d2c3bd57fc8ebb0d02e8f9cfd1f89794f1e0effb/primitives/src/justification.rs#L8-L13'
  says: the SP1 Vector program verifies each GRANDPA precommit signature with ed25519_consensus
  for:
  - evidence-2
  - what
  - justification
- id: ed25519-call
  ref: 'https://github.com/succinctlabs/sp1-vector/blob/d2c3bd57fc8ebb0d02e8f9cfd1f89794f1e0effb/primitives/src/justification.rs#L78'
  says: the justification check calls that verification for every precommit
  for:
  - evidence-2
  - what
- id: live
  call: '0x02993cdc11213985b9b13224f3af289f03bf298d'
  fn: latestBlock()(uint32)
  is: 3828992
  says: the contract has recorded Avail headers up to block 3,828,992
  for:
  - notes
- id: bridge-reads-roots
  source: '0x737539737b44493f65c17eafe165197b6410d254'
  file: src/AvailBridgeV1.sol
  line: 416
  has: 'bytes32 dataRootCommitment = vectorx.dataRootCommitments(input.rangeHash);'
  says: the bridge checks every message proof against a data root commitment read from this contract
  for: [what, justification, notes]
- id: bridge-mints
  source: '0x737539737b44493f65c17eafe165197b6410d254'
  file: src/AvailBridgeV1.sol
  line: 232
  has: 'avail.mint(dest, value);'
  says: receiveAVAIL mints the amount a proven message names to the recipient it names
  for: [what, justification, evidence-1]
- id: bridge-token
  call: '0x054fd961708d8e2b9c10a63f6157c74458889f0a'
  fn: avail()(address)
  is: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  says: the bridge mints the AVAIL token 0xeeb4d840
  for: [what, notes]
- id: token-bridge
  call: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  fn: bridge()(address)
  is: '0x054fd961708d8e2b9c10a63f6157c74458889f0a'
  says: the AVAIL token takes mints from that bridge
  for: [what, notes]
- id: token-supply
  call: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  fn: totalSupply()(uint256)
  is: 888466163676717828805664979
  says: AVAIL on Ethereum has a supply of about 888 million at the block
  for: [notes]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25e85-3d95-7593-a99b-33ff9fa9d839, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: commitHeaderRange verifies an SP1 proof of the pinned program (SP1Vector.sol:277) checking Avail's Ed25519 GRANDPA votes; the bridge mints AVAIL against the stored roots (AvailBridgeV1.sol:232,416)."
  claims: "dbb1ac9f5fe2e9d1af0dab6f98b625110238ad0b406a93a631c1eb45ed7faa88"
related:
- sp1blobstream-7cf3876f-proof-signatures
---

## What happens

This contract records Avail headers and data roots when an SP1 proof shows that Avail's validators signed them with Ed25519. A quantum attacker who forges those signatures gets a valid proof of false roots, and Avail's bridge then mints any amount of AVAIL for a message proven against them.

## Evidence

- [commitHeaderRange](https://etherscan.io/address/0xc6217f1549cab6f22ac4ac56d42e6c248731a33d#code) records a header range when a proof of the pinned program verifies; [Avail's bridge](https://etherscan.io/address/0x737539737b44493f65c17eafe165197b6410d254#code) mints AVAIL against those roots.
- The [program](https://github.com/succinctlabs/sp1-vector/blob/d2c3bd57fc8ebb0d02e8f9cfd1f89794f1e0effb/primitives/src/justification.rs#L8-L13) verifies every GRANDPA precommit signature with Ed25519.
- The [guardian](https://etherscan.io/address/0x02993cdc11213985b9b13224f3af289f03bf298d#readProxyContract) can replace the program key or the verifier, or freeze the contract; the signers are Avail's validators.

## Reviewer notes

### Mechanism

commitHeaderRange (line 277) verifies an SP1 proof against vectorXProgramVkey and stores the header range's commitments. The program checks a GRANDPA justification: for each precommit it verifies the authority's Ed25519 signature (justification.rs lines 8-13, called at line 78). Avail's authority keys are public. With their private keys a forger signs a justification for headers of its choosing; the program accepts it, the proof is honest, and the contract stores the false data and state roots. A post-quantum proof system would not stop it. Avail's bridge contract 0x054fd961 names this contract as its source of roots (vectorx). The guardian Safe 0x7f2f87b0 can replace the program key or the verifier, freeze the contract, or write header ranges itself (updateBlockRangeData), and the same Safe holds the timelock role that upgrades the proxy; a safe program needs Avail's validators on post-quantum keys first.

### Checks

- eth_getCode at block 26,588,000: 130 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xc6217f1549cab6f22ac4ac56d42e6c248731a33d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x02993cdc11213985b9b13224f3af289f03bf298d: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xc6217f1549cab6f22ac4ac56d42e6c248731a33d: verified, name SP1Vector
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- The program source is succinctlabs/sp1-vector at commit d2c3bd57 (its main branch); no release tag ties it to the pinned program key.
- Live: latestBlock is 3,828,992 at the block.

### History

- 2026-12-10: read for #1040 by skylenet: Avail's bridge (AvailBridgeV1, verified) checks every message proof against this contract's data root commitments (line 416), and receiveAVAIL mints the message's amount to its recipient (line 232); the AVAIL token (supply about 888 million) mints only for that bridge. receiveETH and receiveERC20 revert as unimplemented, so AVAIL minting and receiveMessage are what a forged root reaches. Confirmed at MEDIUM: the guardian Safe can freeze or switch the program, and a safe program needs Avail's validators on post-quantum keys. The team is left empty.
- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #266.
