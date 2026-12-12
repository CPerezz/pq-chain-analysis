# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Smart-account admins must add a new key before moving to real code

Contract: unnamed 0xcfcc4fc4ba326439a3248ae1eef0745106a4542c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xcfcc4fc4ba326439a3248ae1eef0745106a4542c#code)

Why this severity: An account admin that takes real code stops counting here; it can first add a new admin key to its account.

What happens: Relayers issue and redeem Set tokens here for smart accounts, each call ECDSA-signed by an admin of the account. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is live for any Set token whose NAV issuance module is on; EmberBTCQuant left that module.

What the team can do: (left empty)

Evidence:
- [A signed issue](https://etherscan.io/tx/0x23cc01ba47e3d13fbcd0f9bb077250642378cc690cc7b3b53fb64123c89133b5) minted EmberBTCQuant; with one signature byte changed it now reverts as not the account's admin.
- [The code](https://etherscan.io/address/0xcfcc4fc4ba326439a3248ae1eef0745106a4542c#code) recovers the signer with ECDSA and asks the account isWhitelistAdmin; it has no ERC-1271 path.
- [ICA - ETH SMARTHODLING](https://etherscan.io/address/0x6d98808e46f47164e644900bbbe5458046f570b4) still has that module on, and a signed issue of it for the smart account runs at the block.

# Sentences of What happens

- what-1: Relayers issue and redeem Set tokens here for smart accounts, each call ECDSA-signed by an admin of the account.  (checks: bc-issue, bc-redeem, bc-recover, bc-prefix, bc-admin, call-stranger, call-badsig, tx-issue)
- what-2: An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: bc-recover, bc-no1271, call-badsig)
- what-3: It is live for any Set token whose NAV issuance module is on; EmberBTCQuant left that module.  (checks: live-ica, live-ica-min, live-ica-nosig, admin-slot, ica-mod, ica-name, nav, emb-mod)

# Other parts and their checks

- evidence-1: checks tx-issue, mint, set-name, call-badsig, call-orig
- evidence-2: checks bc-recover, bc-prefix, bc-admin, bc-adminmsg, bc-no1271
- evidence-3: checks live-ica, live-ica-min, ica-mod, ica-name, nav
- justification: checks bc-admin, call-badsig, sma-add-ok, sma-add-stranger
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] tx-issue: a relayer's signed issue through this contract succeeded on 2021-01-27
    {"tx": "0x23cc01ba47e3d13fbcd0f9bb077250642378cc690cc7b3b53fb64123c89133b5", "to": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "ok": true}
    found: block 11,739,902, to 0xcfcc4fc4ba326439a3248ae1eef0745106a4542c, succeeded
- [ok] mint: in that block EmberBTCQuant was transferred to the smart account named in the signed issue
    {"logs": "0x430a35baa51ddeaccf89092a5edbda47aaae78e4", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 11739902, "to": 11739902, "has": "5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a"}
    found: 1 logs in blocks 11,739,902 to 11,739,902, the last in block 11,739,902
- [ok] set-name: the Set token issued is EmberBTCQuant
    {"call": "0x430a35baa51ddeaccf89092a5edbda47aaae78e4", "fn": "name()(string)", "is": "EmberBTCQuant"}
    found: EmberBTCQuant
- [ok] bc-issue: the signed issue function (selector 0xe5afe353) is in the code
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "63e5afe353"}
    found: present in 6,858 bytes
- [ok] bc-redeem: the signed redeem function (selector 0x50d18c84) is in the code
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "6350d18c84"}
    found: present in 6,858 bytes
- [ok] bc-recover: the code calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "60019260a080820193601f1981019281900390910190855afa"}
    found: present in 6,858 bytes
- [ok] bc-prefix: the signed hash carries the Ethereum Signed Message prefix (ECDSA personal sign)
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "19457468657265756d205369676e6564204d6573736167653a0a3332"}
    found: present in 6,858 bytes
- [ok] bc-admin: the code calls isWhitelistAdmin(address) on another contract
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "63bb5f747b"}
    found: present in 6,858 bytes
- [ok] bc-adminmsg: the code holds the revert reason 'Signer is not the sma admin'
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "5369676e6572206973206e6f742074686520736d612061646d696e"}
    found: present in 6,858 bytes
- [ok] bc-no1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "has": "1626ba7e", "absent": true}
    found: absent in 6,858 bytes
