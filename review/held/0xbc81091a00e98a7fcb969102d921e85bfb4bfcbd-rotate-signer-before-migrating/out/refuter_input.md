# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unused oracle: ECDSA validators whose accounts take real code stop counting

Contract: unnamed 0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd#code)

Why this severity: Nothing breaks unless an ECDSA validator moves to real code; the ward can replace that key, and none is set today.

What happens: This price oracle takes an update signed by a quorum of stored ECDSA validators, or one Schnorr signature of stored validator keys. An ECDSA validator whose account takes real code stops counting; Schnorr keys and EIP-7702 delegations still work. No validator is set and no update was ever accepted.

What the team can do: Replace an ECDSA validator through the ward, or add its key to the Schnorr set, before its account takes real code.

Evidence:
- The [verified source](https://eth.blockscout.com/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd?tab=contract) recovers each ECDSA signer with ecrecover and requires it to be the stored validator for its id.

# Sentences of What happens

- what-1: This price oracle takes an update signed by a quorum of stored ECDSA validators, or one Schnorr signature of stored validator keys.  (checks: pokeecdsa, ecdsa, compare, pokeschnorr, schnorr)
- what-2: An ECDSA validator whose account takes real code stops counting; Schnorr keys and EIP-7702 delegations still work.  (checks: ecdsa, compare, schnorr, schnorrcmp)
- what-3: No validator is set and no update was ever accepted.  (checks: noval, novals, poke)

# Other parts and their checks

- evidence-1: checks ecdsa, compare
- justification: checks ecdsa, compare, liftecdsa, dropecdsa, noval, ward, wardeoa
- action: checks liftecdsa, dropecdsa, liftschnorr, ward, wardeoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] pokeecdsa: the ECDSA poke verifies a list of ECDSA signatures
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "lines": [154, 167], "has": "err = __verifyECDSASignatures(message, ecdsas);"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 154-167: function poke(UPokeData calldata uPokeData, ECDSAData[] calldata ecdsas) external { bytes4 err; bytes32 message; // Cons
- [ok] ecdsa: each ECDSA signer is recovered with ecrecover
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "line": 306, "has": "signer = ecrecover(message, ecdsa.v, ecdsa.r, ecdsa.s);"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 306-306: signer = ecrecover(message, ecdsa.v, ecdsa.r, ecdsa.s);
- [ok] compare: the recovered signer must be the stored validator for its id, else the signature is invalid
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "line": 311, "has": "if (signer == address(0) || __ecdsaStorage.validators[id] != signer) {"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 311-311: if (signer == address(0) || __ecdsaStorage.validators[id] != signer) {
- [ok] pokeschnorr: the Schnorr poke verifies one Schnorr signature
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "lines": [122, 135], "has": "err = __verifySchnorrSignature(message, schnorr);"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 122-135: function poke(UPokeData calldata uPokeData, SchnorrData calldata schnorr) external { bytes4 err; bytes32 message; // Con
- [ok] schnorr: the Schnorr signature is checked against the aggregate of stored validator public keys
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "line": 269, "has": "bool ok = aggPubKey.toAffine().verifySignature("}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 269-269: bool ok = aggPubKey.toAffine().verifySignature(
- [ok] schnorrcmp: the Schnorr check compares the ecrecover output with the signature's commitment, not with a validator's account
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/libs/LibSchnorr.sol", "lines": [104, 109], "has": "return commitment == recovered;"}
    found: dependencies/uscribe-1.3.0/src/libs/LibSchnorr.sol lines 104-109: ecrecover(bytes32(msgHash), uint8(v), bytes32(r), bytes32(s)); // Verification succeeds iff ([s]G - [e]P)ₑ = Rₑ. // // N
- [ok] liftecdsa: a ward can add ECDSA validators
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "line": 380, "has": "function liftECDSA(address[] calldata validators) external auth {"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 380-380: function liftECDSA(address[] calldata validators) external auth {
- [ok] dropecdsa: a ward can remove ECDSA validators
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "line": 397, "has": "function dropECDSA(uint8[] calldata ids) external auth {"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 397-397: function dropECDSA(uint8[] calldata ids) external auth {
- [ok] liftschnorr: a ward can add Schnorr validator keys
    {"source": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "file": "dependencies/uscribe-1.3.0/src/UScribe.sol", "line": 334, "has": "function liftSchnorr(LibSecp256k1.Point[] calldata pubKeys) external auth {"}
    found: dependencies/uscribe-1.3.0/src/UScribe.sol lines 334-334: function liftSchnorr(LibSecp256k1.Point[] calldata pubKeys) external auth {
- [ok] noval: no ECDSA validator is set at the block
    {"call": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "fn": "validatorsECDSA()(address[])", "is": []}
    found: ()
- [ok] novals: no Schnorr validator is set at the block
    {"call": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "fn": "validatorsSchnorr()(address[])", "is": []}
    found: ()
- [ok] bar: the ECDSA quorum is 255
    {"call": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "fn": "barECDSA()(uint8)", "is": "255"}
    found: 255
- [ok] poke: no update has ever been accepted
    {"call": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "fn": "latestPoke()(uint48)", "is": "0"}
    found: 0
- [ok] ward: one ward can manage the validators
    {"call": "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd", "fn": "authed()(address[])", "is": ["0x74258a92611e029b748f79c50024dd851339db15"]}
    found: ('0x74258a92611e029b748f79c50024dd851339db15',)
- [ok] wardeoa: the ward is a live account that has sent transactions
    {"nonce": "0x74258a92611e029b748f79c50024dd851339db15", "min": 1578}
    found: 1578
