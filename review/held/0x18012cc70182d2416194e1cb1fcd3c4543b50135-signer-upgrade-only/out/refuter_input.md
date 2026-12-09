# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading contract's signatures stop if its key's account takes real code

Contract: unnamed 0x18012cc70182d2416194e1cb1fcd3c4543b50135
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x18012cc70182d2416194e1cb1fcd3c4543b50135#code)

Why this severity: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.

What happens: This trading contract answers signature checks by recovering the signer with ECDSA and accepting only one address written into its code. That address also runs the contract by direct calls. If its account takes real code, its signatures stop counting and the direct calls still work.

What the team can do: Act through direct calls from the key instead of signatures before moving the key's account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x18012cc70182d2416194e1cb1fcd3c4543b50135#code): isValidSignature recovers with ECDSA and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.

# Sentences of What happens

- what-1: This trading contract answers signature checks by recovering the signer with ECDSA and accepting only one address written into its code.  (checks: recover, rec2, magic)
- what-2: That address also runs the contract by direct calls. If its account takes real code, its signatures stop counting and the direct calls still work.  (checks: gate, gate-dc, sel-c89, signer7702)

# Other parts and their checks

- evidence-1: checks recover, rec2, magic
- justification: checks recover, gate-dc
- action: checks gate-dc
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] recover: a STATICCALL to the ecrecover precompile with all gas, its result compared with the constant signer
    {"bytecode": "0x18012cc70182d2416194e1cb1fcd3c4543b50135", "has": "60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2186511415"}
    found: present in 5,590 bytes
- [ok] rec2: the contract exposes ERC-1271 isValidSignature
    {"selector": "0x18012cc70182d2416194e1cb1fcd3c4543b50135", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] magic: on a match it returns the ERC-1271 magic value 0x1626ba7e
    {"bytecode": "0x18012cc70182d2416194e1cb1fcd3c4543b50135", "has": "630b135d3f60e11b"}
    found: present in 5,590 bytes
- [ok] gate: the operator entry point requires the caller to be the same constant address
    {"bytecode": "0x18012cc70182d2416194e1cb1fcd3c4543b50135", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146107"}
    found: present in 5,590 bytes
- [ok] signer7702: the signer account holds an EIP-7702 delegation at the block, not real code
    {"code": "0xad7149152a65e6ec97add7b1b1f917dcafcf9b21", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] gate-dc: the 0xc89e4361 entry requires CALLER == the signer, then DELEGATECALLs a target taken from calldata
    {"bytecode": "0x18012cc70182d2416194e1cb1fcd3c4543b50135", "has": "3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610719565b60171936018060188537838482868660401c6001600160a01b03165af4"}
    found: present in 5,590 bytes
- [ok] sel-c89: the dispatcher routes selector 0xc89e4361 to that entry (0x0342)
    {"bytecode": "0x18012cc70182d2416194e1cb1fcd3c4543b50135", "has": "63c89e436181146103425763"}
    found: present in 5,590 bytes
