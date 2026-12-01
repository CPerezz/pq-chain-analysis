# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A two-owner wallet locks its ETH if an owner's account takes real code

Contract: unnamed 0x1cfd0ccd30e85eea9f7844897d5c187f793ad088
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,009, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x1cfd0ccd30e85eea9f7844897d5c187f793ad088#code)

Why this severity: Breaks only if an owner moves its account to real code; the owners can move the ETH out before that.

What happens: This wallet holds 0.559 ETH and runs a fixed two-owner code that recovers each signature with ECDSA and checks it against its stored owners. No function replaces the owners. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Move the ETH out with a signed execute before either owner's account takes real code.

Evidence:
- [A signed execute](https://etherscan.io/tx/0x019320d5629a61f5e3421dbe93abbc2d37bfd1848472ec2bccb4e88f1eb6a5f5) recovered both owners and succeeded.
- [The wallet's code](https://etherscan.io/address/0x12194a21bca6ec9504a85ed0a27c736b27980fff#code) has a once-only setup, a signed execute, getOwners and a hash view, and no owner setter.

# Sentences of What happens

- what-1: This wallet holds 0.559 ETH and runs a fixed two-owner code that recovers each signature with ECDSA and checks it against its stored owners.  (checks: bal, proxy, slot0, ecrec, order, own0, own1)
- what-2: No function replaces the owners. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: setup, dispatch)

# Other parts and their checks

- evidence-1: checks tx
- evidence-2: checks dispatch, setup
- justification: checks ecrec, dcall, setup
- action: checks dcall, execsel
- whose (users): checks own0, own1, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode
- facts the author states beside the tool's: {"proxy_of": "0x12194a21bca6ec9504a85ed0a27c736b27980fff"}

# The author's checks, as run

- [ok] proxy: the proxy delegates every call to the address in slot 0 and has no other code
    {"bytecode": "0x1cfd0ccd30e85eea9f7844897d5c187f793ad088", "has": "6001600160a01b03600054163660008037600080366000845af4"}
    found: present in 102 bytes
- [ok] slot0: slot 0 points at the wallet implementation
    {"storage": "0x1cfd0ccd30e85eea9f7844897d5c187f793ad088", "slot": "0x0", "is": "0x00000000000000000000000012194a21bca6ec9504a85ed0a27c736b27980fff"}
    found: 0x00000000000000000000000012194a21bca6ec9504a85ed0a27c736b27980fff
- [ok] dispatch: the signed function 0x58cb5e5a (an execute taking address, value, data, operation and signatures) is in the dispatcher
    {"bytecode": "0x12194a21bca6ec9504a85ed0a27c736b27980fff", "has": "6358cb5e5a"}
    found: present in 3,438 bytes
- [ok] execsel: getOwners lists the owners
    {"selector": "0x12194a21bca6ec9504a85ed0a27c736b27980fff", "fn": "getOwners()"}
    found: 0xa0e67e2b present
- [ok] setup: setup reverts once run, so the owner set is written once
    {"bytecode": "0x12194a21bca6ec9504a85ed0a27c736b27980fff", "has": "436f6e747261637420686173206265656e20736574207570206265666f7265"}
    found: present in 3,438 bytes
- [ok] order: signers must be given in ascending order and matched to owners
    {"bytecode": "0x12194a21bca6ec9504a85ed0a27c736b27980fff", "has": "5369676e657273206e6f7420696e20616c7068616e756d65726963206f726465"}
    found: present in 3,438 bytes
- [ok] ecrec: signatures are recovered by a staticcall that forwards all gas
    {"bytecode": "0x12194a21bca6ec9504a85ed0a27c736b27980fff", "has": "6020604051602081039080840390855afa"}
    found: present in 3,438 bytes
- [ok] dcall: a signed execute can run a delegate call in the wallet's storage
    {"bytecode": "0x12194a21bca6ec9504a85ed0a27c736b27980fff", "has": "6578656375746544656c656761746543616c6c206661696c6564"}
    found: present in 3,438 bytes
- [ok] own0: first owner
    {"storage": "0x1cfd0ccd30e85eea9f7844897d5c187f793ad088", "slot": "0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace", "is": "0x0000000000000000000000004379feebe7546f00b2d445712ff2c34ac961b4c1"}
    found: 0x0000000000000000000000004379feebe7546f00b2d445712ff2c34ac961b4c1
- [ok] own1: second owner
    {"storage": "0x1cfd0ccd30e85eea9f7844897d5c187f793ad088", "slot": "0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5acf", "is": "0x000000000000000000000000f3f722f6ca6026fb7cc9b63523bbc6a73d3aad39"}
    found: 0x000000000000000000000000f3f722f6ca6026fb7cc9b63523bbc6a73d3aad39
- [ok] n0: the first owner is a plain account
    {"code": "0x4379feebe7546f00b2d445712ff2c34ac961b4c1", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: the second owner is a live account
    {"nonce": "0xf3f722f6ca6026fb7cc9b63523bbc6a73d3aad39", "is": 71}
    found: 71
- [ok] bal: the wallet holds 0.559 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1cfd0ccd30e85eea9f7844897d5c187f793ad088"], "is": "559302813291286721"}
    found: 559302813291286721
- [ok] tx: a signed execute succeeded
    {"tx": "0x019320d5629a61f5e3421dbe93abbc2d37bfd1848472ec2bccb4e88f1eb6a5f5", "to": "0x1cfd0ccd30e85eea9f7844897d5c187f793ad088", "ok": true}
    found: block 8,807,468, to 0x1cfd0ccd30e85eea9f7844897d5c187f793ad088, succeeded
