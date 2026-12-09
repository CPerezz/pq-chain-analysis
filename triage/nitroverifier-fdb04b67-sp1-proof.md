---
id: nitroverifier-fdb04b67-sp1-proof
format: 2
title: NitroVerifier attests enclave keys on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f"
  name: "NitroVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: verify-179
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: NitroVerifier.sol
  line: 179
  has: ISP1Verifier(_attestationVerifier).verifyProof(vkey, abi.encode(expectedPubkey, attestationTime), proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: attester-only
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: NitroVerifier.sol
  line: 160
  has: function verifyAttestation(address expectedPubkey, uint64 attestationTime, bytes calldata proofBytes) external onlyRole(ENCLAVE_ATTESTER
  says: only the attester role submits attestation proofs
  for: [what, notes]
- id: mark-verified
  source: '0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f'
  file: NitroVerifier.sol
  line: 181
  has: verifiedPubkeys[expectedPubkey] = true;
  says: a passing proof marks the key verified
  for: [what]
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
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- nitroverifier-fdb04b67-rotate-signer-before-migrating
---

## What happens

NitroVerifier marks an AWS Nitro enclave's key as verified when an SP1 proof of its attestation passes Succinct's SP1 gateway, whose v6.1.0 route runs Groth16 on BN254. Only an attester role may submit the proof. A quantum computer could forge it to get its own key marked verified.

## Evidence

- [NitroVerifier](https://etherscan.io/address/0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 3,034 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f: verified, name NitroVerifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What do the registered signers authorise, and who relies on them?
- Can its admin change the attestation verifier? With an attester role gating submission, a forgery also needs that role: LOW?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
