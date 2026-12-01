# The author proposes: not-affected

The Ledger key fixed in this code is checked only through safer_ecrecover, which gives the recovery a constant 3,000 gas that has no update path; under EIP-8151 every recovery there fails, whatever account holds a key. The fixed-gas finding on this address (fixed-gas-recovery|0xfe4a45d6827dcb20a027a891122683e61d6a039c) covers it.

# The author's checks, as run

- [ok] ledgerkey: the Ledger public key is a constant in the code
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1067, "has": "bytes memory LEDGERKEY = hex\"7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8537a2f8e86a46baec82864e98dd01e9ccc2f8bc5dfc9cbe5a91a290498dd96e4\";"}
    found: oraclizeAPI_0.4.sol lines 1067-1067: bytes memory LEDGERKEY = hex"7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8537a2f8e86a46baec82864e98dd
- [ok] ledgersig: the Ledger key is checked through verifySig
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1076, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: oraclizeAPI_0.4.sol lines 1076-1076: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
- [ok] sigcmp: verifySig recovers through safer_ecrecover
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1038, "has": "(sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);"}
    found: oraclizeAPI_0.4.sol lines 1038-1038: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
- [ok] gas: safer_ecrecover calls precompile 0x01 with a constant 3,000 gas
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1203, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: oraclizeAPI_0.4.sol lines 1203-1203: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] gasbyte: the deployed code calls address 1 with a constant 3,000 gas
    {"bytecode": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "has": "6001610bb8f1"}
    found: present in 16,627 bytes
- [ok] noproxy: the EIP-1967 implementation slot is empty
    {"storage": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] noupgrade: the code has no upgrade function
    {"selector": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [skip] eip: EIP-8151 at the study's pinned commit: a successful recovery costs 3,200 gas (warm) or 6,100 (cold)
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
