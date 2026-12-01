# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
An unnamed Oraclize crate sale's fixed gas blocks a retry of its unopened crate

Contract: unnamed 0xedb69fe5c154eb74d1a5d48203b43086d812ad77
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $1, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x1d6a4f494a6a15944b803dff6bd9354d05e1ab1f1a876557a96b1b0a79ede190.sol)

Why this severity: The 3,000 gas is a literal call operand and the code is not a proxy; pause, withdraw and ownership never touch it.

What happens: Crates open on an Oraclize random number whose proof a 3,000-gas ecrecover checks; EIP-8151 fails every proof. Sales closed in February 2018; its one crate sold is unopened. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

What the team can do: Withdraw the 0.0004 ETH with withdraw() and settle the buyer: the crate opens only if Provable answers again.

Evidence:
- The [runtime code](https://etherscan.io/address/0xedb69fe5c154eb74d1a5d48203b43086d812ad77#code) calls address 1 with a constant 3,000 gas.
- Provable answered the one [crate purchase](https://etherscan.io/tx/0xe45646dfd148e9f2bbd0b2291531bd92e01bf4f2644396b0379b93942eefd419)'s query at block 5,036,097, and that callback failed; the crate has been unopened since February 2018, and EIP-8151 only stops any answer sent again.

# Sentences of What happens

- what-1: Crates open on an Oraclize random number whose proof a 3,000-gas ecrecover checks; EIP-8151 fails every proof.  (checks: gascall, cbgate)
- what-2: Sales closed in February 2018; its one crate sold is unopened.  (checks: saleend, tsgate, sold, oldsold, buytx, robots)
- what-3: Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.  (checks: myconn, resolver, unreg, s2unreg, n1a, n1b, n2a, n2b, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gascall
- evidence-2: checks buytx, cbtx, cbthen, robots
- justification: checks gascall, notproxy
- action: checks withdraw, owner, ownercode
- whose (users): checks buytx, robots, bal
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] gascall: the runtime code calls the ecrecover precompile with a constant 3,000 gas
    {"bytecode": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "has": "60006001610bb8f1"}
    found: present in 18,866 bytes
- [ok] cbgate: the 3-argument Oraclize proof callback is in the dispatcher
    {"selector": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "fn": "__callback(bytes32,string,bytes)"}
    found: 0x38bbfa50 present
- [ok] notproxy: the address runs its own code, not a proxy
    {"code": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "is": "contract"}
    found: contract, 18,866 bytes
- [ok] saleend: the sale's end time is 1518699600 (15 February 2018)
    {"call": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "data": "0x99110d3c", "is": "0x000000000000000000000000000000000000000000000000000000005a858450"}
    found: 0x000000000000000000000000000000000000000000000000000000005a858450
- [ok] cbtx: Provable answered from 0x2658...2d51 two blocks later (block 5,036,097) and the callback failed
    {"tx": "0x73c5accf52bb5d386f8c7c6fef9229485d5cdf296232f2d8c9e0abcdf18a2d57", "to": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "ok": false}
    found: block 5,036,097, to 0xedb69fe5c154eb74d1a5d48203b43086d812ad77, failed
- [ok] cbthen: 0x2658...2d51 was the registered sender then
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "at": 5036096}
    found: 0x26588a9301b0428d95e6fc3a5024fce8bec12d51
- [ok] tsgate: purchases require block.timestamp below that end time
    {"bytecode": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "has": "635a8584504210"}
    found: present in 18,866 bytes
- [ok] sold: 1,032 crates counted
    {"call": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "fn": "cratesSold()(uint32)", "is": "1032"}
    found: 1032
- [ok] oldsold: 1,031 of them from before this contract, so one sold here
    {"call": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "fn": "oldCratesSold()(uint32)", "is": "1031"}
    found: 1031
- [ok] buytx: the crate purchase by 0x5a4d...a0d9 at block 5,036,095 succeeded and queued a Provable query
    {"tx": "0xe45646dfd148e9f2bbd0b2291531bd92e01bf4f2644396b0379b93942eefd419", "to": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "ok": true}
    found: block 5,036,095, to 0xedb69fe5c154eb74d1a5d48203b43086d812ad77, succeeded
- [ok] robots: the buyer has no robot: the crate was never opened
    {"call": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "fn": "getRobotCountForUser(address)(uint256)", "args": ["0x5a4d185c590c5815a070ed62c278e665d137a0d9"], "is": "0"}
    found: 0
- [ok] bal: the contract holds 0.0004 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xedb69fe5c154eb74d1a5d48203b43086d812ad77"], "is": "400000000000000"}
    found: 400000000000000
- [ok] withdraw: withdraw() succeeds for the owner, sending the whole balance out
    {"call": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "data": "0x3ccfd60b", "from": "0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36", "is": "0x"}
    found: 0x
- [ok] owner: the owner is 0xcfe4...8b36
    {"call": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "fn": "owner()(address)", "is": "0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36"}
    found: 0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36
- [ok] ownercode: the owner is an account without code
    {"code": "0xcfe47bb8f1c6cde04e4ba73a89747e7f62f98b36", "is": "empty"}
    found: empty, 0 bytes
- [ok] myconn: the stored Provable connector is 0x3dbd...fcf6
    {"storage": "0xedb69fe5c154eb74d1a5d48203b43086d812ad77", "slot": "0x2", "is": "0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] resolver: the mainnet Provable resolver names connector 0x3dbd...fcf6
    {"call": "0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed", "fn": "getAddress()(address)", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] unreg: Provable's historical callback sender is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] s2unreg: the second known sender is not registered either
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] n1a: the first known sender's count at block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] n1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] n2a: the second known sender's count at block 14,000,000 (January 2022)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] n2b: unchanged at the block
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] connadmin: the connector's admin is 0xa35f...61cb
    {"storage": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "slot": "0x3", "is": "0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb"}
    found: 0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb
- [ok] admincode: the admin is an account with no code, which can still register a callback sender
    {"code": "0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] addcb: the connector has addCbAddress, the admin's way to register a callback sender
    {"selector": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "addCbAddress(address,bytes1)"}
    found: 0x627fd3bb present
