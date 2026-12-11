# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Comic presale ticket signer must rotate before its account takes real code

Contract: AmericanApeComics 0x6197042f048122b60b644fc263e7b49fe40e00ef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6197042f048122b60b644fc263e7b49fe40e00ef#code)

Why this severity: Ticket mint trusts one stored key; the owner can replace it. Presale is off and the current comic has no signer set.

What happens: The presale ticket mint accepts a buyer whose ticket is signed by the comic's stored signer key. A signer account that takes real code stops matching; an EIP-7702 delegation keeps working. The owner can replace the key. Presale is off and the current comic has no signer set.

What the team can do: Replace a comic's ticket signer with setComicTicketSigner before moving that signer's account to real code.

Evidence:
- [mintPresaleTicket](https://etherscan.io/address/0x6197042f048122b60b644fc263e7b49fe40e00ef#code) recovers the ticket signature and requires it to equal the stored signer.

# Sentences of What happens

- what-1: The presale ticket mint accepts a buyer whose ticket is signed by the comic's stored signer key.  (checks: recover)
- what-2: A signer account that takes real code stops matching; an EIP-7702 delegation keeps working.  (checks: recover)
- what-3: The owner can replace the key. Presale is off and the current comic has no signer set.  (checks: setter, owner, presale, signer6)

# Other parts and their checks

- evidence-1: checks recover
- justification: checks recover, setter, owner, presale, signer6
- action: checks setter, owner
- whose (operator): checks recover
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the ticket is recovered with ECDSA and must equal the comic's stored ticket signer
    {"source": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "file": "contracts/basyc/AmericanApeComics.sol", "lines": [380, 386], "has": "ECDSA.recover(claimDigest, _ticket)"}
    found: contracts/basyc/AmericanApeComics.sol lines 380-386: bytes32 claimDigest = _hashTypedDataV4( keccak256( abi.encode(TICKET_TYPE_HASH, msg.sender, comicMintId, _maxQty) ) ); a
- [ok] setter: setComicTicketSigner is owner-only
    {"source": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "file": "contracts/basyc/AmericanApeComics.sol", "lines": [176, 179], "has": "onlyOwner"}
    found: contracts/basyc/AmericanApeComics.sol lines 176-179: function setComicTicketSigner(uint256 _comicId, address _ticketSigner) external onlyOwner {
- [ok] owner: the owner at the block
    {"call": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "fn": "owner()(address)", "is": "0xb0fe0fcf9f4cf9e283da6e1f2382f9eb421d8b14"}
    found: 0xb0fe0fcf9f4cf9e283da6e1f2382f9eb421d8b14
- [ok] presale: presale is off
    {"call": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "fn": "mintIsActivePresale()(bool)", "is": "false"}
    found: False
- [ok] signer6: the ticket mint requires a set signer
    {"source": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "file": "contracts/basyc/AmericanApeComics.sol", "lines": [376, 379], "has": "comic.ticketSigner != address(0)"}
    found: contracts/basyc/AmericanApeComics.sol lines 376-379: require( mintIsActivePresale && comic.ticketSigner != address(0), "Presale mint via ticket is not active" );
- [ok] signer0: comic 0 stores this signer
    {"call": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "fn": "comics(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,bytes32,address,bytes32)", "args": ["0"], "is": [36000000000000000, 20000000000000000, 5, 1500, 0, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc", "0x6ebf2409455ad558db6cc6cca4b50dcfd4007a650c9d52ce5159194260afee29"]}
    found: 36000000000000000, 20000000000000000, 5, 1500, 0, 0, 0x0000000000000000000000000000000000000000000000000000000000000000, 0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc, 0x6ebf2409455ad558db6cc6cca4b50dcfd
- [ok] signer0code: that signer has no code
    {"code": "0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer0nonce: that signer has sent no transaction
    {"nonce": "0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc", "is": 0}
    found: 0
- [ok] mintid: the comic currently minting is 6
    {"call": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "fn": "comicMintId()(uint256)", "is": "6"}
    found: 6
- [ok] signer6set: comic 6 has no ticket signer
    {"call": "0x6197042f048122b60b644fc263e7b49fe40e00ef", "fn": "comics(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,bytes32,address,bytes32)", "args": ["6"], "is": [30000000000000000, 30000000000000000, 20, 5750, 1, 5000, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"]}
    found: 30000000000000000, 30000000000000000, 20, 5750, 1, 5000, 0x0000000000000000000000000000000000000000000000000000000000000000, 0x0000000000000000000000000000000000000000, 0x00000000000000000000000000000
