# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading contract's signer key is fixed in its code; real code there voids it

Contract: unnamed 0x78028a9e4554f7373c31660427ab5fcb9fc0ef85
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x78028a9e4554f7373c31660427ab5fcb9fc0ef85#code)

Why this severity: Its signatures stop counting if the signer's account takes real code, and no function can replace that key.

What happens: This trading contract answers other contracts' signature checks. It accepts only signatures that recover one address fixed in its code. If that account takes real code, its signatures stop counting; it still acts here directly, and its EIP-7702 delegation keeps working. It holds no ETH.

What the team can do: Act through the signer's direct call, or deploy a contract that asks it through ERC-1271, before its account takes real code.

Evidence:
- The [code](https://etherscan.io/address/0x78028a9e4554f7373c31660427ab5fcb9fc0ef85#code) recovers the signer of each signature it is asked about and compares it with one fixed address.
- The signer [account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, so it still signs today.

# Sentences of What happens

- what-1: This trading contract answers other contracts' signature checks.  (checks: dispatch, recover)
- what-2: It accepts only signatures that recover one address fixed in its code.  (checks: recover, recover64, no-proxy)
- what-3: If that account takes real code, its signatures stop counting; it still acts here directly, and its EIP-7702 delegation keeps working.  (checks: signer-delegation, recover, caller-gate)
- what-4: It holds no ETH.  (checks: eth)

# Other parts and their checks

- evidence-1: checks recover, recover64
- evidence-2: checks signer-delegation
- justification: checks recover, recover64, no-proxy
- action: checks recover, caller-gate
- whose (operator): checks caller-gate, destroy
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher routes isValidSignature (0x1626ba7e) to the signature check
    {"bytecode": "0x78028a9e4554f7373c31660427ab5fcb9fc0ef85", "has": "631626ba7e811461038457"}
    found: present in 4,532 bytes
- [ok] recover: a 65-byte signature is recovered with all gas; the ERC-1271 magic value is returned only for the fixed signer address
    {"bytecode": "0x78028a9e4554f7373c31660427ab5fcb9fc0ef85", "has": "60208660808460015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218651141561041b57630b135d3f60e11b8252602082f3"}
    found: present in 4,532 bytes
- [ok] recover64: a 64-byte signature is recovered the same way and compared with the same constant
    {"bytecode": "0x78028a9e4554f7373c31660427ab5fcb9fc0ef85", "has": "60208760808560015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21875114156104ad57630b135d3f60e11b8352602083f3"}
    found: present in 4,532 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x78028a9e4554f7373c31660427ab5fcb9fc0ef85", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] destroy: a function self-destructs the contract to its caller only when the caller is the signer address
    {"bytecode": "0x78028a9e4554f7373c31660427ab5fcb9fc0ef85", "has": "5b6100fe3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b33ff"}
    found: present in 4,532 bytes
- [ok] caller-gate: a function that delegate-calls any code is open only to the signer address
    {"bytecode": "0x78028a9e4554f7373c31660427ab5fcb9fc0ef85", "has": "6101e93373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146104c3565b"}
    found: present in 4,532 bytes
- [ok] signer-delegation: the signer account holds an EIP-7702 delegation, not real code
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x78028a9e4554f7373c31660427ab5fcb9fc0ef85"], "is": 0}
    found: 0
