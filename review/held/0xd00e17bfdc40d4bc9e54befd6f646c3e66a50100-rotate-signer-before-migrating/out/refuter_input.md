# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Relayed token transfers can run out of gas once signature checks cost more

Contract: unnamed 0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: 3,546 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code)

Why this severity: A real relayed transfer fails under EIP-8151 with nobody migrating; whoever sends it sets its gas limit.

What happens: Relayers submit users' signed token transfers here; the contract checks each signature with ECDSA, or by ERC-1271 when the signer has real code. A real relayed USDC transfer that succeeds today fails under EIP-8151 with nobody migrating; the check is given all remaining gas.

What the team can do: Re-estimate the gas limit of relayed transfers under EIP-8151 pricing before activation, and keep a margin above it.

Evidence:
- This [relayed USDC transfer](https://etherscan.io/tx/0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6) succeeds today and reverts when replayed under EIP-8151, also with an EIP-7702 delegation at the signer.
- The [contract code](https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code) calls the recovery precompile with all remaining gas, and asks ERC-1271 when the signer has real code.

# Sentences of What happens

- what-1: Relayers submit users' signed token transfers here; the contract checks each signature with ECDSA, or by ERC-1271 when the signer has real code.  (checks: today, ozrec, erc1271, magic)
- what-2: A real relayed USDC transfer that succeeds today fails under EIP-8151 with nobody migrating; the check is given all remaining gas.  (checks: today, e8151, allgas)

# Other parts and their checks

- evidence-1: checks today, e8151, deleg
- evidence-2: checks allgas, ozrec, erc1271, magic
- justification: checks today, e8151, allgas, sender
- action: checks e8151, allgas, sender
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] today: the relayed transfer to this contract succeeds as sent under today's rules
    {"replay": "0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6", "run": "today", "ok": true}
    found: today: succeeded
- [ok] e8151: the same transaction reverts under EIP-8151 with no account migrating
    {"replay": "0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] deleg: it also reverts when the signer holds an EIP-7702 delegation, so the failure is not about the signer's code
    {"replay": "0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6", "run": "eip8151_signer_delegated", "ok": false}
    found: eip8151_signer_delegated: failed
- [ok] allgas: one recovery is a STATICCALL to precompile 0x01 given all remaining gas (GAS)
    {"bytecode": "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100", "has": "6020600160805f60015afa"}
    found: present in 14,757 bytes
- [ok] ozrec: the other recovery is a STATICCALL to precompile 0x01 given all remaining gas
    {"bytecode": "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 14,757 bytes
- [ok] erc1271: when the signer has code (EXTCODESIZE non-zero) the check jumps to the ERC-1271 branch
    {"bytecode": "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100", "has": "843b61267d57"}
    found: present in 14,757 bytes
- [ok] magic: that branch calls isValidSignature(bytes32,bytes), selector 0x1626ba7e
    {"bytecode": "0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100", "has": "631626ba7e"}
    found: present in 14,757 bytes
- [ok] sender: the account that sent the relayed transaction, and set its gas limit, is a plain key account
    {"code": "0x174ff6574df40ea717b5b23f0b4a4adcee8347b7", "is": "empty"}
    found: empty, 0 bytes
