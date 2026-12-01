# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks ETH only once all three signers take real code

Contract: unnamed 0xe484066dea51dad28c3ac5864a3c949b73ae1d9e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $668, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xe484066dea51dad28c3ac5864a3c949b73ae1d9e#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.370 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xe484066dea51dad28c3ac5864a3c949b73ae1d9e#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.
- [A signed payout](https://etherscan.io/tx/0x5a7b89cc1a18831df94ce7312177c7bed0cbbb666116915fa8d54c258317c0d6) succeeded; the three signers hold no code at the block.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ether, ecrec, precomp, issigner, notself, fixedsigners, dispatch, s3)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.370 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, fixedsigners)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, precomp, issigner, notself
- evidence-2: checks payout, c0, c1, c2
- justification: checks callergate, ecrec, issigner, notself, fixedsigners
- action: checks s0, s1, s2, s3, fixedsigners, dispatch, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists nine functions; none sets signers
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "608060405260043610610099576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c357"}
    found: present in 6,884 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "8061092133610ce2565b151561099557604051"}
    found: present in 6,884 bytes
- [ok] ether: the gated routine hashes an ETHER operation, so it is sendMultiSig's body
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "80807f4554484552000000000000000000000000000000000000000000000000000000"}
    found: present in 6,884 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "60206040516020810390808403906000865af115801561128a57"}
    found: present in 6,884 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "5b6001868285"}
    found: present in 6,884 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "5b61104681610ce2565b15156110ba57"}
    found: present in 6,884 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561115c57"}
    found: present in 6,884 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] fixedsigners: the signers array holds three entries
    {"storage": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "slot": "0x0000000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0 at the block
    {"call": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "signers(uint256)(address)", "args": [0], "is": "0xc0d716304f1afa74eeb323b35d287ed819be1433"}
    found: 0xc0d716304f1afa74eeb323b35d287ed819be1433
- [ok] s1: signer 1 at the block
    {"call": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "signers(uint256)(address)", "args": [1], "is": "0x1d36332fbdff2392707369b85958adce383006d8"}
    found: 0x1d36332fbdff2392707369b85958adce383006d8
- [ok] s2: signer 2 at the block
    {"call": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "signers(uint256)(address)", "args": [2], "is": "0x4b1593b6f97b9bda6e796a60d64e1a3990c3146a"}
    found: 0x4b1593b6f97b9bda6e796a60d64e1a3990c3146a
- [ok] s3: there is no fourth signer
    {"call": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 0 has no code
    {"code": "0xc0d716304f1afa74eeb323b35d287ed819be1433", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0x1d36332fbdff2392707369b85958adce383006d8", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x4b1593b6f97b9bda6e796a60d64e1a3990c3146a", "is": "empty"}
    found: empty, 0 bytes
- [ok] payout: a signed sendMultiSig on this wallet succeeded
    {"tx": "0x5a7b89cc1a18831df94ce7312177c7bed0cbbb666116915fa8d54c258317c0d6", "to": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "ok": true}
    found: block 6,219,585, to 0xe484066dea51dad28c3ac5864a3c949b73ae1d9e, succeeded
- [ok] safemode: safe mode is off at the block
    {"call": "0xe484066dea51dad28c3ac5864a3c949b73ae1d9e", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] bal: the wallet holds 0.370 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe484066dea51dad28c3ac5864a3c949b73ae1d9e"], "is": "370355039880000000"}
    found: 370355039880000000
