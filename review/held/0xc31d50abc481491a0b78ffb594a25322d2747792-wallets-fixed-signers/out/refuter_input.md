# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Admin-quorum contract can drop a migrated admin before its threshold locks

Contract: unnamed 0xc31d50abc481491a0b78ffb594a25322d2747792
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xe55bac87563faf1cbd97d7a0ea43c0b6ba67543a9b1e56b177403eaeeea2b185.sol)

Why this severity: Breaks once a fourth of six admins moves to real code; admins can remove one or lower the threshold first.

What happens: This unverified contract is controlled by 6 admins who authorize config changes and a 0.001 ETH withdrawal with 3 ECDSA signatures. An admin whose account takes real code stops signing; the quorum can drop that admin or lower the threshold before 4 of 6 have real code and lock it.

What the team can do: Before a fourth admin's account takes real code, have the quorum call the admin-update function to drop that admin or lower the threshold.

Evidence:
- [The contract's bytecode](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) runs the ecrecover precompile before its admin-update and withdrawal selectors.
- [The same bytecode](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) shows the admin-update path overwriting the admin-count and threshold slots and emitting an AdminUpdated-style log.

# Sentences of What happens

- what-1: This unverified contract is controlled by 6 admins who authorize config changes and a 0.001 ETH withdrawal with 3 ECDSA signatures.  (checks: ecrecover, admincount, adminthresh, withdrawsel, eth)
- what-2: An admin whose account takes real code stops signing; the quorum can drop that admin or lower the threshold before 4 of 6 have real code and lock it.  (checks: ecrecover, updatesel, updatesstore, adminupdated, admincount, adminthresh)

# Other parts and their checks

- evidence-1: checks ecrecover, updatesel, withdrawsel
- evidence-2: checks updatesstore, adminupdated
- justification: checks ecrecover, admincount, adminthresh, updatesstore, adminupdated
- action: checks updatesel, updatesstore, adminupdated, admincount, adminthresh
- whose (operator): checks withdrawsel, admincount, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] ecrecover: the runtime calls the ecrecover precompile (address 1) with the standard 128-byte-in/32-byte-out layout
    {"bytecode": "0xc31d50abc481491a0b78ffb594a25322d2747792", "has": "60019060a0016020604051602081039080840390855afa15"}
    found: present in 14,888 bytes
- [ok] admincount: six admins are stored
    {"call": "0xc31d50abc481491a0b78ffb594a25322d2747792", "fn": "adminCount()(uint256)", "is": 6}
    found: 6
- [ok] adminthresh: three admin signatures are required
    {"call": "0xc31d50abc481491a0b78ffb594a25322d2747792", "fn": "adminThreshold()(uint256)", "is": 3}
    found: 3
- [ok] confignonce: the shared config nonce used by the signed admin/config/withdraw functions
    {"call": "0xc31d50abc481491a0b78ffb594a25322d2747792", "fn": "configNonce()(uint256)", "is": 3}
    found: 3
- [ok] updatesel: selector 0xf3bbde75 is in the dispatcher
    {"bytecode": "0xc31d50abc481491a0b78ffb594a25322d2747792", "has": "8063f3bbde7514610a23"}
    found: present in 14,888 bytes
- [ok] withdrawsel: selector 0x05ebeeb0 (ETH withdrawal) is in the dispatcher
    {"bytecode": "0xc31d50abc481491a0b78ffb594a25322d2747792", "has": "806305ebeeb014610308"}
    found: present in 14,888 bytes
- [ok] updatesstore: the admin-update path writes storage slot 2 then slot 1 and reads/increments slot 3
    {"bytecode": "0xc31d50abc481491a0b78ffb594a25322d2747792", "has": "60028190556001859055600380549060"}
    found: present in 14,888 bytes
- [ok] adminupdated: a log with topic keccak256('AdminUpdated(address,bool,uint256)') is emitted on that path
    {"bytecode": "0xc31d50abc481491a0b78ffb594a25322d2747792", "has": "6a0619980e382609595b29038833ee03e1236850b99e19ed6a345861627234be"}
    found: present in 14,888 bytes
- [ok] eth: the contract holds 0.001 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc31d50abc481491a0b78ffb594a25322d2747792"], "is": "1000000000000000"}
    found: 1000000000000000
