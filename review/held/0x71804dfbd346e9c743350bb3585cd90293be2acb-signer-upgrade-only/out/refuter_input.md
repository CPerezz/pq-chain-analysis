# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot contract's signatures stop if its key's account takes real code

Contract: unnamed 0x71804dfbd346e9c743350bb3585cd90293be2acb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code)

Why this severity: Breaks only if the signer key moves to real code; that key can still act by calling the contract directly.

What happens: This contract approves ERC-1271 signatures only when ECDSA recovers one address written into its code. It stores nothing, so the key cannot change. If its account takes real code, its signatures stop counting and its direct calls still work. It holds no ETH or priced tokens at this block.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- The [contract's bytecode](https://etherscan.io/address/0x71804dfbd346e9c743350bb3585cd90293be2acb#code) holds the signer address as a constant and the ERC-1271 selector.

# Sentences of What happens

- what-1: This contract approves ERC-1271 signatures only when ECDSA recovers one address written into its code.  (checks: erc1271-sel, signer-const)
- what-2: It stores nothing, so the key cannot change. If its account takes real code, its signatures stop counting and its direct calls still work.  (checks: no-storage, signer-7702, direct-delegatecall)
- what-3: It holds no ETH or priced tokens at this block.  (checks: eth)

# Other parts and their checks

- evidence-1: checks signer-const, erc1271-sel
- justification: checks signer-const, direct-delegatecall
- action: checks direct-delegatecall
- whose (operator): checks operator-caller
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] signer-const: the precompile is called with all gas and its result is compared with a constant signer address
    {"bytecode": "0x71804dfbd346e9c743350bb3585cd90293be2acb", "has": "5afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21"}
    found: present in 6,564 bytes
- [ok] erc1271-sel: the code answers ERC-1271 isValidSignature
    {"selector": "0x71804dfbd346e9c743350bb3585cd90293be2acb", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] operator-caller: other functions run only when the caller is the signer address itself
    {"bytecode": "0x71804dfbd346e9c743350bb3585cd90293be2acb", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114"}
    found: present in 6,564 bytes
- [ok] no-storage: 6,564 bytes of runtime code with no SLOAD or SSTORE opcode
    {"code": "0x71804dfbd346e9c743350bb3585cd90293be2acb", "is": "contract", "bytes": 6564}
    found: contract, 6,564 bytes
- [ok] signer-7702: the signer's account holds an EIP-7702 delegation, not real code
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x71804dfbd346e9c743350bb3585cd90293be2acb"], "is": "0"}
    found: 0
- [ok] direct-delegatecall: CALLER == signer gate followed by a DELEGATECALL to an address taken from calldata (selector 0xc89e4361)
    {"bytecode": "0x71804dfbd346e9c743350bb3585cd90293be2acb", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610338565b81601719360191826018833760401c6001600160a01b03165af4"}
    found: present in 6,564 bytes
