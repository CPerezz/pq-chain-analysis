# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
JurasickPets whitelist mint stops if its signer takes real code

Contract: JurasickPets 0xf061a9001fa4957e7e0bc6143b332fd76759a471
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $17,649, the operator's own
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf061a9001fa4957e7e0bc6143b332fd76759a471#code)

Why this severity: Breaks only if the whitelist key holder moves its own account to real code.

What happens: Whitelist minting needs an ECDSA signature from a signer fixed at deployment. If that account takes real code, whitelist minting stops for good; an EIP-7702 delegation keeps working. Sales are closed at the block; the live owner can reopen them, and the public mint needs no signature.

What the team can do: Keep whitelist signer 0x78733e0e without real code while whitelist minting may reopen; no function can replace it.

Evidence:
- [checkWL](https://etherscan.io/address/0xf061a9001fa4957e7e0bc6143b332fd76759a471#code) requires the recovered address to equal the stored whitelist signer.

# Sentences of What happens

- what-1: Whitelist minting needs an ECDSA signature from a signer fixed at deployment.  (checks: recover, ctor, signer)
- what-2: If that account takes real code, whitelist minting stops for good; an EIP-7702 delegation keeps working.  (checks: recover)
- what-3: Sales are closed at the block; the live owner can reopen them, and the public mint needs no signature.  (checks: sale, openwl, owner, pubmint)

# Other parts and their checks

- evidence-1: checks recover, signer
- justification: checks recover, ctor
- action: checks signer, ctor
- whose (operator): checks withdraw-team, jpwallet-is-contract
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the recovered address must equal the stored whitelist signer
    {"source": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "file": "contracts/JurasickPets.sol", "lines": [175, 176], "has": "return recovered == wlSigner;"}
    found: contracts/JurasickPets.sol lines 175-176: address recovered = ecrecover(digest, v, r, s); return recovered == wlSigner;
- [ok] wlmint: whitelist minters (users) rely on the signer's signature
    {"source": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "file": "contracts/JurasickPets.sol", "lines": [134, 135], "has": "bool checked = checkWL(msg.sender, v, r, s);"}
    found: contracts/JurasickPets.sol lines 134-135: bool checked = checkWL(msg.sender, v, r, s); require(checked, "You are not on the WL ... or not signed properly.");
- [ok] ctor: the signer is written in the constructor; this is its only assignment
    {"source": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "file": "contracts/JurasickPets.sol", "line": 41, "has": "wlSigner = _wlSigner;"}
    found: contracts/JurasickPets.sol lines 41-41: wlSigner = _wlSigner;
- [ok] signer: wlSigner is 0x78733e0e…; both sale flags (low bytes) are false
    {"storage": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "slot": "0xa", "is": "0x0000000000000000000078733e0eca791ad8ff810e0f62ebfdf524bdeaca0000"}
    found: 0x0000000000000000000078733e0eca791ad8ff810e0f62ebfdf524bdeaca0000
- [ok] sale: no sale is open at the block
    {"call": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "fn": "getSale()(string)", "is": "none"}
    found: none
- [ok] openwl: the owner can reopen the whitelist sale
    {"source": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "file": "contracts/JurasickPets.sol", "lines": [235, 238], "has": "function openWL() external onlyOwner {"}
    found: contracts/JurasickPets.sol lines 235-238: function openWL() external onlyOwner { wlSale = true; publicSale = false; }
- [ok] owner: the owner at the block
    {"call": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "fn": "owner()(address)", "is": "0x6f9aec78e3fa5e810386bba0ef21670202736621"}
    found: 0x6f9aec78e3fa5e810386bba0ef21670202736621
- [ok] ownernonce: the owner key has sent transactions: presumed live
    {"nonce": "0x6f9aec78e3fa5e810386bba0ef21670202736621", "min": 191}
    found: 191
- [ok] pubmint: the public mint needs no signature
    {"source": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "file": "contracts/JurasickPets.sol", "lines": [139, 151], "has": "function mint(uint64 quantity) external payable callerIsUser {"}
    found: contracts/JurasickPets.sol lines 139-151: function mint(uint64 quantity) external payable callerIsUser { require(publicSale, "Public sale has not begun yet"); req
- [ok] withdraw-team: the only ETH exits go to the team's wallets, never back to a minter
    {"source": "0xf061a9001fa4957e7e0bc6143b332fd76759a471", "file": "contracts/JurasickPets.sol", "lines": [186, 200], "has": "payable(jpWallet).transfer(balanceToWithdraw);"}
    found: contracts/JurasickPets.sol lines 186-200: function withdrawMoney() external onlyOwner nonReentrant { require( wlSale == false && publicSale == false, "Cannot get 
- [ok] jpwallet-is-contract: the team wallet is a contract
    {"code": "0xdabd1c16a1037797f98d98328aa2a9220b857090", "is": "contract"}
    found: contract, 171 bytes
