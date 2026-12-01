# The author proposes: not-affected

The deployed code is TapEthHTLC, which has no fixed signer: a maker or claimant whose account has real code is asked through ERC-1271 before any ECDSA recovery, and the operator-checked escrow in the same source folder is not this address's code.

# The author's checks, as run

- [ok] first: ECDSA recovery is used only when the signer has no code
    {"source": "0xc6df985b9a20bc7e645c1abc847f732e53d6e815", "file": "TapEthHTLC.sol", "lines": [795, 796], "has": "if (signer.code.length == 0) {"}
    found: TapEthHTLC.sol lines 795-796: if (signer.code.length == 0) { return _recover(digest, signature) == signer;
- [ok] r1271: a signer with code is asked through ERC-1271
    {"source": "0xc6df985b9a20bc7e645c1abc847f732e53d6e815", "file": "TapEthHTLC.sol", "lines": [798, 801], "has": "abi.decode(data, (bytes4)) == IERC1271Like.isValidSignature.selector"}
    found: TapEthHTLC.sol lines 798-801: (bool ok, bytes memory data) = signer.staticcall( abi.encodeWithSelector(IERC1271Like.isValidSignature.selector, digest,
- [ok] maker: the maker's order signature goes through that check
    {"source": "0xc6df985b9a20bc7e645c1abc847f732e53d6e815", "file": "TapEthHTLC.sol", "line": 488, "has": "_isValidSignature(order.maker, signedOrderHash(order), signature)"}
    found: TapEthHTLC.sol lines 488-488: if (!_isValidSignature(order.maker, signedOrderHash(order), signature)) revert InvalidSignature();
- [ok] claimant: the claimant's authorisation goes through that check
    {"source": "0xc6df985b9a20bc7e645c1abc847f732e53d6e815", "file": "TapEthHTLC.sol", "line": 493, "has": "_isValidSignature(claimant, claimantAuthorizationHash(order, claimant), claimantSignature)"}
    found: TapEthHTLC.sol lines 493-493: if (!_isValidSignature(claimant, claimantAuthorizationHash(order, claimant), claimantSignature)) {
- [ok] nooperator: the escrow's fixed operator getter is not in this code
    {"selector": "0xc6df985b9a20bc7e645c1abc847f732e53d6e815", "fn": "operator()", "absent": true}
    found: 0x570ca735 absent
- [ok] owner: the owner acts by direct call, not by signature
    {"source": "0xc6df985b9a20bc7e645c1abc847f732e53d6e815", "file": "TapEthHTLC.sol", "line": 334, "has": "if (msg.sender != owner) revert OnlyOwner();"}
    found: TapEthHTLC.sol lines 334-334: if (msg.sender != owner) revert OnlyOwner();
