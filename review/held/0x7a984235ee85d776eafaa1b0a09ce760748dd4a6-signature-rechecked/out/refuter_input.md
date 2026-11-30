# The author proposes: question



Questions:
- Does any block producer in the bridge's stored NEAR validator set (or the set a new head would bring) use a secp256k1 key? Only those signatures go through ecrecover in challenge; ed25519 keys go to the verifier at 0x88f975d5a1153ea92af66e7c4292576a329c04b6 and are unaffected. Settling it needs the set decoded from the init and head-submission calldata.
- Who holds the 3 ETH in the contract? The last submitter 0xaf2f58269304ff2647dc2cd0e6c5252287ab2540 has a balance of 0; the depositor needs Deposit logs or transactions.
- The bridge has been idle since its last head (challenge window closed at timestamp 1611352615, January 2021): is it still meant to be used, i.e. could a relayer with a 3 ETH lock submit a new head today?

# The author's checks, as run

- [ok] challenge: challenge exists
    {"selector": "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6", "fn": "challenge(address,uint256)"}
    found: 0xacb99828 present
- [ok] ecrec: the producer signature check exists
    {"selector": "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6", "fn": "checkBlockProducerSignatureInHead(uint256)"}
    found: 0xa3155fbb present
- [ok] lock: a relayer locks 3 ETH
    {"call": "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6", "fn": "lockEthAmount()(uint256)", "is": "3000000000000000000"}
    found: 3000000000000000000
- [ok] lastvalid: the last head's challenge window ended in January 2021
    {"storage": "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6", "slot": "0x20", "is": "0x00000000000000000000000000000000000000000000000000000000600b4a27"}
    found: 0x00000000000000000000000000000000000000000000000000000000600b4a27
- [ok] sub: the last submitter has no lock left
    {"call": "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6", "fn": "balanceOf(address)(uint256)", "args": ["0xaf2f58269304ff2647dc2cd0e6c5252287ab2540"], "is": "0"}
    found: 0
- [ok] bal: the contract holds 3 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"], "is": "3000000000000000000"}
    found: 3000000000000000000
