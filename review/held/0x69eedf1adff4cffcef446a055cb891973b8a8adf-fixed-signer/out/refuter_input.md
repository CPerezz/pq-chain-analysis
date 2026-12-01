# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Frenly Flyz lost-fly recovery ends if its fixed signer takes real code

Contract: FLYDrop 0x69eedf1adff4cffcef446a055cb891973b8a8adf
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $60, the operator's own
Activity: 32 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code)

Why this severity: Breaks only if the holder of the fixed signing key moves that account to real code; nothing else changes it.

What happens: Frenly Flyz lets a pass holder restore a lost fly with a signature from a key fixed in the code. If that key's account takes real code, recoverLostFly reverts for everyone; an EIP-7702 delegation keeps working. The owner can still move flies with adminTransfer until it calls finishAirdrop.

What the team can do: Keep the signing key 0x87a7...d91f free of real code (an EIP-7702 delegation works); the contract cannot replace it.

Evidence:
- [recoverLostFly](https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code) requires the recovered signer to equal the constant 0x87A7219276164F5740302c24f5D709830f4Ed91F.

# Sentences of What happens

- what-1: Frenly Flyz lets a pass holder restore a lost fly with a signature from a key fixed in the code.  (checks: fixed, recover-gate, assign)
- what-2: If that key's account takes real code, recoverLostFly reverts for everyone; an EIP-7702 delegation keeps working.  (checks: fixed, oz-recover)
- what-3: The owner can still move flies with adminTransfer until it calls finishAirdrop.  (checks: admin-fn, admin-open, finish, owner)

# Other parts and their checks

- evidence-1: checks fixed
- justification: checks fixed, signer-code
- action: checks fixed, signer-code, signer-nonce
- whose (operator): checks payee0, payee2, shares-owner, release
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] fixed: the recovered signer must equal a constant in the code
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "lines": [1534, 1537], "has": "hash.recover(signature) == 0x87A7219276164F5740302c24f5D709830f4Ed91F"}
    found: FLYDrop.sol lines 1534-1537: // Value hard coded to reduce SLOAD. require( hash.recover(signature) == 0x87A7219276164F5740302c24f5D709830f4Ed91F, "Mi
- [ok] recover-gate: the signed function is the lost-fly recovery
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "lines": [1518, 1528], "has": "function recoverLostFly(uint256 flyId, bytes memory signature) public {"}
    found: FLYDrop.sol lines 1518-1528: function recoverLostFly(uint256 flyId, bytes memory signature) public { // Take a signed message from frenlyflyz.io serv
- [ok] assign: a valid signature assigns the fly to the caller
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "line": 1549, "has": "_owners[flyId] = msg.sender;"}
    found: FLYDrop.sol lines 1549-1549: _owners[flyId] = msg.sender;
- [ok] oz-recover: recovery uses the ecrecover precompile
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "line": 1287, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: FLYDrop.sol lines 1287-1287: address signer = ecrecover(hash, v, r, s);
- [ok] signer-code: the signer account has no code at the block
    {"code": "0x87a7219276164f5740302c24f5d709830f4ed91f", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer key has never sent a transaction
    {"nonce": "0x87a7219276164f5740302c24f5d709830f4ed91f", "is": 0}
    found: 0
- [ok] admin-fn: adminTransfer moves a fly for the owner only while the airdrop is unfinished
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "lines": [1560, 1567], "has": "require(!_airdropDone, \"Can't transfer after airdrop is done.\");"}
    found: FLYDrop.sol lines 1560-1567: function adminTransfer( address from, address to, uint256 tokenId ) public onlyOwner { require(!_airdropDone, "Can't tra
- [ok] finish: finishAirdrop closes adminTransfer for good
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "lines": [1569, 1571], "has": "_airdropDone = true;"}
    found: FLYDrop.sol lines 1569-1571: function finishAirdrop() public onlyOwner { _airdropDone = true; }
- [ok] admin-open: a call from the owner goes through at the block: the airdrop is unfinished
    {"call": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "fn": "adminTransfer(address,address,uint256)()", "args": ["0x665c5c08465e7c52dcd869a5998e11d8a6cde361", "0xee24c06ae9469e29fc0107048c2b4e806970ecda", "1"], "from": "0x665c5c08465e7c52dcd869a5998e11d8a6cde361", "is": ""}
    found: 
- [ok] owner: the contract's owner
    {"call": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "fn": "owner()(address)", "is": "0x665c5c08465e7c52dcd869a5998e11d8a6cde361"}
    found: 0x665c5c08465e7c52dcd869a5998e11d8a6cde361
- [ok] payee0: the first payee is a founding address
    {"call": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "fn": "payee(uint256)(address)", "args": ["0"], "is": "0xee24c06ae9469e29fc0107048c2b4e806970ecda"}
    found: 0xee24c06ae9469e29fc0107048c2b4e806970ecda
- [ok] payee2: the owner is itself a payee
    {"call": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "fn": "payee(uint256)(address)", "args": ["2"], "is": "0x665c5c08465e7c52dcd869a5998e11d8a6cde361"}
    found: 0x665c5c08465e7c52dcd869a5998e11d8a6cde361
- [ok] shares-owner: the owner holds 15 of the 105 shares
    {"call": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "fn": "shares(address)(uint256)", "args": ["0x665c5c08465e7c52dcd869a5998e11d8a6cde361"], "is": "15"}
    found: 15
- [ok] release: the ETH held is paid out to the founding payees by shares
    {"source": "0x69eedf1adff4cffcef446a055cb891973b8a8adf", "file": "FLYDrop.sol", "lines": [482, 485], "has": "require(_shares[account] > 0, \"PaymentSplitter: account has no shares\");"}
    found: FLYDrop.sol lines 482-485: function release(address payable account) public virtual { require(_shares[account] > 0, "PaymentSplitter: account has n
