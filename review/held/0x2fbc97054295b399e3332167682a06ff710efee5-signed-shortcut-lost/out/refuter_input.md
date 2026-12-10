# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
DEED token holders lose permit if their accounts take real code

Contract: unnamed 0x2fbc97054295b399e3332167682a06ff710efee5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 202 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code)

Why this severity: Only the signed permit stops for a holder with real code; that holder can still call approve directly.

What happens: This DEED token lets a holder grant an allowance by an ECDSA-signed permit that anyone submits. If the holder's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. The holder can still call approve directly.

What the team can do: Tell DEED holders to call approve directly, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code) sets the same allowance for the caller with no signature.

# Sentences of What happens

- what-1: This DEED token lets a holder grant an allowance by an ECDSA-signed permit that anyone submits.  (checks: name, permit, typehash, recover)
- what-2: If the holder's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working.  (checks: recover, nonerc1271)
- what-3: The holder can still call approve directly.  (checks: approve)

# Other parts and their checks

- evidence-1: checks permit, recover, invalidsigner
- evidence-2: checks approvesel, approve
- justification: checks permit, recover, nonerc1271, approve
- action: checks approve
- whose (users): checks permit, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] name: the token's symbol on chain is DEED
    {"call": "0x2fbc97054295b399e3332167682a06ff710efee5", "fn": "symbol()(string)", "is": "DEED"}
    found: DEED
- [ok] permit: the token has an EIP-2612 permit function
    {"selector": "0x2fbc97054295b399e3332167682a06ff710efee5", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] typehash: the code hashes the EIP-2612 Permit typehash
    {"bytecode": "0x2fbc97054295b399e3332167682a06ff710efee5", "has": "6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 3,265 bytes
- [ok] recover: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0x2fbc97054295b399e3332167682a06ff710efee5", "has": "82805260015afa"}
    found: present in 3,265 bytes
- [ok] invalidsigner: permit compares the recovered address with the owner argument and reverts ERC2612InvalidSigner when they differ, else approves
    {"bytecode": "0x2fbc97054295b399e3332167682a06ff710efee5", "has": "1684810361030a57506103089350610ab6565b005b84906325c0072360e11b"}
    found: present in 3,265 bytes
- [ok] nonerc1271: the code never asks a signer through ERC-1271
    {"selector": "0x2fbc97054295b399e3332167682a06ff710efee5", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] approvesel: the token has an approve function
    {"selector": "0x2fbc97054295b399e3332167682a06ff710efee5", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] approve: approve calls the same internal approve with msg.sender as owner, no signature
    {"bytecode": "0x2fbc97054295b399e3332167682a06ff710efee5", "has": "6106f26107c2565b6024359033610ab6"}
    found: present in 3,265 bytes
