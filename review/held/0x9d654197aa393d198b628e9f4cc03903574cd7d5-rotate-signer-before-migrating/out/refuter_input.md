# The author proposes: not-affected

An owner that moves its account to real code is not refused here: the plugin reads the stored owner's code size and asks an owner that has code through ERC-1271, and an owner with no code is checked with ecrecover, where the change cannot alter the answer. Passkey owners are checked on P-256, which the change does not touch. The keys are stored here and a function replaces them, but the change takes no signature away from either kind of key.

# The author's checks, as run

- [ok] name: the contract names itself the Webauthn Owner Plugin
    {"call": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "fn": "NAME()(string)", "is": "Webauthn Owner Plugin"}
    found: Webauthn Owner Plugin
- [ok] author: the contract names its author Exactly
    {"call": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "fn": "AUTHOR()(string)", "is": "Exactly"}
    found: Exactly
- [ok] guard: the stored owner's code size is read, and a jump is taken when it is not zero; the fall-through checks a 64-byte signature
    {"bytecode": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "has": "604051853b61218a57826040811461212a57"}
    found: present in 17,345 bytes
- [ok] erc1271: the branch the code-size test jumps to builds the ERC-1271 selector 0x1626ba7e
    {"bytecode": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "has": "5b631626ba7e60e01b"}
    found: present in 17,345 bytes
- [ok] ecrecover: ecrecover is called on 0x01 with an 0x80-byte input and all gas
    {"bytecode": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "has": "6020600160805f60015afa"}
    found: present in 17,345 bytes
- [ok] p256: the P-256 group order constant: passkey owners are checked on the P-256 curve
    {"bytecode": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "has": "7fffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc63254f"}
    found: present in 17,345 bytes
- [ok] keys: this account's stored owner is one passkey key, its y not zero
    {"call": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "fn": "ownersPublicKeysOf(address)((uint256,uint256)[])", "args": ["0xe678165c3943179f8811ff45b2cbdf948589af87"], "is": [["25990697911581146124513407659537360142758399377271668140867412532520881665573", "39128528249367896200775740562860251538426753453288667567794555916408728787778"]]}
    found: ((25990697911581146124513407659537360142758399377271668140867412532520881665573, 39128528249367896200775740562860251538426753453288667567794555916408728787778),)
- [ok] account: the account whose passkey owner is stored here is a contract
    {"code": "0xe678165c3943179f8811ff45b2cbdf948589af87", "is": "contract"}
    found: contract, 61 bytes
- [ok] update: the function that adds and removes an account's owners is in the code
    {"selector": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "fn": "updateOwners(address[],address[])"}
    found: 0x39562247 present
- [ok] updatekeys: the function that adds and removes an account's passkey owners is in the code
    {"selector": "0x9d654197aa393d198b628e9f4cc03903574cd7d5", "fn": "updateOwnersPublicKeys((uint256,uint256)[],(uint256,uint256)[])"}
    found: 0xdbd80038 present
