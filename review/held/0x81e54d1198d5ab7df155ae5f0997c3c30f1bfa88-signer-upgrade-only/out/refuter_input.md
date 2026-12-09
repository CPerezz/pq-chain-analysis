# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Proxy signers must be replaced by upgrade before moving to real code

Contract: unnamed 0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code)

Why this severity: Works until a signer moves to real code; only an upgrade the signers approve replaces a signer.

What happens: This proxy runs a call only when ECDSA signatures recover to addresses in its stored signer set. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The set changes only by an upgrade, which itself needs the signers.

What the team can do: Approve an upgrade that replaces any signer before that signer moves its account to real code.

Evidence:
- The [proxy's bytecode](https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code) calls the ECDSA precompile and checks the result against a stored signer mapping.
- Its [upgrade functions](https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code) accept only calls from the proxy itself.

# Sentences of What happens

- what-1: This proxy runs a call only when ECDSA signatures recover to addresses in its stored signer set.  (checks: recover, signerset, execsel)
- what-2: A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The set changes only by an upgrade, which itself needs the signers.  (checks: recover, selfonly, upgsel, noslot)

# Other parts and their checks

- evidence-1: checks recover, signerset
- evidence-2: checks upgsel, selfonly
- justification: checks recover, signerset, selfonly, noslot
- action: checks execsel, upgsel, selfonly
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] recover: the proxy calls precompile 0x01 (ecrecover) with all remaining gas
    {"bytecode": "0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88", "has": "600060018d86868660405160008152602001604052604051610c569493929190611b04565b6020604051602081039080840390855afa"}
    found: present in 7,451 bytes
- [ok] signerset: the proxy reads the recovered address in a mapping at a fixed hashed slot
    {"bytecode": "0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88", "has": "7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e"}
    found: present in 7,451 bytes
- [ok] execsel: the proxy has a signed execute function
    {"selector": "0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88", "fn": "execute(address,bytes,bytes)"}
    found: 0xd4fa4534 present
- [ok] upgsel: the proxy has an upgrade function
    {"selector": "0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88", "fn": "upgradeTo(address)"}
    found: 0x3659cfe6 present
- [ok] selfonly: upgrades revert with 'Only callable from within contract' unless the proxy calls itself
    {"bytecode": "0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88", "has": "4f6e6c792063616c6c61626c652066726f6d2077697468696e20636f6e747261"}
    found: present in 7,451 bytes
- [ok] noslot: the implementation does not touch the proxy's signer mapping
    {"bytecode": "0xb577741cec5b1dfe85561abc0a4f82d224091db0", "has": "7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e", "absent": true}
    found: absent in 22,745 bytes
