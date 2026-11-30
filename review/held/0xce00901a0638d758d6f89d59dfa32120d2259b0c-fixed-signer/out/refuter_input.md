# The card, as a reader sees it

[HIGH] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Gluon Custodian exits fail if its fixed operator takes real code

Contract: Custodian 0xce00901a0638d758d6f89d59dfa32120d2259b0c
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $62,581, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xce00901a0638d758d6f89d59dfa32120d2259b0c#code)

Why this severity: Users present operator-signed entries later; the operator is fixed and nothing else moves those funds.

What happens: It is switched off for good and holds 34.68 ETH. Users exit with entries the operator signed with ECDSA; that key is fixed at deployment. If the operator's account takes real code, those entries stop verifying and their balances stay locked; unconfirmed deposits still exit.

What the team can do: Keep operator account 0x5ccaaae7 free of real code; tell users holding signed entries to exit now.

Evidence:
- [withdraw and exitOnHalt](https://etherscan.io/address/0xce00901a0638d758d6f89d59dfa32120d2259b0c#code) require the operator's ECDSA signature on the entry; operator is set only in the constructor.

# Sentences of What happens

- what-1: It is switched off for good and holds 34.68 ETH. Users exit with entries the operator signed with ECDSA; that key is fixed at deployment.  (checks: eth, deposit, ison, off-final, exit-halt-sig, withdraw-sig, op-set)
- what-2: If the operator's account takes real code, those entries stop verifying and their balances stay locked; unconfirmed deposits still exit.  (checks: exit-halt-sig, no-1271, reclaim-on-halt, recover, xfer-reclaim)

# Other parts and their checks

- evidence-1: checks withdraw-sig, exit-halt-sig, op-set
- justification: checks exit-halt-sig, exit-halt-caller, withdraw-sig, op-set, ison, submit-on
- action: checks op, op-code, exit-halt-sig
- whose (users): checks deposit
- pattern PQ-15, severity HIGH, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] deposit: ETH sent in is recorded as the sender's deposit
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 542, "has": "function () external payable { deposit(msg.sender, ETH, msg.value); }"}
    found: Custodian.sol lines 542-542: function () external payable { deposit(msg.sender, ETH, msg.value); }
- [ok] ison: the contract is switched off
    {"call": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "fn": "isOn()(bool)", "args": [], "is": "false"}
    found: False
- [ok] off-final: the switch only turns off
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 127, "has": "permanently turn-off functionality"}
    found: Custodian.sol lines 127-127: /* using a master switch, allowing to permanently turn-off functionality */
- [ok] exit-halt-sig: exitOnHalt requires the operator's signature on the entry
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 710, "has": "verifySignedBy(entry.hash, signature, operator);"}
    found: Custodian.sol lines 710-710: verifySignedBy(entry.hash, signature, operator);
- [ok] withdraw-sig: withdraw requires the operator's signature on the entry
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 666, "has": "verifySignedBy(entry.hash, signature, operator);"}
    found: Custodian.sol lines 666-666: verifySignedBy(entry.hash, signature, operator);
- [ok] op-set: operator is written only in the constructor
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 491, "has": "operator = _operator;"}
    found: Custodian.sol lines 491-491: operator = _operator;
- [ok] recover: the signature is recovered with ecrecover
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 529, "has": "ecrecover(hash, v, r, s);"}
    found: Custodian.sol lines 529-529: return (v != 27 && v != 28) ? (address(0)) : ecrecover(hash, v, r, s);
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"bytecode": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "has": "1626ba7e", "absent": true}
    found: absent in 19,268 bytes
- [ok] op: the operator key
    {"call": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "fn": "operator()(address)", "args": [], "is": "0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8"}
    found: 0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8
- [ok] op-code: the operator account has no code
    {"code": "0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8", "is": "empty"}
    found: empty, 0 bytes
- [ok] op-nonce: the operator has sent 83,660 transactions
    {"nonce": "0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8", "is": 83660}
    found: 83660
- [ok] eth: the contract holds 34.68 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xce00901a0638d758d6f89d59dfa32120d2259b0c"], "is": "34679192389419426004"}
    found: 34679192389419426004
- [ok] exit-halt-caller: the entry's account presents its operator-signed entry
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 711, "has": "require(entry.account == msg.sender, \"claimant must be entry's account\");"}
    found: Custodian.sol lines 711-711: require(entry.account == msg.sender, "claimant must be entry's account");
- [ok] submit-on: no new roots can be submitted while off
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 749, "has": "function submit(uint gblockNumber, bytes32 withdrawalsRoot, bytes32 depositsRoot, bytes32 balancesRoot) external whenOn {"}
    found: Custodian.sol lines 749-749: function submit(uint gblockNumber, bytes32 withdrawalsRoot, bytes32 depositsRoot, bytes32 balancesRoot) external whenOn 
- [ok] reclaim-excluded: reclaimDeposit returns a deposit proven absent from a confirmed gblock, without a signature
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 573, "has": "require(currentGblockNumber > record.designatedGblock && record.designatedGblock != 0"}
    found: Custodian.sol lines 573-573: require(currentGblockNumber > record.designatedGblock && record.designatedGblock != 0, "designated gblock is unconfirmed
- [ok] reclaim-on-halt: reclaimDepositOnHalt covers only unconfirmed deposits
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 590, "has": "require(record.designatedGblock >= currentGblockNumber, \"designated gblock is already confirmed; use exitOnHalt instead\");"}
    found: Custodian.sol lines 590-590: require(record.designatedGblock >= currentGblockNumber, "designated gblock is already confirmed; use exitOnHalt instead"
- [ok] xfer-reclaim: a reclaim pays the depositor
    {"source": "0xce00901a0638d758d6f89d59dfa32120d2259b0c", "file": "Custodian.sol", "line": 597, "has": "transfer(record.quantity, record.asset, record.account);"}
    found: Custodian.sol lines 597-597: transfer(record.quantity, record.asset, record.account);
