# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bitcoin price oracle stops updating if its keys move to real code

Contract: ValueWBTCUSD 0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a · deployed by USDD: Deployer 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code)

Why this severity: Breaks only if an oracle key's account takes real code; the admin can replace that key first.

What happens: This WBTC/USD oracle takes a new price only when 5 keys of its oracle set sign it with ECDSA. An oracle key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It was last updated on 2026-06-05, so its price is stale.

What the team can do: Replace an oracle key with drop and lift before that key's account moves to real code.

Evidence:
- [poke](https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code) recovers each signed price with ecrecover, requires its signer in the oracle set, and takes exactly bar (5) prices.
- [lift and drop](https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code) let a ward replace oracle keys; the pause proxy 0x045a1b4c is a ward.
- [A Safe transaction through the pause](https://etherscan.io/tx/0x338b11659239c4b27f27f96e96c2cd090640cc7bc70876b9cd1888d4cf4db7e8) changed this oracle's ttl in September 2026.

# Sentences of What happens

- what-1: This WBTC/USD oracle takes a new price only when 5 keys of its oracle set sign it with ECDSA.  (checks: ecdsa, orcl, barlen, bar, onlypoke)
- what-2: An oracle key whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, orcl)
- what-3: It was last updated on 2026-06-05, so its price is stale.  (checks: age, ttl, peek)

# Other parts and their checks

- evidence-1: checks ecdsa, orcl, barlen, bar
- evidence-2: checks lift, drop, ward, proxyowner
- evidence-3: checks settl
- justification: checks ecdsa, orcl, lift, drop, ward
- action: checks lift, drop, ward
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": "deployed by USDD: Deployer 1"}

# The author's checks, as run

- [ok] ecdsa: each price message is recovered with ecrecover over the value, age and WBTCUSD
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "lines": [191, 195], "has": "return ecrecover("}
    found: src/osm/ValueWBTCUSD.sol lines 191-195: function recover(uint256 val_, uint256 age_, uint8 v, bytes32 r, bytes32 s) internal pure override returns (address) { r
- [ok] orcl: the recovered address must be in the stored oracle set
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "lines": [106, 108], "has": "require(orcl[signer] == 1, \"BaseValue/invalid-oracle\");"}
    found: src/osm/ValueWBTCUSD.sol lines 106-108: address signer = recover(val_[i], age_[i], v[i], r[i], s[i]); // Check that signer is an oracle require(orcl[signer] == 
- [ok] barlen: poke takes exactly bar signed prices
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "line": 98, "has": "require(val_.length == bar, \"BaseValue/bar-too-low\");"}
    found: src/osm/ValueWBTCUSD.sol lines 98-98: require(val_.length == bar, "BaseValue/bar-too-low");
- [ok] bar: bar is 5 at the block
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "bar()(uint256)", "is": "5"}
    found: 5
- [ok] onlypoke: poke is where the price is written; no other function sets val
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "lines": [120, 121], "has": "val = uint128(val_[val_.length >> 1]);"}
    found: src/osm/ValueWBTCUSD.sol lines 120-121: val = uint128(val_[val_.length >> 1]); age = uint32(block.timestamp);
