# The card, as a reader sees it

[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
PMM vault signs orders for a forged operator key; owner Safe can empty it

Contract: unnamed 0x8377d393cca7ee75b4e91c612a967e89442d460d
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $315,195, the operator's own
Activity: 4,101 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa8e68a7f3071f558cd361468c59fda71e402d48220b2a3338b462070e5491cb1.sol)

Why this severity: The ECDSA check cannot be changed; the fix is a new vault the owner Safe moves the inventory to.

What happens: This vault holds a market maker's inventory and signs PMM orders as an ERC-1271 maker. It accepts an order when an ECDSA signature recovers an operator the owner set, so a quantum attacker who recovers an operator key can approve orders that move its tokens.

What the team can do: Have the owner Safe move the inventory with multiSend to a vault that checks a post-quantum operator signature.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) returns the magic value only for a signature from a listed operator.
- [multiSend and setOperator](https://etherscan.io/address/0x8377d393cca7ee75b4e91c612a967e89442d460d#code) are owner-only; the owner is a 2-of-5 Safe 1.4.1.

# Sentences of What happens

- what-1: This vault holds a market maker's inventory and signs PMM orders as an ERC-1271 maker.  (checks: code, sel-isvalidsig, errsig)
- what-2: It accepts an order when an ECDSA signature recovers an operator the owner set, so a quantum attacker who recovers an operator key can approve orders that move its tokens.  (checks: sel-isoperator, sel-setoperator, op, opcode, errsig)

# Other parts and their checks

- evidence-1: checks sel-isvalidsig, errsig, sel-isoperator
- evidence-2: checks sel-multisend, sel-setoperator, ownererr, owner, threshold, version
- justification: checks owner, safecode, threshold, sel-multisend, sel-setoperator, ownererr
- action: checks owner, threshold, sel-multisend
- whose (operator): checks owner, sel-multisend, ownererr
- pattern PQ-4, severity MEDIUM, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] code: the vault holds contract code
    {"code": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "is": "contract", "bytes": 11390}
    found: contract, 11,390 bytes
- [ok] sel-isvalidsig: the vault exposes the ERC-1271 check
    {"selector": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "fn": "isValidSignature(bytes32,bytes)"}
    found: 0x1626ba7e present
- [ok] errsig: the signature check reverts with 'err sig' when the recovered signer is not an operator
    {"bytecode": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "has": "65727220736967"}
    found: present in 11,390 bytes
- [ok] sel-setoperator: setOperator is in the code
    {"selector": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "fn": "setOperator(address,bool)"}
    found: 0x558a7297 present
- [ok] sel-isoperator: the vault keeps an operator list
    {"selector": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "fn": "isOperator(address)"}
    found: 0x6d70f7ae present
- [ok] sel-multisend: multiSend sends the vault's tokens out
    {"selector": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "fn": "multiSend(address[],address)"}
    found: 0x79a1c157 present
- [ok] ownererr: owner-only functions revert with OwnableUnauthorizedAccount
    {"bytecode": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "has": "118cdaa7"}
    found: present in 11,390 bytes
- [ok] owner: the owner is 0x91fd0998
    {"call": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "fn": "owner()(address)", "is": "0x91fd09982efff951df4ff80e7e78fee1981ac51d"}
    found: 0x91fd09982efff951df4ff80e7e78fee1981ac51d
- [ok] safecode: the owner is a contract (a Safe proxy)
    {"code": "0x91fd09982efff951df4ff80e7e78fee1981ac51d", "is": "contract"}
    found: contract, 171 bytes
- [ok] threshold: two owners must sign
    {"call": "0x91fd09982efff951df4ff80e7e78fee1981ac51d", "fn": "getThreshold()(uint256)", "is": "2"}
    found: 2
- [ok] version: the owner is Safe 1.4.1
    {"call": "0x91fd09982efff951df4ff80e7e78fee1981ac51d", "fn": "VERSION()(string)", "is": "1.4.1"}
    found: 1.4.1
- [ok] op: the key recovered in recent orders is an operator
    {"call": "0x8377d393cca7ee75b4e91c612a967e89442d460d", "fn": "isOperator(address)(bool)", "args": ["0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5"], "is": "true"}
    found: True
- [ok] opcode: that operator is a plain key with no code
    {"code": "0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5", "is": "empty"}
    found: empty, 0 bytes
