# The card, as a reader sees it

[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Celer ledger peers moving to real code can void co-signed channel states

Contract: CelerLedger 0x4f7f56d57607e346ff8719c9f34cba3bbccae71f · project celer-network
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 6 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code)

Why this severity: A peer that relied on a co-signed state loses what it was paid, and nobody can change the ledger.

What happens: Celer's ledger settles a payment channel from a state both peers signed with ECDSA; one peer alone can start a settlement from the empty state. A payer that starts a settlement and then moves its account to real code voids the newer co-signed state, so the old balances are paid.

What the team can do: Have peers snapshot or settle their channels' latest co-signed states before EIP-8151 activates.

Evidence:
- [intendSettle](https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code) needs ECDSA signatures that recover to both peers for any non-empty state.
- [confirmSettle](https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code) pays the stored balances from the channel wallet (about 383 ETH) after the deadline with no signature.

# Sentences of What happens

- what-1: Celer's ledger settles a payment channel from a state both peers signed with ECDSA; one peer alone can start a settlement from the empty state.  (checks: cosig, settle-cosig, null-single)
- what-2: A payer that starts a settlement and then moves its account to real code voids the newer co-signed state, so the old balances are paid.  (checks: settle-cosig, confirm-pays)

# Other parts and their checks

- evidence-1: checks cosig, settle-cosig
- evidence-2: checks confirm-pays, no-proxy, wallet, wallet-eth, wallet-pays
- justification: checks cosig, settle-cosig, null-single, confirm-pays, no-proxy
- action: checks snapshot, cosig, settle-cosig
- whose (users): checks wallet, wallet-eth, wallet-pays, ledger-eth
- pattern PQ-15, severity CRITICAL, impact funds-loss, evidence level source
- facts the author states beside the tool's: {"project": "celer-network"}

# The author's checks, as run

- [ok] cosig: each of the two signatures must recover with ECDSA to the stored peer
    {"source": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "file": "CelerLedger.sol", "lines": [1606, 1608], "has": "if (addr != _c.peerProfiles[i].peerAddr) {"}
    found: CelerLedger.sol lines 1606-1608: addr = hash.recover(_sigs[i]); // enforce the order of sigs consistent with ascending addresses if (addr != _c.peerProfi
- [ok] settle-cosig: every non-empty state in a settlement needs both peers' signatures
    {"source": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "file": "CelerLedger.sol", "line": 2385, "has": "require(c._checkCoSignatures(stateHash, sigs), \"Check co-sigs failed\");"}
    found: CelerLedger.sol lines 2385-2385: require(c._checkCoSignatures(stateHash, sigs), "Check co-sigs failed");
- [ok] null-single: one peer alone can start a settlement from the empty state
    {"source": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "file": "CelerLedger.sol", "lines": [2405, 2411], "has": "sigs.length == 1 && c._checkSingleSignature(stateHash, sigs[0]),"}
    found: CelerLedger.sol lines 2405-2411: } else if (simplexState.seqNum == 0) { // null state // this implies both stored seqNums are 0 require(c.settleFinalized
- [ok] confirm-pays: after the deadline the stored balances are paid to the peers with no signature
    {"source": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "file": "CelerLedger.sol", "lines": [2478, 2513], "has": "[peerProfiles[0].peerAddr, peerProfiles[1].peerAddr],"}
    found: CelerLedger.sol lines 2478-2513: require(blockNumber >= c.settleFinalizedTime, "Settle is not finalized"); // require channel status of current intendSet
- [ok] no-proxy: no EIP-1967 implementation
    {"storage": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] lib-linked: the ledger's code holds the LedgerOperation library address it delegates to
    {"bytecode": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "has": "730d0c1e10fff4b19802bf74c535bcb82e48d54a08"}
    found: present in 10,687 bytes
- [ok] wallet: the wallet that holds this ledger's channel deposits
    {"call": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "fn": "getCelerWallet()(address)", "is": "0xa6cd930fc92f1634d8183af2fb86bd1766f2f82a"}
    found: 0xa6cd930fc92f1634d8183af2fb86bd1766f2f82a
- [ok] wallet-eth: the channel wallet holds about 383 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa6cd930fc92f1634d8183af2fb86bd1766f2f82a"], "is": "382875335943561795916"}
    found: 382875335943561795916
- [ok] wallet-pays: payouts come from the wallet
    {"source": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "file": "CelerLedger.sol", "line": 2703, "has": "_self.celerWallet.withdraw(_channelId, _tokenAddr, _receivers[i], _amounts[i]);"}
    found: CelerLedger.sol lines 2703-2703: _self.celerWallet.withdraw(_channelId, _tokenAddr, _receivers[i], _amounts[i]);
- [ok] ledger-eth: ledger holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4f7f56d57607e346ff8719c9f34cba3bbccae71f"], "is": 0}
    found: 0
- [ok] snapshot: peers can record co-signed states on chain at any time
    {"source": "0x4f7f56d57607e346ff8719c9f34cba3bbccae71f", "file": "CelerLedger.sol", "line": 3284, "has": "function snapshotStates(bytes calldata _signedSimplexStateArray) external {"}
    found: CelerLedger.sol lines 3284-3284: function snapshotStates(bytes calldata _signedSimplexStateArray) external {
