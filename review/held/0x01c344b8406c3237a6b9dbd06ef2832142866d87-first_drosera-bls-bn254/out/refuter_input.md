# The author proposes: question



Questions:
- What does a claim through implementation 0xd569cb695a30f7dc593190c69e04cc4748e5def0 (selector 0x96051d56, unverified) gate: which trap responses it invokes and what they can move, and what it pays operators? Without that the impact of forged operator BLS keys cannot be rated.
- Does the pairing check use operator BLS public keys registered at opt-in (OperatorOptedIntoTrap), and can the owner Safe 0xf5cd89a836860a6e634785a3244a745990248935 (2 of 7) reroute the claim selector? The router has owner()/transferOwnership but no routing setter in its own code; which implementation sets the selector map (needs the router's logs or the other implementations)?
- Is Drosera still in use here: the router had no transaction in the 90 days to the block.

# The author's checks, as run

- [ok] code: the router holds 839 bytes of code
    {"code": "0x01c344b8406c3237a6b9dbd06ef2832142866d87", "is": "contract", "bytes": 839}
    found: contract, 839 bytes
- [ok] route: the selector map routes 0x96051d56 to 0xd569cb69
    {"storage": "0x01c344b8406c3237a6b9dbd06ef2832142866d87", "slot": "0x1ce8359a59d4db74499484e36c827a7dcc3601a9cfe34e3957ce62c9230efea5", "is": "0x000000000000000000000000d569cb695a30f7dc593190c69e04cc4748e5def0"}
    found: 0x000000000000000000000000d569cb695a30f7dc593190c69e04cc4748e5def0
- [ok] owner: the router's owner
    {"call": "0x01c344b8406c3237a6b9dbd06ef2832142866d87", "fn": "owner()(address)", "is": "0xf5cd89a836860a6e634785a3244a745990248935"}
    found: 0xf5cd89a836860a6e634785a3244a745990248935
- [ok] threshold: the owner is a Safe with threshold 2
    {"call": "0xf5cd89a836860a6e634785a3244a745990248935", "fn": "getThreshold()(uint256)", "is": "2"}
    found: 2