- [ok] call-stranger: a caller that is not a whitelist admin of this contract cannot submit a signed issue
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "data": "0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a000000000000000000000000430a35baa51ddeaccf89092a5edbda47aaae78e4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000001c1a73e63000000000000000000000000000000000000000000000002eb615cd26b2dd69d000000000000000000000000000000000000000000000000000000000031d6e800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416fdc56e56d416ca0b30b123a7831dfb45bfc0b1dab92598d83414291b180f57e60c55698004252c3c03457aefc8aaba9a941821d87598b17f05b5ff8e4955bc81b00000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dEaD", "reverts_with": "WhitelistAdminRole: caller does not have the WhitelistAdmin role"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: WhitelistAdminRole: caller does not have the WhitelistAdmin role', 'data': '0x08c379a000000000000000000000)
- [ok] call-badsig: with one signature byte changed, the recovered address is not an admin of the smart account and the call reverts
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "data": "0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a000000000000000000000000430a35baa51ddeaccf89092a5edbda47aaae78e4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000001c1a73e63000000000000000000000000000000000000000000000002eb615cd26b2dd69d000000000000000000000000000000000000000000000000000000000031d6e800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416fdc56e56d416ca3b30b123a7831dfb45bfc0b1dab92598d83414291b180f57e60c55698004252c3c03457aefc8aaba9a941821d87598b17f05b5ff8e4955bc81b00000000000000000000000000000000000000000000000000000000000000", "from": "0x7fb6ac409fe00b2d3012bdc667814532f6614091", "reverts_with": "Signer is not the sma admin"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signer is not the sma admin', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000)
- [ok] call-orig: the original 2021 signature still passes the admin check at the block and fails only at a later step on the smart account
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "data": "0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a000000000000000000000000430a35baa51ddeaccf89092a5edbda47aaae78e4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000001c1a73e63000000000000000000000000000000000000000000000002eb615cd26b2dd69d000000000000000000000000000000000000000000000000000000000031d6e800000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416fdc56e56d416ca0b30b123a7831dfb45bfc0b1dab92598d83414291b180f57e60c55698004252c3c03457aefc8aaba9a941821d87598b17f05b5ff8e4955bc81b00000000000000000000000000000000000000000000000000000000000000", "from": "0x7fb6ac409fe00b2d3012bdc667814532f6614091", "reverts_with": "Low level function call failed to execute on the smart wallet"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Low level function call failed to execute on the smart wallet', 'data': '0x08c379a000000000000000000000000)
- [ok] relayer1: relayer 0x7fb6ac40 is a whitelist admin of this contract at the block
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "fn": "isWhitelistAdmin(address)(bool)", "args": ["0x7fb6ac409fe00b2d3012bdc667814532f6614091"], "is": true}
    found: True
- [ok] relayer2: relayer 0x90a8dc78 is a whitelist admin of this contract at the block
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "fn": "isWhitelistAdmin(address)(bool)", "args": ["0x90a8dc7885643c416050dcafe65a246736cb4029"], "is": true}
    found: True
- [ok] r1-eoa: relayer 0x7fb6ac40 has no code
    {"code": "0x7fb6ac409fe00b2d3012bdc667814532f6614091", "is": "empty"}
    found: empty, 0 bytes
- [ok] r1-nonce: relayer 0x7fb6ac40 has sent 2,153 transactions: a live key
    {"nonce": "0x7fb6ac409fe00b2d3012bdc667814532f6614091", "min": 2153}
    found: 2153
- [ok] r2-eoa: relayer 0x90a8dc78 has no code
    {"code": "0x90a8dc7885643c416050dcafe65a246736cb4029", "is": "empty"}
    found: empty, 0 bytes
- [ok] r2-nonce: relayer 0x90a8dc78 has sent 2,232 transactions: a live key
    {"nonce": "0x90a8dc7885643c416050dcafe65a246736cb4029", "min": 2232}
    found: 2232
- [ok] creator: the deployer is no longer a whitelist admin
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "fn": "isWhitelistAdmin(address)(bool)", "args": ["0x43c12d4eaec753b273669dc3d8b3d4b2ec10f563"], "is": false}
    found: False
- [ok] sma-admin: 0x4f8c1ebc is an admin of the smart account at the block
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "fn": "isWhitelistAdmin(address)(bool)", "args": ["0x4f8c1ebc119b054ee323f3eb799fe06f39344d65"], "is": true}
    found: True
