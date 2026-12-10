---
id: rechargecontract-ba90158a-signer-upgrade-only
format: 2
title: Recharge contract's two signers must be replaceable before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a proxy upgrade can replace a signer, so one that moves to real code unprepared locks the funds.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba90158ab116ed37ab0c32128b2809d9b6388013'
  name: RechargeContract
  code: verified
  code_url: https://etherscan.io/address/0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb#code
  proxy_of: '0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb'
  copies: 2
  family: 2a030947bb74a53176f5e9efe0a6dce5
  upgradeable: 'yes'
  admin: '0xb89364fcfc5c99a7226e2876295e51ed59d516e3'
value:
  usd: 20802
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the ProxyAdmin owner upgrade to code that can replace the signers before either signer account moves
  to real code.
evidence_level: source
checks:
- id: w1
  source: '0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb'
  file: contracts/RechargeUpgradeable.sol
  line: 87
  has: SignatureCheckerUpgradeable.isValidSignatureNow(signer1,
  says: first signature is checked against stored signer1
  for:
  - evidence-1
  - justification
  - what
- id: w2
  source: '0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb'
  file: contracts/RechargeUpgradeable.sol
  line: 88
  has: SignatureCheckerUpgradeable.isValidSignatureNow(signer2,
  says: second signature is checked against stored signer2
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb'
  file: contracts/RechargeUpgradeable.sol
  line: 90
  has: IERC20Upgradeable(contractTokenAddress).safeTransfer(withdrawAddress,amount);
  says: withdraw sends the token to the caller once both signatures pass
  for:
  - evidence-1
  - what
- id: setsig
  source: '0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb'
  file: contracts/RechargeUpgradeable.sol
  line: 54
  has: function setSig (address _signer1,address _signer2) public virtual onlyOwner()
  says: the signer setter is owner-only
  for:
  - evidence-2
  - justification
  - what
- id: lib
  source: '0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  line: 35
  has: (bool success, bytes memory result) = signer.staticcall(
  says: when ECDSA does not match, the library asks the signer's code through ERC-1271
  for:
  - what
- id: owner
  call: '0xba90158ab116ed37ab0c32128b2809d9b6388013'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address, so setSig cannot be called
  for:
  - evidence-2
  - justification
  - what
- id: s1code
  code: '0x663a6c4e47d80be613c741e2ab920eea41f49bb7'
  is: empty
  says: signer1 has no code
  for:
  - justification
  - what
- id: s2code
  code: '0xe6601ff38829a201a463fd569d9f87b88f5a3b4b'
  is: empty
  says: signer2 has no code
  for:
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba90158ab116ed37ab0c32128b2809d9b6388013'
  is: '20822760000'
  says: the contract holds about 20,822 USDT
  for:
  - what
  - whose
- id: padmin
  storage: '0xba90158ab116ed37ab0c32128b2809d9b6388013'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b89364fcfc5c99a7226e2876295e51ed59d516e3'
  says: the proxy's EIP-1967 admin is the ProxyAdmin
  for:
  - action
- id: powner
  call: '0xb89364fcfc5c99a7226e2876295e51ed59d516e3'
  fn: owner()(address)
  is: '0x4d12056D1ad54fBa7DC494618D46e569654d47aD'
  says: the ProxyAdmin's owner
  for:
  - action
- id: pnonce
  nonce: '0x4d12056d1ad54fba7dc494618d46e569654d47ad'
  min: 22
  says: the ProxyAdmin owner is an account that has sent transactions
  for:
  - action
- id: upg
  source: '0xba90158ab116ed37ab0c32128b2809d9b6388013'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner
  says: only the ProxyAdmin owner can upgrade the proxy
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba90158a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RechargeContract proxy (verified): withdraw checks two stored signers with SignatureChecker;
    both are plain accounts, owner() reads 0 so setSig is dead and only a ProxyAdmin upgrade replaces a signer;
    withdraw is the only exit for the ~20.8k USDT. The first author removed it on the ERC-1271 fallback; the refuter
    objected, and the filed cards minter-66f7e3f2 and jollyelfpool-27ee25a7 treat the same shape as a notice, so
    I sent it back: now INFORMATIONAL PQ-17 signer-upgrade-only, funds-locked if a signer migrates unprepared; second
    refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All source, owner()=0, signer-code and balance checks passed; setSig is onlyOwner with zero owner, so only the ProxyAdmin upgrade replaces signers."
  claims: "30530c22f9bade99b0e6767b28cdb70eb07f9eac0ae7cab151d0c194d7a37aa4"
related: []
---

## What happens

It pays tokens when two stored signers sign. A signer taking real code stops counting unless it answers ERC-1271; EIP-7702 delegation still works. The owner reads zero, so setSig is dead; only a proxy upgrade replaces a signer. It holds about 20,800 USDT; withdraw is its only exit.

## Evidence

- [withdraw](https://etherscan.io/address/0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb#code) checks both signatures against the stored signers and then sends the tokens.
- [setSig](https://etherscan.io/address/0x0dd9b78fc59d688031fb9ad3ad9a647c168903cb#code) is owner-only, and the owner reads zero.

## Reviewer notes

### Mechanism

withdraw (RechargeUpgradeable.sol 78-94) checks signer1 and signer2 with SignatureChecker.isValidSignatureNow (ECDSA, then ERC-1271 on the signer's own code) and sends the token. Both signers are plain accounts, so after an EOA moves to real code the ERC-1271 fallback asks code that was not written to answer. setSig is onlyOwner; owner() is zero (initialize never sets it), so no call replaces a signer. The proxy admin is a ProxyAdmin whose owner is an account with nonce 22; its upgrade is the only way to change signers or add an exit. The role holders (switch, token map) cannot change signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: only helps if the migrated signer's new code answers with the full signature; an EOA migration does not provide that, same shape as the filed minter and jollyelfpool cards.
- Ruled out: No other exit: the source has no owner or admin withdrawal function.
- Ruled out: Not called in the 90 days to the block; last recoveries at block 15,070,460, so the contract is idle but open (withdrawSwitch is set true at initialize, unread since).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
