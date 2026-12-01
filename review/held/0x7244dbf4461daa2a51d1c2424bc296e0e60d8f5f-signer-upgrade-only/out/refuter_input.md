# The card, as a reader sees it

[HIGH] Breaks when another party migrates · candidate  (as of 2026-11-18)
Connext channel wallet's co-signed exit dies once either owner takes real code

Contract: unnamed 0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f · project connext
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $1,482, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f#code)

Why this severity: No update path: once either co-signer's account takes real code, no co-signed transfer executes and the funds lock.

What happens: This Connext channel wallet pays out only transfers both of its fixed owners signed, off chain and in advance; nothing else moves funds. Once either owner's account takes real code, its signature stops recovering, so a signed payout the other holds can never execute.

What the team can do: Have both owners co-sign a withdrawal of the 0.76 ETH and token out of this wallet before either account takes real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the five functions and revert strings match Connext's MinimumViableMultisig exactly.
- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the same owner-signature check gates a plain call or a delegatecall; none is a setter, so no function replaces a migrated owner.

# Sentences of What happens

- what-1: This Connext channel wallet pays out only transfers both of its fixed owners signed, off chain and in advance; nothing else moves funds.  (checks: dispatch, owners, setuponce, txexecuted, indra)
- what-2: Once either owner's account takes real code, its signature stops recovering, so a signed payout the other holds can never execute.  (checks: invalidsig, delegate, delegate-sigs, txexecuted)

# Other parts and their checks

- evidence-1: checks dispatch, txexecuted, indra
- evidence-2: checks invalidsig, delegate, setuponce
- justification: checks dispatch, invalidsig, owners
- action: checks owners, c1, c2, bal
- pattern PQ-15, severity HIGH, impact funds-locked, evidence level bytecode
- facts the author states beside the tool's: {"project": "connext"}

# The author's checks, as run

- [ok] proxy: the address runs a 120-byte proxy
    {"code": "0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f", "is": "contract", "bytes": 120}
    found: contract, 120 bytes
- [ok] impl: slot 0 holds the implementation 0x53d3…781a
    {"storage": "0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f", "slot": "0x0", "is": "0x00000000000000000000000053d3676ce54e00f3760fef931afb1ad8ef61781a"}
    found: 0x00000000000000000000000053d3676ce54e00f3760fef931afb1ad8ef61781a
- [ok] dispatch: the dispatcher lists exactly five selectors: getTransactionHash, execTransaction, totalAmountWithdrawn, getOwners, setup
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "60806040526004361061004e5760003560e01c8063300c661f1461005a57806358cb5e5a146100975780637eeee88e146100c0578063a0e67e2b146100fd578063bd5b853b1461012857610055565b"}
    found: present in 5,193 bytes
- [ok] indra: the implementation signs with the prefix 'Indra Signed Message:', Connext's channel-signing prefix
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "496e647261205369676e6564204d6573736167653a"}
    found: present in 5,193 bytes
- [ok] setuponce: setup reverts 'Contract has been set up before' on a second call
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "436f6e747261637420686173206265656e20736574207570206265666f7265"}
    found: present in 5,193 bytes
- [ok] txexecuted: execTransaction reverts 'Transacation has already been ex[ecuted]' on a repeat
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "5472616e7361636174696f6e2068617320616c7265616479206265656e2065"}
    found: present in 5,193 bytes
- [ok] invalidsig: a signature that does not recover the stored owner reverts 'Invalid signature'
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "496e76616c6964207369676e6174757265"}
    found: present in 5,193 bytes
- [ok] delegate: the operation branch runs a DELEGATECALL, which can rewrite this proxy's own storage
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "600080600083516020850186600019f4"}
    found: present in 5,193 bytes
- [ok] delegate-sigs: the DELEGATECALL branch reverts 'executeDelegateCall failed' and runs only after the same owner-signature check as any other call
    {"bytecode": "0x53d3676ce54e00f3760fef931afb1ad8ef61781a", "has": "6578656375746544656c656761746543616c6c206661696c6564"}
    found: present in 5,193 bytes
- [ok] owners: the two owners at the block
    {"call": "0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f", "fn": "getOwners()(address[])", "is": ["0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7", "0x685be413f8b2334e0769b073582fb94bc800528a"]}
    found: ('0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7', '0x685be413f8b2334e0769b073582fb94bc800528a')
- [ok] c1: owner 1 has no code
    {"code": "0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 2 has no code
    {"code": "0x685be413f8b2334e0769b073582fb94bc800528a", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 0.76 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f"], "is": "759902080000000000"}
    found: 759902080000000000
