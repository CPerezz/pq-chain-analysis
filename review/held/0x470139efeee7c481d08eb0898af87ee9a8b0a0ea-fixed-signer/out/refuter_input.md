# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RedStone oracle must rotate a signer before it takes real code

Contract: RedStonePullOracle 0x470139efeee7c481d08eb0898af87ee9a8b0a0ea · project tokemak
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 107 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code)

Why this severity: Breaks only once signers take real code; the manager can replace them first.

What happens: This adapter sets Tokemak's custom oracle prices from RedStone packages signed with ECDSA by at least 3 of its 5 stored signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Once three of the five take real code, price updates fail.

What the team can do: Before a RedStone signer moves its account to real code, have the oracle manager replace it with registerAuthorizedSigners.

Evidence:
- [getAuthorisedSignerIndex](https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code) rejects any recovered address not in the stored list; registerAuthorizedSigners replaces the list for the oracle manager.

# Sentences of What happens

- what-1: This adapter sets Tokemak's custom oracle prices from RedStone packages signed with ECDSA by at least 3 of its 5 stored signers.  (checks: rec, idx, signers, thr, set)
- what-2: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Once three of the five take real code, price updates fail.  (checks: rec, idx, thr, signers, s0, s1, s2, s3, s4)

# Other parts and their checks

- evidence-1: checks idx, rotate
- justification: checks rec, idx, rotate, mgr, mgrnonce
- action: checks rotate, mgr, mgrnonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "tokemak"}

# The author's checks, as run

- [ok] rec: each package signer is recovered with ECDSA
    {"source": "0x470139efeee7c481d08eb0898af87ee9a8b0a0ea", "file": "lib/redstone-evm-connector/packages/evm-connector/contracts/libs/SignatureLib.sol", "line": 25, "has": "return ecrecover(signedHash, v, r, s);"}
    found: lib/redstone-evm-connector/packages/evm-connector/contracts/libs/SignatureLib.sol lines 25-25: return ecrecover(signedHash, v, r, s);
- [ok] idx: a recovered address outside the stored list is rejected
    {"source": "0x470139efeee7c481d08eb0898af87ee9a8b0a0ea", "file": "src/oracles/providers/RedStonePullOracle.sol", "lines": [192, 194], "has": "revert SignerNotAuthorised(signerAddress);"}
    found: src/oracles/providers/RedStonePullOracle.sol lines 192-194: uint8 signerIndex = signerAddressToIndex[signerAddress]; if (signerIndex == 0) { revert SignerNotAuthorised(signerAddres
- [ok] rotate: the oracle manager replaces the signer list
    {"source": "0x470139efeee7c481d08eb0898af87ee9a8b0a0ea", "file": "src/oracles/providers/RedStonePullOracle.sol", "lines": [173, 183], "has": "public hasRole(Roles.ORACLE_MANAGER)"}
    found: src/oracles/providers/RedStonePullOracle.sol lines 173-183: function registerAuthorizedSigners( address[] memory signerAddresses ) public hasRole(Roles.ORACLE_MANAGER) { // Clear t
- [ok] set: the prices go to the custom oracle
    {"source": "0x470139efeee7c481d08eb0898af87ee9a8b0a0ea", "file": "src/oracles/providers/RedStonePullOracle.sol", "line": 131, "has": "customOracle.setPrices(baseTokens, values, queriedTimestamps, denominations);"}
    found: src/oracles/providers/RedStonePullOracle.sol lines 131-131: customOracle.setPrices(baseTokens, values, queriedTimestamps, denominations);
- [ok] thr: three distinct signers are required
    {"call": "0x470139efeee7c481d08eb0898af87ee9a8b0a0ea", "fn": "getUniqueSignersThreshold()(uint8)", "is": "3"}
    found: 3
- [ok] signers: five stored signers
    {"call": "0x470139efeee7c481d08eb0898af87ee9a8b0a0ea", "fn": "authorizedSigners()(address[])", "is": ["0x8bb8f32df04c8b654987daaed53d6b6091e3b774", "0xdeb22f54738d54976c4c0fe5ce6d408e40d88499", "0x51ce04be4b3e32572c4ec9135221d0691ba7d202", "0xdd682daec5a90dd295d14da4b0bec9281017b5be", "0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de"]}
    found: ('0x8bb8f32df04c8b654987daaed53d6b6091e3b774', '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499', '0x51ce04be4b3e32572c4ec9135221d0691ba7d202', '0xdd682daec5a90dd295d14da4b0bec9281017b5be', '0x9c5ae89c4af6
- [ok] mgr: an ORACLE_MANAGER member
    {"call": "0x37767cbff88cb623e9404e959560984f7d742df6", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xced6982f480260bdd8ad5cb18ff2854f0306d78d904ad6cc107e8f3a0f526c18", "3"], "is": "0x123cc4afa59160c6328c0152cf333343f510e5a3"}
    found: 0x123cc4afa59160c6328c0152cf333343f510e5a3
- [ok] mgrnonce: the manager is a live account
    {"nonce": "0x123cc4afa59160c6328c0152cf333343f510e5a3", "min": 4065}
    found: 4065
- [ok] s0: signer has no code
    {"code": "0x8bb8f32df04c8b654987daaed53d6b6091e3b774", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1: signer has no code
    {"code": "0xdeb22f54738d54976c4c0fe5ce6d408e40d88499", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: signer has no code
    {"code": "0x51ce04be4b3e32572c4ec9135221d0691ba7d202", "is": "empty"}
    found: empty, 0 bytes
- [ok] s3: signer has no code
    {"code": "0xdd682daec5a90dd295d14da4b0bec9281017b5be", "is": "empty"}
    found: empty, 0 bytes
- [ok] s4: signer has no code
    {"code": "0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de", "is": "empty"}
    found: empty, 0 bytes
