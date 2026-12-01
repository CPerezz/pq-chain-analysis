# The author proposes: not-affected

The code's only signature check tries ECDSA first and, when the recovered address does not match, asks the signer through ERC-1271 if the signer holds code; a signer whose account takes real code still signs through ERC-1271. Upgrades and freezing are direct calls from the fixed admin, which recover no signature.

# The author's checks, as run

- [ok] len65: a 65-byte signature goes to ecrecover; otherwise, and after a mismatch, the signer's code size decides an ERC-1271 call
    {"bytecode": "0x21c2fd6c68078b68e13db558ac22b66f2655591b", "has": "60418214610b5d575b803b610ad357"}
    found: present in 3,174 bytes
- [ok] fallback: a recovered address that is zero or not the signer falls through to the ERC-1271 branch
    {"bytecode": "0x21c2fd6c68078b68e13db558ac22b66f2655591b", "has": "5f516001600160a01b03168015159081610c09575b50610c00575f80610b9856"}
    found: present in 3,174 bytes
- [ok] erc1271: the fallback calls isValidSignature(bytes32,bytes), selector 0x1626ba7e
    {"bytecode": "0x21c2fd6c68078b68e13db558ac22b66f2655591b", "has": "630b135d3f60e11b"}
    found: present in 3,174 bytes
- [ok] admincaller: the admin is a constant compared with the caller in upgradeTo and freeze
    {"bytecode": "0x21c2fd6c68078b68e13db558ac22b66f2655591b", "has": "7f000000000000000000000000f9c41c0f456bcdfd868515705e09e03a621bce26"}
    found: present in 3,174 bytes
- [ok] admin-eoa: the admin account holds no code
    {"code": "0xf9c41c0f456bcdfd868515705e09e03a621bce26", "is": "empty"}
    found: empty, 0 bytes