- [ok] lift: an authorized ward adds oracle keys
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "lines": [126, 135], "has": "function lift(address[] calldata a) external auth {"}
    found: src/osm/ValueWBTCUSD.sol lines 126-135: function lift(address[] calldata a) external auth { for (uint i = 0; i < a.length; i++) { require(a[i] != address(0), "B
- [ok] drop: an authorized ward removes oracle keys
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "lines": [137, 143], "has": "function drop(address[] calldata a) external auth {"}
    found: src/osm/ValueWBTCUSD.sol lines 137-143: function drop(address[] calldata a) external auth { for (uint i = 0; i < a.length; i++) { orcl[a[i]] = 0; slot[uint8(uin
- [ok] ward: the pause proxy 0x045a1b4c is a ward of this oracle
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "wards(address)(uint256)", "args": ["0x045a1b4cc48483f55e2d266a601b683ed95aaa3c"], "is": "1"}
    found: 1
- [ok] proxyowner: the pause 0xdfb2d51f owns the pause proxy
    {"call": "0x045a1b4cc48483f55e2d266a601b683ed95aaa3c", "fn": "owner()(address)", "is": "0xdfb2d51f02738a96b13bead58efc91447bfb8af8"}
    found: 0xdfb2d51f02738a96b13bead58efc91447bfb8af8
- [ok] settl: a Safe transaction through the pause set this oracle's ttl on 2026-09-29, so the admin path is in use
    {"tx": "0x338b11659239c4b27f27f96e96c2cd090640cc7bc70876b9cd1888d4cf4db7e8", "to": "0x532af15add2ea5f092116a08e4ce6e4245be61f9", "ok": true}
    found: block 26,080,666, to 0x532af15add2ea5f092116a08e4ce6e4245be61f9, succeeded
- [ok] ttl: a price counts as fresh for 86,401 seconds
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "ttl()(uint256)", "is": "86401"}
    found: 86401
- [ok] age: the last poke was at 1780696727, 2026-06-05
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "age()(uint32)", "is": "1780696727"}
    found: 1780696727
- [ok] peek: peek reports the price as invalid once it is older than ttl
    {"source": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "file": "src/osm/ValueWBTCUSD.sol", "line": 84, "has": "block.timestamp - age <= ttl"}
    found: src/osm/ValueWBTCUSD.sol lines 84-84: return (bytes32(uint256(val)), val > 0 && block.timestamp - age <= ttl);
- [ok] eth: the oracle holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a"], "is": "0"}
    found: 0
- [ok] slot15: oracle key 0x0F0C5274F9a275Df809B346B2Dcdbf5Dabfb98d2 is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["15"], "is": "0x0f0c5274f9a275df809b346b2dcdbf5dabfb98d2"}
    found: 0x0f0c5274f9a275df809b346b2dcdbf5dabfb98d2
- [ok] code15: oracle key 0x0F0C5274F9a275Df809B346B2Dcdbf5Dabfb98d2 has no code
    {"code": "0x0f0c5274f9a275df809b346b2dcdbf5dabfb98d2", "is": "empty"}
    found: empty, 0 bytes
- [ok] slot16: oracle key 0x100b7f2907629068a1C889cCF3F91a523E976081 is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["16"], "is": "0x100b7f2907629068a1c889ccf3f91a523e976081"}
    found: 0x100b7f2907629068a1c889ccf3f91a523e976081
- [ok] code16: oracle key 0x100b7f2907629068a1C889cCF3F91a523E976081 has no code
    {"code": "0x100b7f2907629068a1c889ccf3f91a523e976081", "is": "empty"}
    found: empty, 0 bytes
- [ok] slot50: oracle key 0x32ae10DbD2A1E26F2adc1dDa1bee2CC7319a578A is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["50"], "is": "0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a"}
    found: 0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a
- [ok] code50: oracle key 0x32ae10DbD2A1E26F2adc1dDa1bee2CC7319a578A has no code
    {"code": "0x32ae10dbd2a1e26f2adc1dda1bee2cc7319a578a", "is": "empty"}
    found: empty, 0 bytes
- [ok] slot59: oracle key 0x3b02137c1051904a30542C12806dE6B6E09407f7 is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["59"], "is": "0x3b02137c1051904a30542c12806de6b6e09407f7"}
    found: 0x3b02137c1051904a30542c12806de6b6e09407f7
- [ok] code59: oracle key 0x3b02137c1051904a30542C12806dE6B6E09407f7 has no code
    {"code": "0x3b02137c1051904a30542c12806de6b6e09407f7", "is": "empty"}
    found: empty, 0 bytes
- [ok] slot69: oracle key 0x453B22245b057Ea8AF2aD610121c9b16Be9D4589 is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["69"], "is": "0x453b22245b057ea8af2ad610121c9b16be9d4589"}
    found: 0x453b22245b057ea8af2ad610121c9b16be9d4589
- [ok] code69: oracle key 0x453B22245b057Ea8AF2aD610121c9b16Be9D4589 has no code
    {"code": "0x453b22245b057ea8af2ad610121c9b16be9d4589", "is": "empty"}
    found: empty, 0 bytes
- [ok] slot170: oracle key 0xAA983c5b6A8b9D89A06EADB98f59459CFd5c94c8 is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["170"], "is": "0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8"}
    found: 0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8
- [ok] code170: oracle key 0xAA983c5b6A8b9D89A06EADB98f59459CFd5c94c8 has no code
    {"code": "0xaa983c5b6a8b9d89a06eadb98f59459cfd5c94c8", "is": "empty"}
    found: empty, 0 bytes
- [ok] slot185: oracle key 0xb9B4357F9D788a3E9Bf27165884B5cd558E0598A is in the set
    {"call": "0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a", "fn": "slot(uint8)(address)", "args": ["185"], "is": "0xb9b4357f9d788a3e9bf27165884b5cd558e0598a"}
    found: 0xb9b4357f9d788a3e9bf27165884b5cd558e0598a
- [ok] code185: oracle key 0xb9B4357F9D788a3E9Bf27165884B5cd558E0598A has no code
    {"code": "0xb9b4357f9d788a3e9bf27165884b5cd558e0598a", "is": "empty"}
    found: empty, 0 bytes