- [ok] u-eoa: the smart account's admin 0x4f8c1ebc has no code
    {"code": "0x4f8c1ebc119b054ee323f3eb799fe06f39344d65", "is": "empty"}
    found: empty, 0 bytes
- [ok] u-nonce: the smart account's admin 0x4f8c1ebc has never sent a transaction; it only signs
    {"nonce": "0x4f8c1ebc119b054ee323f3eb799fe06f39344d65", "is": 0}
    found: 0
- [ok] sma-module: the smart account lists this contract as its first module
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "fn": "modules(uint256)(address)", "args": [0], "is": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c"}
    found: 0xcfcc4fc4ba326439a3248ae1eef0745106a4542c
- [ok] sma-add-ok: the account's admin can add another admin key by a direct call
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "data": "0x7362d9c80000000000000000000000000000000000000000000000000000000000000001", "from": "0x4f8c1ebc119b054ee323f3eb799fe06f39344d65", "is": "0x"}
    found: 0x
- [ok] sma-add-code: the direct call still works when the admin's address holds code
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "data": "0x7362d9c80000000000000000000000000000000000000000000000000000000000000001", "from": "0x4f8c1ebc119b054ee323f3eb799fe06f39344d65", "override": {"0x4f8c1ebc119b054ee323f3eb799fe06f39344d65": {"code": "0x6000"}}, "is": "0x"}
    found: 0x
- [ok] sma-add-stranger: only an admin of the smart account can add an admin
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "data": "0x7362d9c80000000000000000000000000000000000000000000000000000000000000001", "from": "0x000000000000000000000000000000000000dEaD", "reverts_with": "WhitelistAdminRole: caller does not have the WhitelistAdmin role"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: WhitelistAdminRole: caller does not have the WhitelistAdmin role', 'data': '0x08c379a000000000000000000000)
- [ok] sma-withdraw: the account's admin withdraws tokens from the smart account by a direct call, without this contract
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "data": "0x44004cc1000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000004f8c1ebc119b054ee323f3eb799fe06f39344d650000000000000000000000000000000000000000000000000000000000000001", "from": "0x4f8c1ebc119b054ee323f3eb799fe06f39344d65", "is": "0x"}
    found: 0x
- [ok] sma-invoke: the admin cannot make the smart account call the issuance module itself; only modules such as this contract can
    {"call": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "data": "0x8f6f03320000000000000000000000004f8c1ebc119b054ee323f3eb799fe06f39344d65000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "from": "0x4f8c1ebc119b054ee323f3eb799fe06f39344d65", "reverts_with": "Caller is not a valid module"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Caller is not a valid module', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000)
- [ok] nav: this contract issues and redeems through Set's NAV issuance module 0xcd34f1b9
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "fn": "navIssuanceModule()(address)", "is": "0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"}
    found: 0xcd34f1b92c6d0d03430ec4a410f758f7776a3504
- [ok] set-init: EmberBTCQuant no longer has that module enabled
    {"call": "0x430a35baa51ddeaccf89092a5edbda47aaae78e4", "fn": "isInitializedModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": false}
    found: False
