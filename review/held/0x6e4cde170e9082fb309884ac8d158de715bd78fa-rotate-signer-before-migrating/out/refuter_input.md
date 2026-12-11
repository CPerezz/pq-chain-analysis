# The author proposes: not-affected

The signature gate is not reachable here and the trusted key is unset. The stored round is zero, so every deposit call reverts before a signature is recovered; the stored validator key is zero, and a recovery to the zero address counts as invalid, so no signature could pass even if one were reached. The owner is unset, so no owner function can set a key or a round. The contract was never initialized: its initialization flag is zero, no deposit was ever accepted, and it holds no ether. The one-time initializer, which would install a validator key and make its caller the owner, is still open and had not been called at the block.

Questions:
- The row counts two addresses running this code and the dossier carries no address for the second copy: if that copy is initialized and in use, it needs its own row, which this disproof does not settle.

# The author's checks, as run

- [ok] round-zero: the stored round is zero at the block
    {"call": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "fn": "currentRound()(uint256)", "is": 0}
    found: 0
- [ok] round-check: a deposit reverts while the stored round is zero, before any signature is recovered
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 135, "has": "if (currentRound != round || currentRound == 0) revert InvalidRound();"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 135-135: if (currentRound != round || currentRound == 0) revert InvalidRound();
- [ok] paused-false: the contract is not paused; the zero round is what stops deposits, not a pause
    {"call": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] verify-call: the deposit is the call path into the signature verification
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 148, "has": "if (!_verify(_msgSender(), round, mpwrInAmount, lock, ethAmount, timestamp, signature)) revert FailedVerify();"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 148-148: if (!_verify(_msgSender(), round, mpwrInAmount, lock, ethAmount, timestamp, signature)) revert FailedVerify();
- [ok] recover-line: the verification recovers the signature's address, and this is the only recovery in the contract's source
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 343, "has": "address messageSender = messageHash.recover(_signature);"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 343-343: address messageSender = messageHash.recover(_signature);
- [ok] match-validator: the recovered address is compared with the stored validator key
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 345, "has": "if (messageSender != validator) return false;"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 345-345: if (messageSender != validator) return false;
- [ok] validator-zero: the stored validator key reads zero: it is unset (the contract's fourth own variable, from slot 201 after the base contracts' storage)
    {"storage": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "slot": 204, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] ecdsa-zero: a recovery to the zero address is treated as an invalid signature
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [157, 159], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 157-159: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-revert: an invalid recovery reverts rather than returning the zero address, so a zero validator can never be matched
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [26, 27], "has": "revert(\"ECDSA: invalid signature\")"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 26-27: } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");
- [ok] owner-zero: the owner is unset at the block
    {"call": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] set-validator: only the owner can install another validator key
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 364, "has": "function setValidator(address _validator) external onlyOwner {"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 364-364: function setValidator(address _validator) external onlyOwner {
- [ok] round-setter: only the owner can raise the round, so the deposit path cannot be armed either
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 373, "has": "function setCurrentRound(uint256 _round) external onlyOwner {"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 373-373: function setCurrentRound(uint256 _round) external onlyOwner {
- [ok] init-flag: the initialization flag reads zero: the one-time initializer has never run
    {"storage": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-sets-key: the initializer is what would install the validator key
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "lines": [106, 109], "has": "validator = _validator;"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 106-109: wethToken = _wethToken; mpwrToken = _mpwrToken; llcGift = _llcGift; validator = _validator;
- [ok] init-sets-owner: the initializer calls the owner initialization
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "line": 100, "has": "__Ownable_init();"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 100-100: __Ownable_init();
- [ok] ownable-init: initializing makes its caller the owner
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "line": 34, "has": "_transferOwnership(_msgSender());"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 34-34: _transferOwnership(_msgSender());
- [ok] init-open: the initializer is external and carries no access control beyond the one-time guard
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "contracts/mpwr-lp-migration/mpwr-migration.sol", "lines": [92, 98], "has": "external initializer"}
    found: contracts/mpwr-lp-migration/mpwr-migration.sol lines 92-98: function initialize( address _wethToken, address _mpwrToken, address _llcGift, address _validator, address _position ) e
- [ok] init-guard: the one-time guard still lets the initializer run while the flag is zero, so anyone could call it
    {"source": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 81, "has": "isTopLevelCall && _initialized < 1"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 81-81: (isTopLevelCall && _initialized < 1) || (!AddressUpgradeable.isContract(address(this)) && _initialized == 1),
- [ok] staked-zero: the staked count is zero: no deposit was ever accepted
    {"call": "0x6e4cde170e9082fb309884ac8d158de715bd78fa", "fn": "totalStaked()(uint256)", "is": 0}
    found: 0
- [ok] eth-zero: the address holds no ether
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6e4cde170e9082fb309884ac8d158de715bd78fa"], "is": 0}
    found: 0
