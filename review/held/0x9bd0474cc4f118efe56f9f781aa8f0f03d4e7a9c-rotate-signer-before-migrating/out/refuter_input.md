# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Room share contract's signer key must rotate before taking real code

Contract: unnamed 0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,187, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c#code)

Why this severity: New rooms stop if the signer's account takes real code; the owner can replace the key first.

What happens: This contract needs a signature from one stored signer key to create a new room; buying shares in an existing room needs none. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

What the team can do: Replace the signer key with setSigner before that key's account moves to real code.

Evidence:
- [A user's call](https://etherscan.io/tx/0xae82935def3160c17a49a5cf09dbc8be9018ae278d103e52c483f8497a56632d) carries a signature that recovers to the stored signer.
- The [code](https://etherscan.io/address/0x67e68c27ba24c8bff087ea1d578ef755abba70c4#code) has setSigner, callable by the owner, which replaces the stored signer.

# Sentences of What happens

- what-1: This contract needs a signature from one stored signer key to create a new room; buying shares in an existing room needs none.  (checks: signer, tx, ecrec, room-branch, create-open)
- what-2: If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: signer, signercode)
- what-3: The owner can replace the key with setSigner.  (checks: setsig, owner)

# Other parts and their checks

- evidence-1: checks tx, signer
- evidence-2: checks setsig, owner
- justification: checks signer, setsig, owner
- action: checks setsig, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] signer: the stored signer key
    {"call": "0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c", "fn": "signer()(address)", "is": "0x4f39a9fc358daef361badf7cafb22c7421c5d2b9"}
    found: 0x4f39a9fc358daef361badf7cafb22c7421c5d2b9
- [ok] signercode: the signer is a plain key account
    {"code": "0x4f39a9fc358daef361badf7cafb22c7421c5d2b9", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who can call setSigner
    {"call": "0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c", "fn": "owner()(address)", "is": "0xcb1d410a7a6c16d4a11f190aa35626143a0af06b"}
    found: 0xcb1d410a7a6c16d4a11f190aa35626143a0af06b
- [ok] ownernonce: the owner key has sent transactions
    {"nonce": "0xcb1d410a7a6c16d4a11f190aa35626143a0af06b", "min": 1}
    found: 122
- [ok] setsig: setSigner exists in the code that runs here
    {"selector": "0x67e68c27ba24c8bff087ea1d578ef755abba70c4", "fn": "setSigner(address)"}
    found: 0x6c19e783 present
- [ok] ecrec: the ecrecover call forwards all gas
    {"bytecode": "0x67e68c27ba24c8bff087ea1d578ef755abba70c4", "has": "604051602081039080840390855afa"}
    found: present in 14,969 bytes
- [ok] tx: a user's signed share call succeeded
    {"tx": "0xae82935def3160c17a49a5cf09dbc8be9018ae278d103e52c483f8497a56632d", "to": "0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c", "ok": true}
    found: block 18,060,069, to 0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c, succeeded
- [ok] room-branch: a non-zero room id jumps past the signature check
    {"bytecode": "0x67e68c27ba24c8bff087ea1d578ef755abba70c4", "has": "866020015160001415611d1257"}
    found: present in 14,969 bytes
- [ok] create-open: a room creation call still reaches the signature check
    {"call": "0x9bd0474cc4f118efe56f9f781aa8f0f03d4e7a9c", "data": "0xd7a868bc00000000000000000000000000000000000000000000000000000000000003e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000", "from": "0x1234567890123456789012345678901234567891", "reverts_with": "ECDSA: invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ECDSA: invalid signature', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
