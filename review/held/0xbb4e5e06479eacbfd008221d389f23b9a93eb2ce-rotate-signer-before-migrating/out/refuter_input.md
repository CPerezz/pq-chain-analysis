# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Authorisation signer must be replaced before moving to real code

Contract: HyperMintERC721A_2_3_0 0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code)

Why this severity: Signed transfers refuse a signer on real code; the contract manager can replace the signer first.

What happens: Authorised transfers pass when the stored authorisation address signed them with ECDSA. If that address takes real code, its signatures stop counting; the manager can replace it. Signed transfers are live; signed purchases revert while the 500 cap is minted.

What the team can do: Replace the authorisation address with setAddresses before moving that key's account to real code.

Evidence:
- [transferAuthorised](https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code) recovers the signature with ECDSA and compares it with the stored authorisation address.
- [setAddresses](https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code) lets the contract manager store a new authorisation address.

# Sentences of What happens

- what-1: Authorised transfers pass when the stored authorisation address signed them with ECDSA.  (checks: rectransfer, ecrecover, signer)
- what-2: If that address takes real code, its signatures stop counting; the manager can replace it.  (checks: ecrecover, setter, mgrguard, manager)
- what-3: Signed transfers are live; signed purchases revert while the 500 cap is minted.  (checks: expiry, noncontract, bypass, gencfg, signercode, signernonce, buyon, cap, minted, tokencfg)

# Other parts and their checks

- evidence-1: checks rectransfer, ecrecover
- evidence-2: checks setter, mgrguard, manager
- justification: checks rectransfer, ecrecover, setter, mgrguard, manager
- action: checks setter, mgrguard, manager
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] rectransfer: transferAuthorised compares the recovered address with the stored authorisation address
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "line": 368, "has": "ECDSA.recover(message, _signature) != addresses.authorisationAddress"}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 368-368: ECDSA.recover(message, _signature) != addresses.authorisationAddress
- [ok] recbuy: buyAuthorised makes the same comparison
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "line": 251, "has": "ECDSA.recover(message, _signature) != addresses.authorisationAddress"}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 251-251: ECDSA.recover(message, _signature) != addresses.authorisationAddress
- [ok] ecrecover: the library recovers with the ecrecover precompile
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] setter: setAddresses stores a new set of addresses and is restricted to the contract manager
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "lines": [171, 173], "has": "function setAddresses("}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 171-173: function setAddresses( Addresses calldata _addresses ) external override onlyContractManager {
- [ok] mgrguard: onlyContractManager lets only the stored contract manager call
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/Ownable_1_0_0.sol", "lines": [99, 102], "has": "_msgSender() == _contractManager"}
    found: src/contracts/Ownable_1_0_0.sol lines 99-102: modifier onlyContractManager() { require( _msgSender() == _contractManager, 'Ownable: caller is not the contract manager
- [ok] manager: the contract manager at the block
    {"call": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "fn": "contractManager()(address)", "is": "0x007c76f38da709b75a8a9a7373ce40981d91cd38"}
    found: 0x007c76f38da709b75a8a9a7373ce40981d91cd38
- [ok] signer: the third stored address, the authorisation address, is 0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2
    {"call": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "fn": "addresses()(address,address,address,address,address,address,address)", "is": ["0x7b58d24ed811b1cba23887855982f283fade1493", "0x7b58d24ed811b1cba23887855982f283fade1493", "0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2", "0x0000000000000000000000000000000000000000", "0x62d516276381042016b38b65c89c05ea59ccb13b", "0x7b58d24ed811b1cba23887855982f283fade1493", "0x72ec88d4318e0a976d0999f5d6ad943bc0ac3b7a"]}
    found: 0x7b58d24ed811b1cba23887855982f283fade1493, 0x7b58d24ed811b1cba23887855982f283fade1493, 0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2, 0x0000000000000000000000000000000000000000, 0x62d516276381042016b38b
- [ok] signercode: the authorisation address has no code
    {"code": "0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the authorisation address has sent no transaction
    {"nonce": "0x0eb8f441c42512bbd4b7cbcfc7c493955da6ecf2", "is": 0}
    found: 0
- [ok] cap: a purchase reverts when the minted count plus the amount exceeds the cap
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "lines": [279, 280], "has": "_totalMinted() + _amount > tokenConfig.maxSupply"}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 279-280: if (_totalMinted() + _amount > tokenConfig.maxSupply)
- [ok] minted: 500 tokens are minted
    {"call": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "fn": "supply()(uint256)", "is": 500}
    found: 500
- [ok] tokencfg: the cap is 500
    {"call": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "fn": "tokenConfig()(uint256,uint256,uint256)", "is": [1500000000000000000, 500, 3]}
    found: 1500000000000000000, 500, 3
- [ok] expiry: transferAuthorised refuses an expired signature
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "has": "if (block.timestamp >= _expires) revert SignatureExpired();", "line": 352}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 352-352: if (block.timestamp >= _expires) revert SignatureExpired();
- [ok] noncontract: transferAuthorised carries the nonContract modifier
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "has": "external override nonContract", "line": 351}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 351-351: ) external override nonContract {
- [ok] nonmod: nonContract requires the caller to be the transaction origin
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "has": "tx.origin != msg.sender", "lines": [392, 395]}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 392-395: modifier nonContract() { if (tx.origin != msg.sender) revert ContractCallBlocked(); _; }
- [ok] bypass: a transfer by transferAuthorised skips the public-transfer switch
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "has": "msg.sig == this.transferAuthorised.selector", "lines": [397, 402]}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 397-402: modifier transferAllowed(address from, address to) { bool isMinting = from == address(0); bool isBurning = to == address
- [ok] settoken: setTokenConfig, which sets the cap, is restricted to the contract manager
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "has": "onlyContractManager", "lines": [159, 163]}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 159-163: function setTokenConfig( uint256 _price, uint256 _maxSupply, uint256 _maxPerTransaction ) external override onlyContract
- [ok] buyon: purchases need allowBuy
    {"source": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "file": "src/contracts/HyperMintERC721A_2_3_0.sol", "has": "if (!generalConfig.allowBuy) revert BuyDisabled();", "line": 386}
    found: src/contracts/HyperMintERC721A_2_3_0.sol lines 386-386: if (!generalConfig.allowBuy) revert BuyDisabled();
- [ok] gencfg: allowBuy and allowPublicTransfer are on and no sale close date is set
    {"call": "0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce", "fn": "generalConfig()(string,string,string,string,bool,bool,uint256,uint256,uint256,uint256)", "is": ["Vanta Club", "VANTA", "https://api.hypermint.com/metadata/1748046e-a7e7-4988-8896-30395cf9b664", "https://api.hypermint.com/metadata/1748046e-a7e7-4988-8896-30395cf9b664/", true, true, 1708707600, 0, 500, 500]}
    found: Vanta Club, VANTA, https://api.hypermint.com/metadata/1748046e-a7e7-4988-8896-30395cf9b664, https://api.hypermint.com/metadata/1748046e-a7e7-4988-8896-30395cf9b664/, True, True, 1708707600, 0, 500, 50
