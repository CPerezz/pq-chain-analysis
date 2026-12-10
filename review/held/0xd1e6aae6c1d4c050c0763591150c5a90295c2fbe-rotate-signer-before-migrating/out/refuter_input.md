# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ether price feed stops updating if its oracles move to real code

Contract: ValueETHUSD 0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe · deployed by USDD: Deployer 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 22 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe#code)

Why this severity: Breaks only if oracle accounts move to real code; the change alone breaks nothing.

What happens: This ETH/USD price feed takes a new price only with seven ECDSA-signed prices from seven different oracles in its set. An oracle whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its last price is about 14 days old, past its one-day validity.

What the team can do: (left empty)

Evidence:
- The [verified source](https://etherscan.io/address/0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe#code) recovers each price signature with ecrecover and requires the signer to be an authorized oracle.
- Its [last price update](https://etherscan.io/tx/0xfdaf786b18a05217a1c2c0e3fda2f2a95d61d4fd861155e24807c2e8deb54acc) carried seven oracle signatures and succeeded.

# Sentences of What happens

- what-1: This ETH/USD price feed takes a new price only with seven ECDSA-signed prices from seven different oracles in its set.  (checks: bar, bar-check, ecdsa, orcl-check, bloom)
- what-2: An oracle whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, orcl-check)
- what-3: Its last price is about 14 days old, past its one-day validity.  (checks: age, ttl, now)

# Other parts and their checks

- evidence-1: checks ecdsa, orcl-check
- evidence-2: checks poke-tx, bar, sig1, sig2, sig3
- justification: checks ecdsa, orcl-check, poke-tx
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": "deployed by USDD: Deployer 1"}

# The author's checks, as run

- [ok] ecdsa: the price signature is recovered with ecrecover
    {"source": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "file": "src/osm/values.sol", "line": 13, "has": "return ecrecover("}
    found: src/osm/values.sol lines 13-13: return ecrecover(
- [ok] orcl-check: the recovered address must be an authorized oracle or poke reverts
    {"source": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "file": "src/osm/oracles/BaseValue.sol", "lines": [104, 106], "has": "require(orcl[signer] == 1, \"BaseValue/invalid-oracle\");"}
    found: src/osm/oracles/BaseValue.sol lines 104-106: address signer = recover(val_[i], age_[i], v[i], r[i], s[i]); // Check that signer is an oracle require(orcl[signer] == 
- [ok] bar-check: poke needs exactly bar signed prices
    {"source": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "file": "src/osm/oracles/BaseValue.sol", "line": 96, "has": "require(val_.length == bar, \"BaseValue/bar-too-low\");"}
    found: src/osm/oracles/BaseValue.sol lines 96-96: require(val_.length == bar, "BaseValue/bar-too-low");
- [ok] bloom: each signed price must come from a different oracle
    {"source": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "file": "src/osm/oracles/BaseValue.sol", "line": 114, "has": "require((bloom >> sl) % 2 == 0, \"BaseValue/oracle-already-signed\");"}
    found: src/osm/oracles/BaseValue.sol lines 114-114: require((bloom >> sl) % 2 == 0, "BaseValue/oracle-already-signed");
- [ok] bar: the quorum is seven signed prices
    {"call": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "fn": "bar()(uint256)", "is": "7"}
    found: 7
- [ok] age: the time of the last price update
    {"call": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "fn": "age()(uint32)", "is": "1793780387"}
    found: 1793780387
- [ok] ttl: a price is valid for one day
    {"call": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "fn": "ttl()(uint256)", "is": "86400"}
    found: 86400
- [ok] now: the block time, 1,189,092 seconds (about 14 days) after the last update
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": "1794969479"}
    found: 1794969479
- [ok] poke-tx: the last price update to this address succeeded
    {"tx": "0xfdaf786b18a05217a1c2c0e3fda2f2a95d61d4fd861155e24807c2e8deb54acc", "to": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "ok": true}
    found: block 26,340,210, to 0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe, succeeded
- [ok] sig1: an oracle recovered in the last update is in the set
    {"call": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "fn": "orcl(address)(uint256)", "args": ["0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8"], "is": "1"}
    found: 1
- [ok] sig2: an oracle recovered in the last update is in the set
    {"call": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "fn": "orcl(address)(uint256)", "args": ["0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a"], "is": "1"}
    found: 1
- [ok] sig3: an oracle recovered in the last update is in the set
    {"call": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "fn": "orcl(address)(uint256)", "args": ["0xb9b4357f9d788a3e9bf27165884b5cd558e0598a"], "is": "1"}
    found: 1
- [ok] sig1-code: that oracle has no code at the block
    {"code": "0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8", "is": "empty"}
    found: empty, 0 bytes
- [ok] rotate: lift and drop, callable by a ward, add and remove oracle keys
    {"source": "0xd1e6aae6c1d4c050c0763591150c5a90295c2fbe", "file": "src/osm/oracles/BaseValue.sol", "lines": [124, 141], "has": "function drop(address[] calldata a) external auth {"}
    found: src/osm/oracles/BaseValue.sol lines 124-141: function lift(address[] calldata a) external auth { for (uint i = 0; i < a.length; i++) { require(a[i] != address(0), "B
