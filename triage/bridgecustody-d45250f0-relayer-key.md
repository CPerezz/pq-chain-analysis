---
id: bridgecustody-d45250f0-relayer-key
format: 2
title: BridgeCustody pays deposits out on its relayer key's ECDSA signature
status: candidate
severity: MEDIUM
justification: Forging the relayer key drains the deposits; the owner can move them to a new custody after a 48-hour delay.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd45250f0b3d19ed9be19059b7e46d06001667f44"
  name: "BridgeCustody"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcab64a2e20a7f2155581788057df4d06d85ef35a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new custody that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 116
  has: address recovered = ECDSA.recover(digest, signature);
  says: withdraw recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 117
  has: if (recovered != relayerSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 127
  has: function setRelayerSigner
  says: setRelayerSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  fn: relayerSigner()(address)
  is: '0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
  says: The signer it keeps in storage is 0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x7fa86e474a3e8a2a26723e9c9d3d23db23e0b6e9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: dep
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 97
  has: TOKEN.safeTransferFrom(msg.sender, address(this), amount);
  says: deposit pulls the user's own tokens into the custody
  for:
  - whose
  - what
- id: pay
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 122
  has: TOKEN.safeTransfer(recipient, amount);
  says: a signed withdrawal pays the tokens to the recipient
  for:
  - what
  - evidence-2
- id: held-bold
  call: '0x6440f144b7e50d6a8439336510312d2f54beb01d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  is: 1001999000000000000
  says: The custody holds 1.001999 BOLD at the block
  for:
  - what
  - notes
- id: exit-sweep
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 147
  has: function sweepSurplus(address to, uint256 amount) external onlyOwner
  says: the owner can sweep only the token balance above the recorded liability
  for:
  - justification
  - notes
- id: exit-emergency
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 171
  has: function emergencyWithdraw(address to) external onlyOwner
  says: the owner can call emergencyWithdraw
  for:
  - justification
  - notes
- id: exit-emergency-pay
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 178
  has: TOKEN.safeTransfer(to, balance);
  says: emergencyWithdraw sends the whole token balance to the address the owner names
  for:
  - justification
  - notes
- id: exit-delay
  source: '0xd45250f0b3d19ed9be19059b7e46d06001667f44'
  file: contracts/ethereum/BridgeCustody.sol
  line: 167
  has: emergencyUnlockTime = block.timestamp + EMERGENCY_DELAY;
  says: the owner starts a 48-hour delay before emergencyWithdraw works
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The custody pays withdrawals on its relayer key's ECDSA signature, bounded by the recorded liabilities. It holds 1.001999 BOLD at the block and no ETH. Forging the relayer key drains what is deposited; the owner can also pull it all out after a 48-hour delay.

## Evidence

- [withdraw](https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code) recovers the signature with ECDSA and requires the stored relayer signer.
- A valid withdrawal [transfers](https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code) the tokens to the recipient.
- [deposit](https://etherscan.io/address/0xd45250f0b3d19ed9be19059b7e46d06001667f44#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

deposit (contracts/ethereum/BridgeCustody.sol 85-101) pulls the user's tokens in (97) and records the liability. withdraw (103-125) is open to any caller while not paused: it caps the amount, refuses a reused burn nonce, recovers the withdrawal signature with ECDSA (116) and requires the stored relayerSigner (117), then pays the tokens (122) within the recorded liability (118). setRelayerSigner (127) is onlyOwner and installs another ECDSA key. At block 26,600,000 the custody holds 1.001999 BOLD (its token) and no ETH. The code is immutable: no proxy, no upgrade selector. Other exits, owner only: sweepSurplus (147) moves only the balance above the recorded liability; initiateEmergencyWithdraw (166) then, after 48 hours, emergencyWithdraw (171) sends the whole balance (178) to any address, deposits included. The fix is a new custody that checks post-quantum signatures, with the funds moved by the owner (emergencyWithdraw) or by the relayer key's signed withdrawals. Who the owner is (account or contract) was not read. Rated MEDIUM (exposure rubric, step 3): a new deployment, the relayer key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 7,166 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xcab64a2e20a7f2155581788057df4d06d85ef35a
- Sourcify/Blockscout for 0xd45250f0b3d19ed9be19059b7e46d06001667f44: verified, name BridgeCustody
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0 (scaffold); BOLD balance read separately: 1.001999
- Tokens deposited later are exposed the same way.
- setRelayerSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
