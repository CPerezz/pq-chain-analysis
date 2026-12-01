# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Payment contract's signed call stops if its fixed signer takes real code

Contract: unnamed 0xeb46d489a5e0e75c79587b164f3ec396bf211989
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $71, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x732b1137cef3959a6085e9954bebba3ec52c469ecd99543f1008604b3b9f1ebd.sol)

Why this severity: Breaks only if the holder of the signing key moves that account to real code; the key is a constant in the code.

What happens: This payment contract runs its signed function 0xe27693b1 only with an ECDSA signature from 0x6cff9a61…, an address written into its code. If that key's account takes real code, the function reverts for everyone; an EIP-7702 delegation keeps working.

What the team can do: Keep signing key 0x6cff9a61… off real code, or deploy a new payment contract with a new signer before moving it.

Evidence:
- [The contract's code](https://etherscan.io/address/0xeb46d489a5e0e75c79587b164f3ec396bf211989#code) passes the constant signer to a check that reverts with 'signature invalid' on a mismatch.
- [A signed call](https://etherscan.io/tx/0x3e64277e7215b78cd395143f589277dbe6dd41fd3216b4430c988f15bbd6a8da) to the function succeeded.

# Sentences of What happens

- what-1: This payment contract runs its signed function 0xe27693b1 only with an ECDSA signature from 0x6cff9a61…, an address written into its code.  (checks: sel, signer, eq, ecrec, msg)
- what-2: If that key's account takes real code, the function reverts for everyone; an EIP-7702 delegation keeps working.  (checks: eq, ecrec, scode)

# Other parts and their checks

- evidence-1: checks signer, eq, msg
- evidence-2: checks tx
- justification: checks signer, eq, scode
- action: checks signer, scode, snonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] signer: the signed function passes the constant 0x6cff9a61… to the signature check routine
    {"bytecode": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "has": "736cff9a61050dd4fa574dcca3523d686a024bc755611d3756"}
    found: present in 10,805 bytes
- [ok] eq: the routine requires the recovered address to equal that address, else it reverts
    {"bytecode": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "has": "5b6001600160a01b03161461097357"}
    found: present in 10,805 bytes
- [ok] msg: the revert reason is 'signature invalid'
    {"bytecode": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "has": "7369676e617475726520696e76616c6964"}
    found: present in 10,805 bytes
- [ok] ecrec: ECDSA recovery calls the precompile with all remaining gas
    {"bytecode": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 10,805 bytes
- [ok] sel: the signed function's selector is in the dispatcher
    {"bytecode": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "has": "63e27693b1"}
    found: present in 10,805 bytes
- [ok] tx: a call to the signed function succeeded
    {"tx": "0x3e64277e7215b78cd395143f589277dbe6dd41fd3216b4430c988f15bbd6a8da", "to": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "ok": true}
    found: block 18,861,788, to 0xeb46d489a5e0e75c79587b164f3ec396bf211989, succeeded
- [ok] scode: the signing key has no code at the block
    {"code": "0x6cff9a61050dd4fa574dcca3523d686a024bc755", "is": "empty"}
    found: empty, 0 bytes
- [ok] snonce: the signing key has never sent a transaction
    {"nonce": "0x6cff9a61050dd4fa574dcca3523d686a024bc755", "is": 0}
    found: 0
- [ok] usdt: the contract holds 71.1 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xeb46d489a5e0e75c79587b164f3ec396bf211989"], "is": 71100000}
    found: 71100000
- [ok] owner: the contract's owner
    {"call": "0xeb46d489a5e0e75c79587b164f3ec396bf211989", "fn": "owner()(address)", "is": "0x5501ce099aef51b1ec5baf4177678fd9fe788b17"}
    found: 0x5501ce099aef51b1ec5baf4177678fd9fe788b17
