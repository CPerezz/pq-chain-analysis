# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Presale mint stops if the presale signer's account takes real code

Contract: SHAPENINJAS 0x04c38d6520617cc609e72baf7c26b2b3e8e141c5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x04c38d6520617cc609e72baf7c26b2b3e8e141c5#code)

Why this severity: Nothing breaks unless the presale signer's account takes real code; the owner can replace that key first.

What happens: SHAPE NINJAS lets allowlisted buyers mint in a presale only with a pass signed by one stored presale signer key. The presale is off at this block, and the owner can reopen it. If the signer's account takes real code, passes stop counting; an EIP-7702 delegation keeps working.

What the team can do: Replace the presale signer with setPresaleSignerAddress before its account takes real code or the presale reopens.

Evidence:
- [presaleMint](https://etherscan.io/address/0x04c38d6520617cc609e72baf7c26b2b3e8e141c5#code) accepts a pass only if ECDSA recovers the stored signer; the owner can replace it with setPresaleSignerAddress.

# Sentences of What happens

- what-1: SHAPE NINJAS lets allowlisted buyers mint in a presale only with a pass signed by one stored presale signer key.  (checks: verify, mintgate, signer)
- what-2: The presale is off at this block, and the owner can reopen it.  (checks: presale, presaleset, owner, ownernonce)
- what-3: If the signer's account takes real code, passes stop counting; an EIP-7702 delegation keeps working.  (checks: ecrecover, verify)

# Other parts and their checks

- evidence-1: checks verify, mintgate, ecrecover, setter, setterowner
- justification: checks verify, setter, setterowner, owner, ownernonce
- action: checks setter, setterowner, owner, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] verify: the pass is valid only if the recovered address equals presaleSignerAddress
    {"source": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "file": "SHAPENINJAS.sol", "lines": [382, 384], "has": "messageHash.toEthSignedMessageHash().recover(signature);"}
    found: SHAPENINJAS.sol lines 382-384: return presaleSignerAddress == messageHash.toEthSignedMessageHash().recover(signature);
- [ok] mintgate: presaleMint requires the signer's pass
    {"source": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "file": "SHAPENINJAS.sol", "line": 426, "has": "verifySignerAddress(messageHash, signature)"}
    found: SHAPENINJAS.sol lines 426-426: verifySignerAddress(messageHash, signature),
- [ok] ecrecover: recovery uses the ecrecover precompile
    {"source": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 157, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-157: address signer = ecrecover(hash, v, r, s);
- [ok] setter: setPresaleSignerAddress replaces the presale signer
    {"source": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "file": "SHAPENINJAS.sol", "line": 371, "has": "presaleSignerAddress = _presaleSignerAddress;"}
    found: SHAPENINJAS.sol lines 371-371: presaleSignerAddress = _presaleSignerAddress;
- [ok] setterowner: only the owner can replace the signer
    {"source": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "file": "SHAPENINJAS.sol", "lines": [366, 368], "has": "onlyOwner"}
    found: SHAPENINJAS.sol lines 366-368: function setPresaleSignerAddress(address _presaleSignerAddress) external onlyOwner
- [ok] owner: the owner at the block
    {"call": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "fn": "owner()(address)", "is": "0x7bc4fa0afe2349ab117eecc5b933508c78290385"}
    found: 0x7bc4fa0afe2349ab117eecc5b933508c78290385
- [ok] ownernonce: the owner is an account that has sent transactions
    {"nonce": "0x7bc4fa0afe2349ab117eecc5b933508c78290385", "is": 15}
    found: 15
- [ok] signer: the stored presale signer is set
    {"storage": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "slot": "0xe", "is": "0x0000000000000000000000008b462020ef534ed9b23b71b6e8ac66830ebe8dec"}
    found: 0x0000000000000000000000008b462020ef534ed9b23b71b6e8ac66830ebe8dec
- [ok] signercode: the presale signer has no code at the block
    {"code": "0x8b462020ef534ed9b23b71b6e8ac66830ebe8dec", "is": "empty"}
    found: empty, 0 bytes
- [ok] presale: the presale is off at the block
    {"call": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "fn": "isPresaleActive()(bool)", "is": "false"}
    found: False
- [ok] presaleset: the owner can switch the presale on again
    {"source": "0x04c38d6520617cc609e72baf7c26b2b3e8e141c5", "file": "SHAPENINJAS.sol", "line": 313, "has": "function setPresaleState(bool _saleActiveState) external onlyOwner {"}
    found: SHAPENINJAS.sol lines 313-313: function setPresaleState(bool _saleActiveState) external onlyOwner {
