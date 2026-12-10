# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Exchange makers whose accounts take real code must post orders with order()

Contract: unnamed 0xbd97ca9c41dc217414ed5433572601278749dee5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code)

Why this severity: Breaks only if a maker moves to real code; order() still places orders and withdraw pays ETH with all gas.

What happens: This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA. A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it. Traders take ETH out with withdraw, which forwards all gas.

What the team can do: Tell makers whose accounts will take real code to place orders with order() instead of signing them off chain.

Evidence:
- The [code](https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code) fills an order its maker stored, or whose signed hash recovers to the maker; order() stores one with no signature.
- The [exchange](https://etherscan.io/address/0xbd97ca9c41dc217414ed5433572601278749dee5#code) holds 0.001 ETH; a trader takes its own ETH out with withdraw, with no signature and all gas.

# Sentences of What happens

- what-1: This exchange fills a maker's order when the maker stored it with order() or signed it with ECDSA.  (checks: trade-or, ecall, order-store)
- what-2: A maker whose account takes real code loses the signed route only; an EIP-7702 delegation keeps it.  (checks: trade-or, ecall, eip)
- what-3: Traders take ETH out with withdraw, which forwards all gas.  (checks: withdraw-gas, withdraw-call)

# Other parts and their checks

- evidence-1: checks trade-or, ecall, order-store, order-sel, order-call
- evidence-2: checks eth, withdraw-gas, withdraw-call
- justification: checks trade-or, ecall, order-store, withdraw-gas
- action: checks order-store, order-call
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] trade-or: trade skips the signature check when orders[user][hash] is set, else recovers the signed-message hash
    {"bytecode": "0xbd97ca9c41dc217414ed5433572601278749dee5", "has": "60009054906101000a900460ff1680610ecd57508573ffffffffffffffffffffffffffffffffffffffff1660018260405180807f19457468657265756d205369676e6564204d6573736167653a0a333200000000"}
    found: present in 15,908 bytes
- [ok] ecall: the ecrecover call gets all remaining gas and its result is compared with the maker
    {"bytecode": "0xbd97ca9c41dc217414ed5433572601278749dee5", "has": "6000865af1158015610eab573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16145b8015"}
    found: present in 15,908 bytes
- [ok] order-store: order sets orders[msg.sender][hash] (slot 7) to true with no signature
    {"bytecode": "0xbd97ca9c41dc217414ed5433572601278749dee5", "has": "6001600760003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000206000836000191660001916815260200190815260200160002060006101000a81548160ff0219169083151502179055"}
    found: present in 15,908 bytes
- [ok] order-sel: the code has order(address,uint256,address,uint256,uint256,uint256)
    {"selector": "0xbd97ca9c41dc217414ed5433572601278749dee5", "fn": "order(address,uint256,address,uint256,uint256,uint256)"}
    found: 0x0b927666 present
- [ok] order-call: a plain address can post an order with order()
    {"call": "0xbd97ca9c41dc217414ed5433572601278749dee5", "data": "0x0b927666000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 0x
- [ok] withdraw-gas: withdraw pays msg.sender with a call that forwards all gas and reverts if it fails
    {"bytecode": "0xbd97ca9c41dc217414ed5433572601278749dee5", "has": "3373ffffffffffffffffffffffffffffffffffffffff168160405160006040518083038185875af19250505015156119b757600080fd5b"}
    found: present in 15,908 bytes
- [ok] withdraw-call: a plain address calling withdraw succeeds: no signature is asked
    {"call": "0xbd97ca9c41dc217414ed5433572601278749dee5", "data": "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 0x
- [ok] eth: the exchange holds 0.001 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xbd97ca9c41dc217414ed5433572601278749dee5"], "is": "1000000000000000"}
    found: 1000000000000000
- [ok] admin: the admin is the zero address, so no admin function can be called
    {"call": "0xbd97ca9c41dc217414ed5433572601278749dee5", "fn": "admin()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-1271: the ERC-1271 selector is not in the code
    {"bytecode": "0xbd97ca9c41dc217414ed5433572601278749dee5", "has": "1626ba7e", "absent": true}
    found: absent in 15,908 bytes
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
