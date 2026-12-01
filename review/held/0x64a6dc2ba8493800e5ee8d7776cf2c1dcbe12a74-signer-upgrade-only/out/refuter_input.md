# The author proposes: question



Questions:
- Who can replace the key 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa, fixed in the implementation 0xa113d868… (unverified)? A recovered signer counts when it equals the stored owner or this key. The stored owner is 0x04202d7e…, a contract, so in practice only this key's signatures count. upgradeTo (0x3659cfe6) proceeds only when the caller equals storage slot ns+5 (0xf364…3a05), which is zero here. Calls from anyone else fall into a selector router at 0x3bec, which reads storage maps. Does that router let the owner contract 0x04202d7e… install new code or modules? If yes, the row is signer-upgrade-only; if not, fixed-signer.
- What does the signed function (dispatch target 0x0e73; it bumps nonce slot ns+0x0a after the check) authorise, and can the owner contract do the same act by a direct call? That decides between a migration notice for the key holder and a lock.
- Who holds 0xa72df45a…? It is an account with no code and nonce 3. The action needs the holder.
- The family's only replay, tx 0xcc8005732f8e4ec4353ef3eda240e2417a5bd8df59de930894e7cda40f02017a, is a Multicall3 call that recovers 0xdf11c640…, the owner of 0x04202d7e…, not of this address. Does it touch this address at all? This address had one call in 90 days, a Multicall3 aggregate in tx 0x908c5a20…, with no recovery.

# The author's checks, as run

- [ok] impl: the proxy runs 0xa113d868…
    {"storage": "0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000a113d86805a4be07c25b7718cc9c182fa41ab331"}
    found: 0x000000000000000000000000a113d86805a4be07c25b7718cc9c182fa41ab331
- [ok] ecdsa: the implementation calls the ecrecover precompile with all remaining gas
    {"bytecode": "0xa113d86805a4be07c25b7718cc9c182fa41ab331", "has": "606082015282805260015afa"}
    found: present in 21,473 bytes
- [ok] cmp-owner: the recovered address is compared with the stored owner (slot ns+0)
    {"bytecode": "0xa113d86805a4be07c25b7718cc9c182fa41ab331", "has": "61526c8339815191525461034695610fb195610fab939092610fa292610f7e929091610f79916001600160a01b0390811691168114908115610fbd57"}
    found: present in 21,473 bytes
- [ok] cmp-const: failing that, with the constant 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa
    {"bytecode": "0xa113d86805a4be07c25b7718cc9c182fa41ab331", "has": "5b73a72df45a431b12ef4e37493d2bcf3d19af3d24fa915014"}
    found: present in 21,473 bytes
- [ok] owner: the stored owner is 0x04202d7e…
    {"storage": "0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74", "slot": "0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a00", "is": "0x00000000000000000000000004202d7ec47587562e622a2f4f1fbc7fac588473"}
    found: 0x00000000000000000000000004202d7ec47587562e622a2f4f1fbc7fac588473
- [ok] owner-code: the owner is a contract
    {"code": "0x04202d7ec47587562e622a2f4f1fbc7fac588473", "is": "contract"}
    found: contract, 763 bytes
- [ok] key-code: the constant key has no code
    {"code": "0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa", "is": "empty"}
    found: empty, 0 bytes
- [ok] key-nonce: the constant key has sent 3 transactions
    {"nonce": "0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa", "is": 3}
    found: 3
- [ok] upg-gate: upgradeTo proceeds only when the caller equals slot ns+5
    {"bytecode": "0xa113d86805a4be07c25b7718cc9c182fa41ab331", "has": "5b506000805160206152ec833981519152546001600160a01b03163314610669"}
    found: present in 21,473 bytes
- [ok] ns5: slot ns+5 is zero at this address
    {"storage": "0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74", "slot": "0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a05", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74"], "is": 0}
    found: 0
