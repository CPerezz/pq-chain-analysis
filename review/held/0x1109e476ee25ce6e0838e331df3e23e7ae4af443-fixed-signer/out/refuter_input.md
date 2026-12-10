# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FLY reward claims stop for good if the voucher signer's account takes real code

Contract: FLYMinterVoucher 0x1109e476ee25ce6e0838e331df3e23e7ae4af443 · project metaero
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1109e476ee25ce6e0838e331df3e23e7ae4af443#code)

Why this severity: Breaks only if the signer's account takes real code; the key is fixed in the code. Claims are blocked at this block.

What happens: This minter mints FLY to a Pilot NFT holder who shows a voucher signed by one key fixed in its code. Claims fail today: it lacks FLY's minter role and does not own Pilot; the signer's account controls both. If that account takes real code, claims fail for good; an EIP-7702 delegation keeps working.

What the team can do: Deploy a new minter with a new signer before moving the signer's account to real code.

Evidence:
- [claim](https://etherscan.io/address/0x1109e476ee25ce6e0838e331df3e23e7ae4af443#code) mints only for a voucher whose ECDSA signer equals the signer set once at deployment.
- At this block the minter lacks [FLY](https://etherscan.io/token/0x045fbcd8b31ca40f60f0535040cef485025c18f6)'s minter role; the signer account is FLY's admin and Pilot's owner.

# Sentences of What happens

- what-1: This minter mints FLY to a Pilot NFT holder who shows a voucher signed by one key fixed in its code.  (checks: nft, ecdsa, immut, mint, flyname, pilotname)
- what-2: Claims fail today: it lacks FLY's minter role and does not own Pilot; the signer's account controls both.  (checks: norole, mintrev, pilotonly, admin, pilotowner, signer, grant, transfer)
- what-3: If that account takes real code, claims fail for good; an EIP-7702 delegation keeps working.  (checks: ecdsa, immut, eoa)

# Other parts and their checks

- evidence-1: checks ecdsa, immut, ctor, mint
- evidence-2: checks norole, mintrev, admin, pilotowner, signer, grant
- justification: checks ecdsa, immut, norole, mintrev
- action: checks immut, ctor, signer, owner
- whose (users): checks mint
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "metaero"}

# The author's checks, as run

- [ok] ecdsa: a voucher counts only if its ECDSA signer is the stored signer
    {"source": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "file": "project:/contracts/FLYMinterVoucher.sol", "line": 69, "has": "require(dg.recover(sig) == signer, \"Invalid signature\");"}
    found: project:/contracts/FLYMinterVoucher.sol lines 69-69: require(dg.recover(sig) == signer, "Invalid signature");
- [ok] immut: the signer is an immutable, fixed at deployment
    {"source": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "file": "project:/contracts/FLYMinterVoucher.sol", "line": 25, "has": "address public immutable signer;"}
    found: project:/contracts/FLYMinterVoucher.sol lines 25-25: address public immutable signer;
- [ok] ctor: the signer is set only in the constructor
    {"source": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "file": "project:/contracts/FLYMinterVoucher.sol", "line": 37, "has": "signer = _signer;"}
    found: project:/contracts/FLYMinterVoucher.sol lines 37-37: signer = _signer;
- [ok] nft: the claimant must hold a Pilot NFT
    {"source": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "file": "project:/contracts/FLYMinterVoucher.sol", "line": 49, "has": "require(pilot.xboxIdOf(msg.sender) != 0, \"Pilot NFT not owned\");"}
    found: project:/contracts/FLYMinterVoucher.sol lines 49-49: require(pilot.xboxIdOf(msg.sender) != 0, "Pilot NFT not owned");
- [ok] mint: a claim mints new FLY to the claimant
    {"source": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "file": "project:/contracts/FLYMinterVoucher.sol", "line": 98, "has": "fly.mint(who, flyOut);"}
    found: project:/contracts/FLYMinterVoucher.sol lines 98-98: fly.mint(who, flyOut);
- [ok] signer: the voucher signer at the block
    {"call": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "fn": "signer()(address)", "is": "0xc90a5663326637d6c852258400ca9643ca4aef5f"}
    found: 0xc90a5663326637d6c852258400ca9643ca4aef5f
- [ok] owner: the owner of this contract is the signer account
    {"call": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "fn": "owner()(address)", "is": "0xc90a5663326637d6c852258400ca9643ca4aef5f"}
    found: 0xc90a5663326637d6c852258400ca9643ca4aef5f
- [ok] eoa: the signer account has no code at the block
    {"code": "0xc90a5663326637d6c852258400ca9643ca4aef5f", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce: the signer account has sent 78 transactions, so its key is live
    {"nonce": "0xc90a5663326637d6c852258400ca9643ca4aef5f", "is": 78}
    found: 78
- [ok] paused: the minter is not paused
    {"call": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] norole: this minter does not hold FLY's MINTER_ROLE
    {"call": "0x045fbcd8b31ca40f60f0535040cef485025c18f6", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x1109e476ee25ce6e0838e331df3e23e7ae4af443"], "is": false}
    found: False
- [ok] mintrev: a FLY mint from this minter reverts for the missing role
    {"call": "0x045fbcd8b31ca40f60f0535040cef485025c18f6", "fn": "mint(address,uint256)()", "args": ["0x1109e476ee25ce6e0838e331df3e23e7ae4af443", 1], "from": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "reverts_with": "is missing role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: AccessControl: account 0x1109e476ee25ce6e0838e331df3e23e7ae4af443 is missing role 0x9f2df0fed2c77648de5860)
- [ok] admin: the signer account holds FLY's default admin role, which grants roles
    {"call": "0x045fbcd8b31ca40f60f0535040cef485025c18f6", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc90a5663326637d6c852258400ca9643ca4aef5f"], "is": true}
    found: True
- [ok] pilotowner: the signer account owns Pilot
    {"call": "0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f", "fn": "owner()(address)", "is": "0xc90a5663326637d6c852258400ca9643ca4aef5f"}
    found: 0xc90a5663326637d6c852258400ca9643ca4aef5f
- [ok] pilotonly: Pilot's updateMetrics refuses this minter
    {"call": "0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f", "fn": "updateMetrics(address,uint256,uint256,uint256)()", "args": ["0xc90a5663326637d6c852258400ca9643ca4aef5f", 0, 0, 0], "from": "0x1109e476ee25ce6e0838e331df3e23e7ae4af443", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f)
- [ok] flyname: the FLY token is Metaero's
    {"call": "0x045fbcd8b31ca40f60f0535040cef485025c18f6", "fn": "name()(string)", "is": "Metaero FLY"}
    found: Metaero FLY
- [ok] pilotname: the Pilot NFT is Metaero's
    {"call": "0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f", "fn": "name()(string)", "is": "Metaero Pilot"}
    found: Metaero Pilot
- [ok] grant: FLY has grantRole, which its admin uses to grant the minter role
    {"selector": "0x045fbcd8b31ca40f60f0535040cef485025c18f6", "fn": "grantRole(bytes32,address)"}
    found: 0x2f2ff15d present
- [ok] transfer: Pilot's owner can hand its ownership to another address
    {"selector": "0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f", "fn": "transferOwnership(address)"}
    found: 0xf2fde38b present
