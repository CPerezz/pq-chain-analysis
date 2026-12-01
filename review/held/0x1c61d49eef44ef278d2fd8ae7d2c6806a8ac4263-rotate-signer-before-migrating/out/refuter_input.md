# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
The Compact Emissary: rotate an ECDSA signer before it takes real code

Contract: Proxy 0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code)

Why this severity: Breaks only if a sponsor's stored signer moves its own account to real code; the sponsor can store a new signer first.

What happens: This proxy runs The Compact Emissary 0x6d104cb9, which has its own card. setConfig lets any sponsor store an ECDSA signer for itself. Once that signer's account takes real code its signatures fail; an EIP-7702 delegation keeps working. No config is set here yet.

What the team can do: Tell sponsors to store a new signer with setConfig before a stored signer's account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) compares an ECDSA recovery with the sponsor's stored signer; [setConfig](https://etherscan.io/address/0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c#code) stores it.
- No EmissaryConfigUpdated logs on [this proxy](https://etherscan.io/address/0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263#code) from block 24,534,681 to 26,438,999.

# Sentences of What happens

- what-1: This proxy runs The Compact Emissary 0x6d104cb9, which has its own card. setConfig lets any sponsor store an ECDSA signer for itself.  (checks: impl, store, self)
- what-2: Once that signer's account takes real code its signatures fail; an EIP-7702 delegation keeps working. No config is set here yet.  (checks: ecdsa, nologs, emit)

# Other parts and their checks

- evidence-1: checks ecdsa, store
- evidence-2: checks nologs, emit
- justification: checks ecdsa, store, allocator
- action: checks store, self, allocator
- whose (users): checks ecdsa, store
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "upgradeable": "yes"}

# The author's checks, as run

- [ok] ecdsa: the ECDSA validator compares a recovery with the signer the sponsor stored
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "lines": [301, 303], "has": "return (ECDSA.recoverCalldata(digest, signatureData) == signer);"}
    found: src/emissary/Emissary.sol lines 301-303: address signer = sponsor.configSlot(configId, lockTag, ECDSA_VALIDATOR).loadAddress(); // Recover signer from signature 
- [ok] store: setConfig stores the signer from the config under the sponsor's config id and lock tag
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "lines": [114, 168], "has": "slot.storeAddress(signer);"}
    found: src/emissary/Emissary.sol lines 114-168: function setConfig(address account, EmissaryConfig calldata config, EmissaryEnable calldata enableData) external { // De
- [ok] self: a sponsor calling setConfig itself needs no signature of its own
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "lines": [201, 205], "has": "if (account != msg.sender) {"}
    found: src/emissary/Emissary.sol lines 201-205: if (account != msg.sender) { // Verify using ERC-1271 standard signature validation // This works for both EOAs (via ecr
- [ok] allocator: replacing a signer already stored under the same config id also needs the allocator's signature; a new config id does not
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "lines": [162, 214], "has": "if (!init) {"}
    found: src/emissary/Emissary.sol lines 162-214: bytes32 slot = account.configSlot(configId, lockTag, ECDSA_VALIDATOR); address currentSigner = slot.loadAddressUnchecked
- [ok] emit: every setConfig emits EmissaryConfigUpdated
    {"source": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c", "file": "src/emissary/Emissary.sol", "line": 217, "has": "emit EmissaryConfigUpdated(account, config.validator, lockTag);"}
    found: src/emissary/Emissary.sol lines 217-217: emit EmissaryConfigUpdated(account, config.validator, lockTag);
- [ok] impl: the proxy runs this implementation
    {"call": "0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263", "fn": "implementation()(address)", "is": "0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c"}
    found: 0x6d104cb9ba954fcff85d8a83cf9cf35f596ab56c
- [ok] nologs: no config was set on the proxy in this range
    {"logs": "0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263", "topic": "0xea8685e1180d143cf8e858e730853108cb4f6b46f3ab63a29074da66ca1d9e0e", "from": 24534681, "count": 0}
    found: 0 logs in blocks 24,534,681 to 26,438,999
- [ok] owner: the proxy's owner
    {"call": "0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263", "fn": "owner()(address)", "is": "0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f"}
    found: 0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f
- [ok] upgrade: the owner can replace the implementation
    {"source": "0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263", "file": "node_modules/solady/src/utils/UpgradeableBeacon.sol", "line": 148, "has": "function upgradeTo(address newImplementation) public virtual onlyOwner {"}
    found: node_modules/solady/src/utils/UpgradeableBeacon.sol lines 148-148: function upgradeTo(address newImplementation) public virtual onlyOwner {