- [ok] set-mods: EmberBTCQuant's modules at the block do not include 0xcd34f1b9
    {"call": "0x430a35baa51ddeaccf89092a5edbda47aaae78e4", "fn": "getModules()(address[])", "is": ["0xd8EF3cACe8b4907117a45B0b125c68560532F94D", "0x90F765F63E7DC5aE97d6c576BF693FB6AF41C129", "0xaB9a964c6b95fA529CA7F27DAc1E7175821f2334", "0x08f866c74205617B6F3903EF481798EcED10cDEC", "0xbe4aEdE1694AFF7F1827229870f6cf3d9e7a999c"]}
    found: ('0xd8ef3cace8b4907117a45b0b125c68560532f94d', '0x90f765f63e7dc5ae97d6c576bf693fb6af41c129', '0xab9a964c6b95fa529ca7f27dac1e7175821f2334', '0x08f866c74205617b6f3903ef481798eced10cdec', '0xbe4aede1694a
- [ok] ctrl-mod: Set's controller still lists the NAV issuance module, so a Set token can enable it
    {"call": "0xa4c8d221d8bb851f83aadd0223a8900a6921a349", "fn": "isModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": true}
    found: True
- [ok] other1: Set token 0x532777f4 still has the module enabled
    {"call": "0x532777f415735dad24ec97feeac62eb1f15cf128", "fn": "isInitializedModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": true}
    found: True
- [ok] other2: Set token 0x6d98808e still has the module enabled
    {"call": "0x6d98808e46f47164e644900bbbe5458046f570b4", "fn": "isInitializedModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": true}
    found: True
- [ok] other3: Set token 0x43622f53 still has the module enabled
    {"call": "0x43622f53d5cebd0bf459fc32ffcea852d26982b9", "fn": "isInitializedModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": true}
    found: True
- [ok] reentry: the reentrancy flag is in its resting state
    {"storage": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "slot": "0x33", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] live-ica: a relayer's signed issue of ICA - ETH SMARTHODLING (not EmberBTCQuant) for the smart account succeeds at the block once the signing key ...
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "data": "0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a0000000000000000000000006d98808e46f47164e644900bbbe5458046f570b4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e5f4c8f3e300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e19e73f6efbee169dea53819a8bc9de51b97e9b82d70fd43afc5aca7cf60130750f462619c1b76ce123f406a2b3390e1e1f78aa32bccd57b56b4ddb2adb3d3f11b00000000000000000000000000000000000000000000000000000000000000", "from": "0x90a8dc7885643c416050dcafe65a246736cb4029", "override": {"0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a": {"stateDiff": {"0x81742da1a297637ed11ef7f4f87f1d886ccf976ec0da343a0325c557e8b715a9": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x"}
    found: 0x
- [ok] live-ica-min: the same issue asking for an impossible minimum fails inside the smart wallet's call: the NAV issuance module really runs the issue
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "data": "0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a0000000000000000000000006d98808e46f47164e644900bbbe5458046f570b4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000c9f2c9cd04674edea40000000000000000000000000000000000000000000000000000000000000e5f4c8f3e300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041529225a2a674be4fd45137549de41b57b75da0f988b0b25b381bcd116496b7b216446a4d4b3187e18261df6b1b661532bf92938f31c6004aaa0c70f8eb03247c1c00000000000000000000000000000000000000000000000000000000000000", "from": "0x90a8dc7885643c416050dcafe65a246736cb4029", "override": {"0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a": {"stateDiff": {"0x81742da1a297637ed11ef7f4f87f1d886ccf976ec0da343a0325c557e8b715a9": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "Low level function call failed to execute on the smart wallet"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Low level function call failed to execute on the smart wallet', 'data': '0x08c379a000000000000000000000000)
- [ok] live-ica-nosig: without the admin entry the same call fails only on the signer check: the signature is what gates it
    {"call": "0xcfcc4fc4ba326439a3248ae1eef0745106a4542c", "data": "0xe5afe3530000000000000000000000005689ae0ad11c70b77fc78e12f1ec7abcaa4be89a0000000000000000000000006d98808e46f47164e644900bbbe5458046f570b4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e5f4c8f3e300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e19e73f6efbee169dea53819a8bc9de51b97e9b82d70fd43afc5aca7cf60130750f462619c1b76ce123f406a2b3390e1e1f78aa32bccd57b56b4ddb2adb3d3f11b00000000000000000000000000000000000000000000000000000000000000", "from": "0x90a8dc7885643c416050dcafe65a246736cb4029", "reverts_with": "Signer is not the sma admin"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signer is not the sma admin', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000)
- [ok] admin-slot: slot 151 of the smart account holds its admin role mapping: the real admin 0x4f8c1ebc is set there, as the override sets the test key
    {"storage": "0x5689ae0ad11c70b77fc78e12f1ec7abcaa4be89a", "slot": "0xc80e4de454cecb9b3fa33f6831d2134ee02372d8b0a2184c0a3d5f2a8ccb8e84", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] ica-mod: ICA - ETH SMARTHODLING has Set's NAV issuance module enabled
    {"call": "0x6d98808e46f47164e644900bbbe5458046f570b4", "fn": "isInitializedModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": true}
    found: True
- [ok] ica-name: the other Set token's name
    {"call": "0x6d98808e46f47164e644900bbbe5458046f570b4", "fn": "name()(string)", "is": "ICA - ETH SMARTHODLING"}
    found: ICA - ETH SMARTHODLING
- [ok] emb-mod: EmberBTCQuant no longer has the module enabled
    {"call": "0x430a35baa51ddeaccf89092a5edbda47aaae78e4", "fn": "isInitializedModule(address)(bool)", "args": ["0xcd34f1b92c6d0d03430ec4a410f758f7776a3504"], "is": false}
    found: False
