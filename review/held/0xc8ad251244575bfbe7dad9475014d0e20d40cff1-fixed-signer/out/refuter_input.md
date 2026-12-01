# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Minimal relayer wallet locks its funds once its one fixed key gets real code

Contract: unnamed 0xc8ad251244575bfbe7dad9475014d0e20d40cff1 · deployed by Ethane.app: Relayer 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $111, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x71790ba2157000c44aaa95e9ec7807c409d6a0766daacec656bacad2f8703668.sol)

Why this severity: Works until the key moves to real code; the key cannot be replaced and every payout still needs its ECDSA signature.

What happens: This clone delegatecalls a shared implementation that checks an ECDSA signature against one key packed in its own storage, then calls out with value. A direct call from the key still needs that signature, only skipping the deadline; with real code no signature recovers, so no one can pay out.

What the team can do: Holder of key 0xadc9…5bb5: sweep this clone's funds while the key is still a plain EOA.

Evidence:
- [The clone](https://etherscan.io/address/0xc8ad251244575bfbe7dad9475014d0e20d40cff1#code) delegatecalls 0x938097d8…5d83, whose only STATICCALL is the ecrecover precompile forwarding all gas.
- [The key](https://etherscan.io/address/0xadc961647d940c4c49ac25c8aae3b026fa055bb5) is packed with nonce 2 in storage, holds no code, and has sent 2 transactions.

# Sentences of What happens

- what-1: This clone delegatecalls a shared implementation that checks an ECDSA signature against one key packed in its own storage, then calls out with value.  (checks: delegatecall, keyslot)
- what-2: A direct call from the key still needs that signature, only skipping the deadline; with real code no signature recovers, so no one can pay out.  (checks: callerskip, ecrec, nosetter)

# Other parts and their checks

- evidence-1: checks delegatecall, ecrec
- evidence-2: checks keyslot, keycode, keynonce, bal
- justification: checks delegatecall, ecrec, keyslot, nosetter
- action: checks keyslot, keycode
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode
- facts the author states beside the tool's: {"label": "deployed by Ethane.app: Relayer 1"}

# The author's checks, as run

- [ok] delegatecall: the clone's execute selector delegatecalls the fixed implementation address
    {"bytecode": "0xc8ad251244575bfbe7dad9475014d0e20d40cff1", "has": "60405180910390f35b5f73938097d831678e93f3a1"}
    found: present in 614 bytes
- [ok] dispatch: the implementation answers only two selectors (0x29451959, 0x96fc3511); no setter
    {"bytecode": "0x938097d831678e93f3a1608b74d08b5a434e5d83", "has": "405260043610610028575f3560e01c806329"}
    found: present in 4,496 bytes
- [ok] keyslot: the packed slot holds key 0xadc9…5bb5 and nonce 2
    {"storage": "0xc8ad251244575bfbe7dad9475014d0e20d40cff1", "slot": "0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5", "is": "0x000000000000000000000000adc961647d940c4c49ac25c8aae3b026fa055bb5000000000000000000000002"}
    found: 0xadc961647d940c4c49ac25c8aae3b026fa055bb5000000000000000000000002
- [ok] keycode: the key has no code at the block
    {"code": "0xadc961647d940c4c49ac25c8aae3b026fa055bb5", "is": "empty"}
    found: empty, 0 bytes
- [ok] keynonce: the key has sent 2 transactions
    {"nonce": "0xadc961647d940c4c49ac25c8aae3b026fa055bb5", "is": 2}
    found: 2
- [ok] callerskip: CALLER is compared with the packed key's top 160 bits and, if equal, jumps past the deadline check that otherwise follows
    {"bytecode": "0x938097d831678e93f3a1608b74d08b5a434e5d83", "has": "33606082901c1461061757834211"}
    found: present in 4,496 bytes
- [ok] ecrec: the recovery is a STATICCALL forwarding all remaining gas, reached regardless of which branch was taken
    {"bytecode": "0x938097d831678e93f3a1608b74d08b5a434e5d83", "has": "2081039080840390855afa15"}
    found: present in 4,496 bytes
- [ok] nosetter: no function in the two-selector dispatcher replaces the key
    {"selector": "0x938097d831678e93f3a1608b74d08b5a434e5d83", "fn": "setSigner(address)", "absent": true}
    found: 0x6c19e783 absent
- [ok] bal: the clone holds 0.014 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc8ad251244575bfbe7dad9475014d0e20d40cff1"], "is": "14000000000000000"}
    found: 14000000000000000
