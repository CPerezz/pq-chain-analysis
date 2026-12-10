# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CyberApe 2077 presale: replace the signer before it moves to real code

Contract: ManeBase 0x0a35bbdb6123691b843abbb105e1528e0e729dec
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code)

Why this severity: Nothing breaks unless the signer's account takes real code; the factory owner can replace that signer first.

What happens: This NFT sale accepts presale mints only with an ECDSA signature from the signer its factory keeps; public sale mints need none. The presale closed in 2022 and the owner can reopen it. A signer whose account takes real code is then refused; an EIP-7702 delegation keeps working.

What the team can do: Replace the factory's signer with setSignaturePublic before its account moves to real code, if the presale is reopened.

Evidence:
- [requireMintSign](https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code) recovers the presale signature with ECDSA and compares it with the factory's signer; it never asks that account.
- [The factory](https://etherscan.io/address/0x5baf93d823328eddca6c3020b9105363a5b26b1a#code) keeps signer 0x1024…1231, an account without code; its owner can replace it with setSignaturePublic.
- The presale ended on 2022-09-30; the public sale mints without a signature, and [setPresaleTimes](https://etherscan.io/address/0x0a35bbdb6123691b843abbb105e1528e0e729dec#code) lets the owner reopen the presale.

# Sentences of What happens

- what-1: This NFT sale accepts presale mints only with an ECDSA signature from the signer its factory keeps; public sale mints need none.  (checks: presale-sig, ecdsa, compare, sale-nosig, factory)
- what-2: The presale closed in 2022 and the owner can reopen it. A signer whose account takes real code is then refused; an EIP-7702 delegation keeps working.  (checks: presale-end, reopen, owner, owner-nonce, ecdsa, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks ecdsa, compare, no-1271, no-1271-legacy
- evidence-2: checks factory, signer, signer-code, setter, fowner, fowner-nonce
- evidence-3: checks presale-end, sale-nosig, sale-open, reopen, owner, owner-nonce
- justification: checks ecdsa, compare, setter, fowner, fowner-nonce
- action: checks setter, fowner, fowner-nonce, signer, reopen
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: requireMintSign recovers the signer with ECDSA
    {"source": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "file": "contracts/manebase.sol", "line": 403, "has": "address hash_address = ecrecover(prefixHash, v, r, s);"}
    found: contracts/manebase.sol lines 403-403: address hash_address = ecrecover(prefixHash, v, r, s);
- [ok] compare: the recovered address must equal the factory's signerAddress
    {"source": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "file": "contracts/manebase.sol", "line": 405, "has": "require(hash_address == ManeFactory(factory).signerAddress(), \"MB:sign\");"}
    found: contracts/manebase.sol lines 405-405: require(hash_address == ManeFactory(factory).signerAddress(), "MB:sign");
- [ok] presale-sig: presale mints call requireMintSign
    {"source": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "file": "contracts/manebase.sol", "lines": [255, 256], "has": "requireMintSign(minter, mint_price, count, sign_deadline, r, s, v);"}
    found: contracts/manebase.sol lines 255-256: if (isPresale == 1) { requireMintSign(minter, mint_price, count, sign_deadline, r, s, v);
- [ok] sale-nosig: the public sale branch has the signature check commented out
    {"source": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "file": "contracts/manebase.sol", "line": 264, "has": "//requireMintSign(minter, mint_price, sign_deadline, r, s, v);"}
    found: contracts/manebase.sol lines 264-264: //requireMintSign(minter, mint_price, sign_deadline, r, s, v);
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "has": "1626ba7e", "absent": true}
    found: absent in 14,850 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "has": "20c13b0b", "absent": true}
    found: absent in 14,850 bytes
- [ok] factory: the factory whose signer it trusts is 0x5baf…6b1a
    {"call": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "fn": "factory()(address)", "is": "0x5baf93d823328eddca6c3020b9105363a5b26b1a"}
    found: 0x5baf93d823328eddca6c3020b9105363a5b26b1a
- [ok] signer: the factory's signer is 0x1024…1231 at the block
    {"call": "0x5baf93d823328eddca6c3020b9105363a5b26b1a", "fn": "signerAddress()(address)", "is": "0x10240994e25e3f36b8a84a752e2fe4f21ab01231"}
    found: 0x10240994e25e3f36b8a84a752e2fe4f21ab01231
- [ok] signer-code: the signer's account has no code
    {"code": "0x10240994e25e3f36b8a84a752e2fe4f21ab01231", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter: the factory owner's setSignaturePublic replaces the signer
    {"source": "0x5baf93d823328eddca6c3020b9105363a5b26b1a", "file": "contracts/manebase.sol", "lines": [540, 541], "has": "signerAddress = newAddress;"}
    found: contracts/manebase.sol lines 540-541: function setSignaturePublic(address newAddress) public onlyOwner { signerAddress = newAddress;
- [ok] fowner: the factory's owner is 0x7a93…63bd
    {"call": "0x5baf93d823328eddca6c3020b9105363a5b26b1a", "fn": "owner()(address)", "is": "0x7a931fb33fe5e70c364e658444e933adaf5e63bd"}
    found: 0x7a931fb33fe5e70c364e658444e933adaf5e63bd
- [ok] fowner-nonce: the factory's owner has sent transactions
    {"nonce": "0x7a931fb33fe5e70c364e658444e933adaf5e63bd", "min": 11}
    found: 11
- [ok] presale-end: the presale window ended at 2022-09-30 14:00 UTC
    {"call": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "fn": "presaleEndTime()(uint256)", "is": "1664546400"}
    found: 1664546400
- [ok] sale-open: the public sale has no end time
    {"call": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "fn": "saleEndTime()(uint256)", "is": "115792089237316195423570985008687907853269984665640564039457584007913129639935"}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] reopen: the owner can set new presale times
    {"source": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "file": "contracts/manebase.sol", "lines": [456, 457], "has": "function setPresaleTimes(uint256 startTime_, uint256 endTime_) public onlyOwner {"}
    found: contracts/manebase.sol lines 456-457: function setPresaleTimes(uint256 startTime_, uint256 endTime_) public onlyOwner { presaleStartTime = startTime_;
- [ok] owner: the contract's owner is 0x08ee…3ebd
    {"call": "0x0a35bbdb6123691b843abbb105e1528e0e729dec", "fn": "owner()(address)", "is": "0x08eef1c4a38256f6ebf3fa1bd039140684873ebd"}
    found: 0x08eef1c4a38256f6ebf3fa1bd039140684873ebd
- [ok] owner-nonce: the owner has sent transactions
    {"nonce": "0x08eef1c4a38256f6ebf3fa1bd039140684873ebd", "min": 7562}
    found: 7562
