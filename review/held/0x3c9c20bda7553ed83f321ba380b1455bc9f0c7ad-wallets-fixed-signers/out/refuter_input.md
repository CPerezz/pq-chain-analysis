# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its ETH only once all three signers take real code

Contract: unnamed 0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $36, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xddde5e2d440f0ee7a0db2da07563dfb2c5bdf1b92cada773a3581df2c50e445a.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.02 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x841ef683ec4451ea52ad143a68ed1eb47326da1c#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- [A signed payout](https://etherscan.io/tx/0x93f3c0fb53c148e1945e6b405b37a8d68838c4ef590e15b888336e7607aa5659) succeeded on this wallet.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: proxy, callergate, ether, ecrec, precomp, issigner, notself, slen, s3, init, dispatch)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: callergate, ecrec, no1271a, no1271b)
- what-3: Its 0.02 ETH locks only once all three signers have real code.  (checks: bal, callergate, notself, slen)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, issigner, notself
- evidence-2: checks payout
- justification: checks callergate, ecrec, issigner, notself, slen
- action: checks s0, s1, s2, s3, slen, init, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] proxy: the wallet delegatecalls a fixed implementation
    {"bytecode": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "has": "3660008037611000600036600073841ef683ec4451ea52ad143a68ed1eb47326da1c5af4"}
    found: present in 58 bytes
- [ok] dispatch: the implementation lists fifteen functions; none replaces a signer
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "6080604052600436106100db576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630dcd7a6c146101f9578063158ef93e146102c05780632079fb9a146102ef57806325bc42dc1461035c5780632da034091461040e57806339125215146104715780637df73e271461055e578063a0b7967b146105b9578063a68a76cc146105e4578063abe3219c1461063b578063c45a01551461066a578063d4b83992146106c1578063ed9989c114610718578063f24ccbfe14610759578063fc0f392d146107b057"}
    found: present in 6,681 bytes
- [ok] callergate: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "60600080610cdc3361103b565b1515610ce7"}
    found: present in 6,681 bytes
- [ok] ether: the payout hashes an ETHER operation
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "80807f4554484552000000000000000000000000000000000000000000000000000000"}
    found: present in 6,681 bytes
- [ok] ecrec: the second signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "60206040516020810390808403906000865af115801561183457"}
    found: present in 6,681 bytes
- [ok] precomp: the recovery call goes to precompile 1 (ecrecover)
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "5b6001868285"}
    found: present in 6,681 bytes
- [ok] issigner: the recovered address must pass the isSigner check
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "5b61172b8161103b565b1515611736"}
    found: present in 6,681 bytes
- [ok] notself: the recovered address must differ from msg.sender
    {"bytecode": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561176f57"}
    found: present in 6,681 bytes
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x841ef683ec4451ea52ad143a68ed1eb47326da1c", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] init: init has run and cannot run again
    {"call": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] slen: the signers array holds three entries
    {"storage": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 0
    {"call": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "fn": "signers(uint256)(address)", "args": [0], "is": "0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15"}
    found: 0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15
- [ok] s1: signer 1
    {"call": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "fn": "signers(uint256)(address)", "args": [1], "is": "0xb13689639f9f6c191700653c1bf6161325c962de"}
    found: 0xb13689639f9f6c191700653c1bf6161325c962de
- [ok] s2: signer 2
    {"call": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "fn": "signers(uint256)(address)", "args": [2], "is": "0x10b34170e8ebe2ad582ea0fafdae7ce94b88f777"}
    found: 0x10b34170e8ebe2ad582ea0fafdae7ce94b88f777
- [ok] s3: there is no fourth signer
    {"call": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidJump'})
- [ok] c0: signer 0 has no code
    {"code": "0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 1 has no code
    {"code": "0xb13689639f9f6c191700653c1bf6161325c962de", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0x10b34170e8ebe2ad582ea0fafdae7ce94b88f777", "is": "empty"}
    found: empty, 0 bytes
- [ok] payout: a signed payout on this wallet succeeded
    {"tx": "0x93f3c0fb53c148e1945e6b405b37a8d68838c4ef590e15b888336e7607aa5659", "to": "0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad", "ok": true}
    found: block 6,361,959, to 0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad, succeeded
- [ok] bal: the wallet holds 0.02 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad"], "is": "20000000000000000"}
    found: 20000000000000000
