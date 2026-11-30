# The card, as a reader sees it

[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Dicether players lose server-signed winnings if the server key takes real code

Contract: GameChannel 0xa867bf8447ec6f614ea996057e3d769b76a8aa0e
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $212, the operator's own (this address)
Activity: 458 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code)

Why this severity: Players rely on server-signed states; the fixed server's signature is checked only when they redeem.

What happens: Players play off chain on game states the server signs and redeem the latest one on chain to be paid. If the server account takes real code, those states stop verifying; a player can only force-end on the stored state and loses the winnings the server signed since. No game is open at the block.

What the team can do: Keep server account 0x437ec750 free of real code until a contract that can ask the server another way replaces this one.

Evidence:
- [verify](https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code) recovers the signer with ecrecover and requires it to equal the server address.
- [userForceGameEnd](https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code) settles on the balance stored on chain, which only a signed conflict state updates.

# Sentences of What happens

- what-1: Players play off chain on game states the server signs and redeem the latest one on chain to be paid.  (checks: user-end, conflict)
- what-2: If the server account takes real code, those states stop verifying; a player can only force-end on the stored state and loses the winnings the server signed since. No game is open at the block.  (checks: ecdsa, force-end, stored, active0)

# Other parts and their checks

- evidence-1: checks ecdsa, user-end
- evidence-2: checks force-end, stored
- justification: checks ecdsa, user-end, server-fixed
- action: checks server-eoa, server-set, server-fixed
- whose (operator): checks house-stake, eth-bal, active0
- pattern PQ-15, severity CRITICAL, impact funds-loss, evidence level source

# The author's checks, as run

- [ok] ecdsa: verify recovers the signer with ecrecover and compares it with the expected address
    {"source": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "file": "GameChannelBase.sol", "lines": [423, 424], "has": "ecrecover(_hash, v, r, s)"}
    found: GameChannelBase.sol lines 423-424: address addressRecover = ecrecover(_hash, v, r, s); require(addressRecover == _address, "inv sig");
- [ok] user-end: userEndGame checks the server's signature over the state the player submits
    {"source": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "file": "GameChannel.sol", "lines": [133, 155], "has": "serverAddress"}
    found: GameChannel.sol lines 133-155: function userEndGame( uint32 _roundId, int _balance, bytes32 _serverHash, bytes32 _userHash, uint _gameId, address _cont
- [ok] conflict: userEndGameConflict also checks the server's signature
    {"source": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "file": "GameChannelConflict.sol", "lines": [112, 137], "has": "serverAddress"}
    found: GameChannelConflict.sol lines 112-137: function userEndGameConflict( uint32 _roundId, uint8 _gameType, uint _num, uint _value, int _balance, bytes32 _serverHas
- [ok] force-end: userForceGameEnd settles on the balance stored on chain
    {"source": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "file": "GameChannelConflict.sol", "lines": [233, 250], "has": "game.balance,"}
    found: GameChannelConflict.sol lines 233-250: function userForceGameEnd(uint _gameId) public { address payable userAddress = payable(msg.sender); uint gameId = userGa
- [ok] stored: the stored balance is written in the conflict path that follows a valid signature
    {"source": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "file": "GameChannelConflict.sol", "line": 303, "has": "game.balance = _balance;"}
    found: GameChannelConflict.sol lines 303-303: game.balance = _balance;
- [ok] server-fixed: the server address is set in the constructor
    {"source": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "file": "GameChannelBase.sol", "line": 175, "has": "serverAddress = _serverAddress;"}
    found: GameChannelBase.sol lines 175-175: serverAddress = _serverAddress;
- [ok] server-eoa: the server account has no code at the block
    {"code": "0x437ec7503dff1b5f5ab4dab4455c45a270629f4d", "is": "empty"}
    found: empty, 0 bytes
- [ok] server-set: the server address at the block
    {"call": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "fn": "serverAddress()(address)", "is": "0x437ec7503dff1b5f5ab4dab4455c45a270629f4d"}
    found: 0x437ec7503dff1b5f5ab4dab4455c45a270629f4d
- [ok] active0: no game is open at the block
    {"call": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "fn": "activeGames()(uint256)", "is": "0"}
    found: 0
- [ok] house-stake: house stake is 0.117389376 ETH
    {"call": "0xa867bf8447ec6f614ea996057e3d769b76a8aa0e", "fn": "houseStake()(uint256)", "is": "117389376000000000"}
    found: 117389376000000000
- [ok] eth-bal: the contract's whole ETH balance equals the house stake
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa867bf8447ec6f614ea996057e3d769b76a8aa0e"], "is": "117389376000000000"}
    found: 117389376000000000
