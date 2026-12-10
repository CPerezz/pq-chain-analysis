# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant presale's whitelist signer must rotate before taking real code

Contract: reunitPresale 0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code)

Why this severity: Breaks only if a signer moves to real code; the owner can replace it. No signer is set today.

What happens: This presale takes stablecoin deposits only with a whitelist signature from one stored signer, which the owner can replace. It is dormant: no signer is set and the sale is closed. A signer whose account takes real code would stop counting; an EIP-7702 delegation still works.

What the team can do: Replace the whitelist signer with updateDAOSigner before that signer's account moves to real code.

Evidence:
- [isWhitelisted](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code) compares the ECDSA-recovered address with the stored signer; buyPresale requires it.
- [updateDAOSigner](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc#code) lets the owner, a plain address that has sent 32 transactions, replace the signer.
- In the [contract](https://etherscan.io/address/0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc), the signer, the sale flag and the deposit total are all zero.

# Sentences of What happens

- what-1: This presale takes stablecoin deposits only with a whitelist signature from one stored signer, which the owner can replace.  (checks: whitelist, buy-gate, rotate, owner-slot)
- what-2: It is dormant: no signer is set and the sale is closed.  (checks: signer-zero, oz-zero, open-zero, open-gate)
- what-3: A signer whose account takes real code would stop counting; an EIP-7702 delegation still works.  (checks: whitelist, eip)

# Other parts and their checks

- evidence-1: checks whitelist, buy-gate
- evidence-2: checks rotate, owner-slot, owner-code, owner-nonce
- evidence-3: checks signer-zero, open-zero, deposits-zero
- justification: checks whitelist, rotate, owner-slot, signer-zero
- action: checks rotate, owner-slot, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] whitelist: the recovered address must equal the stored signer REUNIT_DAO
    {"source": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "file": "presale.sol", "line": 47, "has": "return REUNIT_DAO       ==  messageHash.toEthSignedMessageHash().recover(signature);"}
    found: presale.sol lines 47-47: return REUNIT_DAO == messageHash.toEthSignedMessageHash().recover(signature);
- [ok] buy-gate: buyPresale requires the whitelist signature
    {"source": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "file": "presale.sol", "line": 62, "has": "require(isWhitelisted(signature), \"You are not whitelisted\");"}
    found: presale.sol lines 62-62: require(isWhitelisted(signature), "You are not whitelisted");
- [ok] open-gate: buyPresale requires the sale to be open
    {"source": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "file": "presale.sol", "line": 61, "has": "require(PRESALE_OPEN == 1, \"The presale is closed\");"}
    found: presale.sol lines 61-61: require(PRESALE_OPEN == 1, "The presale is closed");
- [ok] rotate: updateDAOSigner lets the owner replace the signer
    {"source": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "file": "presale.sol", "lines": [55, 58], "has": "REUNIT_DAO  =   DAOSigner;"}
    found: presale.sol lines 55-58: function updateDAOSigner(address DAOSigner) public { require(msg.sender == OWNER, "You are not the owner"); REUNIT_DAO =
- [ok] oz-zero: a recovery that gives the zero address is an error, so an unset signer matches no signature
    {"source": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.8.1/contracts/utils/cryptography/ECDSA.sol", "lines": [152, 154], "has": "if (signer == address(0)) {"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.8.1/contracts/utils/cryptography/ECDSA.sol lines 152-154: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] signer-zero: the signer REUNIT_DAO is unset
    {"storage": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner-slot: the owner is 0x2903…c6bc
    {"storage": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "slot": "0x1", "is": "0x290313288e7f1bf260e2e7d2a9f05af5fc42c6bc"}
    found: 0x000000000000000000000000290313288e7f1bf260e2e7d2a9f05af5fc42c6bc
- [ok] owner-code: the owner is a plain address with no code
    {"code": "0x290313288e7f1bf260e2e7d2a9f05af5fc42c6bc", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 32 transactions
    {"nonce": "0x290313288e7f1bf260e2e7d2a9f05af5fc42c6bc", "is": 32}
    found: 32
- [ok] deposits-zero: the deposit total DEPOSITS is zero
    {"storage": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "slot": "0x8", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] open-zero: the sale flag PRESALE_OPEN is zero: the sale is closed
    {"storage": "0x52dd1724bf965b9c9c73b573e32b6b43e40a5dbc", "slot": "0x9", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
