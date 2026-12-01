# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Exchange makers whose accounts take real code can no longer have orders filled

Contract: unnamed 0xc6b330df38d6ef288c953f1f2835723531073ce2
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $30,383, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3a26fe92df7726ea77e975a4a2c067bce9e032e6e2d3708e0ae284c500699da9.sol)

Why this severity: Breaks only if a maker moves its own account to real code; funds still leave by withdrawal.

What happens: This exchange fills an order only when a recovered address matches the maker and the order has not expired. order() only logs and stores nothing, so a maker with real code has no other way to place one. Withdrawals forward nearly all gas, so funds still leave.

What the team can do: Tell makers that orders signed by an account with real code will not fill; an EIP-7702 delegation keeps working.

Evidence:
- The [runtime code](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) masks a call's return value as an address, compares it with EQ, then checks the order's expiry, the recover-and-match shape of EtherDelta's trade.
- [order()](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) (selector 0x93f0bb51) emits an Order event built from the caller and stores nothing.
- [withdraw](https://etherscan.io/address/0xc6b330df38d6ef288c953f1f2835723531073ce2#code) (selector 0x2e1a7d4d) debits the caller's balance and forwards gas minus a fixed 0x8502, not a 2,300-gas stipend.

# Sentences of What happens

- what-1: This exchange fills an order only when a recovered address matches the maker and the order has not expired.  (checks: rec)
- what-2: order() only logs and stores nothing, so a maker with real code has no other way to place one.  (checks: order-body, sel-order)
- what-3: Withdrawals forward nearly all gas, so funds still leave.  (checks: ethout)

# Other parts and their checks

- evidence-1: checks rec, sel-trade
- evidence-2: checks order-body, sel-order
- evidence-3: checks ethout
- justification: checks rec, ethout
- action: checks rec, sel-trade
- whose (users): checks sel-deposit, ethout
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] rec: a CALL's return value is masked as an address, EQ-compared, then block.number is checked against an expiry
    {"bytecode": "0xc6b330df38d6ef288c953f1f2835723531073ce2", "has": "1561000257505060405151600160a060020a03161480156103c1575089431115"}
    found: present in 3,273 bytes
- [ok] ethout: withdraw debits the caller's balance and pays it with a call forwarding gas minus a fixed constant, not a 2,300-gas stipend
    {"bytecode": "0xc6b330df38d6ef288c953f1f2835723531073ce2", "has": "60205260408082208054859003905551839181818185876185025a03f1"}
    found: present in 3,273 bytes
- [ok] sel-trade: the code has the real EtherDelta trade function selector
    {"selector": "0xc6b330df38d6ef288c953f1f2835723531073ce2", "fn": "trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)"}
    found: 0x0a19b14a present
- [ok] sel-order: the code has an order function taking a signature
    {"selector": "0xc6b330df38d6ef288c953f1f2835723531073ce2", "fn": "order(address,uint256,address,uint256,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0x93f0bb51 present
- [ok] sel-deposit: the ETH held comes from traders' deposits
    {"selector": "0xc6b330df38d6ef288c953f1f2835723531073ce2", "fn": "deposit()"}
    found: 0xd0e30db0 present
- [ok] order-body: order()'s body logs the order with CALLER and returns, with no SSTORE
    {"bytecode": "0xc6b330df38d6ef288c953f1f2835723531073ce2", "has": "5b60408051600160a060020a038b81168252602082018b905289811682840152606082018990526080820188905260a08201879052331660c082015260ff851660e08201526101008101849052610120810183905290517f91daf02b6d1454acd74c097a67e389a9d9371da3ff51366947022dc36748ce4d918190036101400190a1505050505050505050565b"}
    found: present in 3,273 bytes
