# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Custody vault signer is fixed and must not move to real code

Contract: unnamed 0x5978c6153a06b141cd0935569f600a83eb44aeaa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $737,808, users' funds
Activity: 354 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x18cbb504c557338d7044846202cec2f57992feffdd06396451bfcf6693a6a51e.sol)

Why this severity: Breaks only if the signer moves its account to real code; the trusted address is fixed.

What happens: This vault releases ETH and tokens when one signature recovers to the signer address it stores. If that key's account takes real code, withdrawals stop; an EIP-7702 delegation keeps working.

What the team can do: Move the funds to a vault with a replaceable signer before the signer key 0x1620e292… moves its account to real code.

Evidence:
- [Runtime code](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code) compares the recovered address with storage slot 0x0b, which holds 0x1620e292…

# Sentences of What happens

- what-1: This vault releases ETH and tokens when one signature recovers to the signer address it stores.  (checks: signer-slot, signer-compare, balance)
- what-2: If that key's account takes real code, withdrawals stop; an EIP-7702 delegation keeps working.  (checks: signer-compare, allgas)

# Other parts and their checks

- evidence-1: checks signer-compare, signer-slot
- justification: checks signer-slot, signer-compare, owner-imm
- action: checks signer-slot, signer-eoa, signer-nonce
- whose (users): checks userid
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] signer-slot: the stored withdrawal signer is 0x1620e292…
    {"storage": "0x5978c6153a06b141cd0935569f600a83eb44aeaa", "slot": "0xb", "is": "0x0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb"}
    found: 0x0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb
- [ok] signer-compare: the recovered address is compared for equality with the address in slot 0x0b
    {"bytecode": "0x5978c6153a06b141cd0935569f600a83eb44aeaa", "has": "600b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 11,183 bytes
- [ok] allgas: the precompile is called with all remaining gas
    {"bytecode": "0x5978c6153a06b141cd0935569f600a83eb44aeaa", "has": "0390855afa"}
    found: present in 11,183 bytes
- [ok] signer-eoa: the signer has no code at the block
    {"code": "0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer has never sent a transaction; it only signs
    {"nonce": "0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb", "is": 0}
    found: 0
- [ok] owner-imm: the owner checked by pause, unpause and the public-key setter is a constant in the code
    {"bytecode": "0x5978c6153a06b141cd0935569f600a83eb44aeaa", "has": "7f00000000000000000000000096996f233c8449246c1f744d34f3e323bc5d87f3"}
    found: present in 11,183 bytes
- [ok] userid: deposits carry a user ID ("User ID must be greater than 0"): the vault holds its users' deposits
    {"bytecode": "0x5978c6153a06b141cd0935569f600a83eb44aeaa", "has": "55736572204944206d7573742062652067726561746572207468616e2030"}
    found: present in 11,183 bytes
- [ok] balance: the vault holds about 381.58 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5978c6153a06b141cd0935569f600a83eb44aeaa"], "is": "381578451809999999858"}
    found: 381578451809999999858
