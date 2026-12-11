# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Vote-escrowed UB holders whose accounts take real code lose signed delegation

Contract: unnamed 0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 26 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353#code)

Why this severity: Only a way of signing is lost: a holder with real code can still delegate votes by a direct call.

What happens: This upgradeable voting token lets a holder delegate votes by an ECDSA signature or by calling delegate directly; the signed path has no pause. Under EIP-8151 a holder whose account takes real code loses the signed form only; an EIP-7702 delegation keeps working.

What the team can do: Tell holders whose accounts will take real code to delegate their votes with delegate, since delegateBySig stops working for them.

Evidence:
- The [implementation's code](https://etherscan.io/address/0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91#code) makes the address recovered in delegateBySig the delegator and asks no ERC-1271; delegate uses the caller.

# Sentences of What happens

- what-1: This upgradeable voting token lets a holder delegate votes by an ECDSA signature or by calling delegate directly; the signed path has no pause.  (checks: name, impl, sel-dbs, sel-delegate, typehash, no-pause)
- what-2: Under EIP-8151 a holder whose account takes real code loses the signed form only; an EIP-7702 delegation keeps working.  (checks: recover, sig-path, direct, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks sel-dbs, typehash, recover, sig-path, direct, no-1271
- justification: checks sig-path, direct, recover, no-permit
- action: checks direct, sel-delegate, sel-dbs
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] impl: the proxy runs implementation 0xe5bd4b88
    {"storage": "0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91"}
    found: 0x000000000000000000000000e5bd4b8802ce25c696537c5af7b92d150dbf4a91
- [ok] name: the token's name read through the proxy, which is initialised
    {"call": "0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353", "fn": "name()(string)", "is": "Vote-escrowed UB"}
    found: Vote-escrowed UB
- [ok] sel-dbs: the implementation has delegateBySig
    {"selector": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "fn": "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xc3cda520 present
- [ok] sel-delegate: the implementation has a direct delegate function
    {"selector": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "fn": "delegate(address)"}
    found: 0x5c19a95c present
- [ok] typehash: the code pushes the Delegation(address delegatee,uint256 nonce,uint256 expiry) typehash used by delegateBySig
    {"bytecode": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "has": "7fe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf"}
    found: present in 19,616 bytes
- [ok] recover: the code calls the ecrecover precompile (address 1) forwarding all gas
    {"bytecode": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "has": "60015afa"}
    found: present in 19,616 bytes
- [ok] sig-path: after recovering and consuming the signer's nonce, delegateBySig jumps to the shared _delegate routine at 0x3931 with the recovered signer
    {"bytecode": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "has": "5b61393156"}
    found: present in 19,616 bytes
- [ok] direct: delegate(address) calls the same _delegate routine at 0x3931 with the caller as delegator
    {"bytecode": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "has": "5b3361393156"}
    found: present in 19,616 bytes
- [ok] no-1271: no ERC-1271 call for signers with code
    {"selector": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: no legacy ERC-1271 call either
    {"selector": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] no-pause: the implementation has no pause flag
    {"selector": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "fn": "paused()", "absent": true}
    found: 0x5c975abb absent
- [ok] no-permit: the token has no permit
    {"selector": "0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "absent": true}
    found: 0xd505accf absent
