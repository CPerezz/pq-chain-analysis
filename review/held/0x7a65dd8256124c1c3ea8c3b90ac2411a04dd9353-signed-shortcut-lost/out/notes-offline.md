# Offline notes: signed-shortcut-lost|0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353

Prepared from files only: the dossier, the proxy's verified source in the dossier, and the explorer bytecode of the
implementation, `tmp/code-0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91.hex`. That file is 19,616 bytes, the same as
`implementation.facts.code_bytes`. No node and no network were used. Items marked "to read" have not been read.
Offsets are positions in the implementation bytecode. These notes replace the earlier pass, which had no code.

## What the code is

- `0x7a65dd82…` is a 130-byte EIP-1967 proxy. Its verified source is OpenZeppelin `ERC1967Proxy`
  (`source/0x7a65…/node_modules/@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol`). The proxy has no admin
  functions of its own (`facts.admin` is empty).
- The implementation, `0xe5bd4b88…`, is unverified. Its upgrade path is UUPS: `upgradeToAndCall` 0x4f1ef286,
  `proxiableUUID` 0x52d1902d and `UPGRADE_INTERFACE_VERSION` 0xad3cb1cc are present, and `__self` = `0xe5bd4b88…`
  (two PUSH32). Upgrades are gated by AccessControl (`hasRole` 0x91d14854, `DEFAULT_ADMIN_ROLE` 0xa217fddf,
  `grantRole`/`revokeRole`/`renounceRole`). Which role upgrades, and who holds it, is to read. A card under PQ-19
  does not need it.
- The implementation is an ERC-20 with Votes (OZ v5 VotesUpgradeable and NoncesUpgradeable) and staking rewards. The
  rewards selectors present include earned(address) 0x008cc262, getReward() 0x3d18b912, rewardRate() 0x7b0a47ee,
  rewardPerToken() 0xcd3daf9d, lastTimeRewardApplicable() 0x80faa57d, periodFinish() 0xebe2b12b,
  userRewardPerTokenPaid(address) 0x8b876347, rewards(address) 0x0700037d, totalStaked() 0x817b1cd2 and
  rewardPerTokenStored() 0xdf136d65. The code also holds the strings "mode=blocknumber&from=default" and "reward
  would touch principal". Name and project: to read.
- **There is no `permit`.** `0xd505accf` is absent. The only signed function is `delegateBySig`.
- Who-runs: the row's address is the **proxy**, which is in use (`use.calls_in_90_days` = 26, last block
  25,977,445). The implementation runs only behind it. The question does not arise for this row; the proxy's state
  is what counts.

## Calls to the ecrecover precompile

There is **one** call:

- **0x450a** `STATICCALL(GAS, 0x01, …)`, in OZ `ECDSA.tryRecover` (0x44ba, s ≤ n/2 at 0x44bd). It is reached from
  `recover` at 0x3c4e, which reverts on error via 0x455a. It forwards all gas, so there is **no PQ-14** issue.
- No ERC-1271 path exists: `1626ba7e` and `20c13b0b` are absent.

### `delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)` 0xc3cda520 (stub 0x032f → body 0x21c6)

1. 0x21f4–0x21fa: `expiry >= block.timestamp`, otherwise `VotesExpiredSignature(expiry)` (0x4683af0e, built at
   0x227f).
2. 0x220f: typehash `0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf`, which is
   `Delegation(address delegatee,uint256 nonce,uint256 expiry)`. The struct hash is computed, then the EIP-712 digest
   (0x3bbf).
3. 0x3c4e: `signer = recover(digest, v, r, s)`. The recovered address **becomes the delegator**. It is not compared
   with any stored key.
4. 0x3c66–0x3cad: `_useCheckedNonce(signer, nonce)` (mapping at namespace
   `0x5ab42ced628888259c08ac98db1eb0cf702fc1501344311d8b100cd1bfe4bb00`, incremented at 0x3ca4). It reverts with
   `InvalidAccountNonce` (0x752d88c0) on mismatch.
5. 0x3931: `_delegate(signer, delegatee)`, an SSTORE at 0x396a in the Votes namespace, and the event
   `DelegateChanged` `0x3134e8a2…` (0x397b).

### Dispatcher selectors (first compare uses PUSH3 0x8cc262)

0x008cc262, 0x01ffc9a7 supportsInterface, 0x06fdde03 name, 0x0700037d, 0x08617b32, 0x095ea7b3 approve, 0x15456eba,
0x18160ddd totalSupply, 0x182f2719, 0x23b872dd transferFrom, 0x248a9ca3 getRoleAdmin, 0x2def6620, 0x2f2ff15d
grantRole, 0x313ce567 decimals, 0x36568abe renounceRole, 0x3a46b1a8 getPastVotes, 0x3cbc963d, 0x3ccfd60b
withdraw(), 0x3d18b912, 0x4bf5d7e9 CLOCK_MODE, 0x4f1ef286 upgradeToAndCall, 0x52d1902d proxiableUUID, 0x587cde1e
delegates(address), 0x5c19a95c delegate(address), 0x5de9a137, 0x5eebea20, 0x6c0b3e46, 0x6fcfff45 numCheckpoints,
0x70a08231 balanceOf, 0x7502e24e, 0x787a08a6, 0x7b0a47ee, 0x7ecebe00 nonces, 0x80dc0672, 0x80faa57d, 0x817b1cd2,
0x84b0196e eip712Domain, 0x859e6d6a, 0x8aee8127, 0x8b876347, 0x8e539e8c getPastTotalSupply, 0x91d14854 hasRole,
0x91ddadf4 clock, 0x952e68cf, 0x95d89b41 symbol, 0x9ab24eb0 getVotes, 0xa09f1143, 0xa217fddf DEFAULT_ADMIN_ROLE,
0xa9059cbb transfer, 0xad3cb1cc UPGRADE_INTERFACE_VERSION, 0xc0463711, 0xc0c53b8b, 0xc3cda520 delegateBySig,
0xccc57490, 0xcd3daf9d, 0xd547741f revokeRole, 0xdd62ed3e allowance, 0xde350feb, 0xdf136d65, 0xe3d89007, 0xebe2b12b,
0xf0090cf6, 0xf037c630, 0xf1127ed8 checkpoints(address,uint32), 0xf7c618c1, 0xffa1ad74. Names come from selectors
computed offline with `cast sig`; the rest are to read.

## Direct twin and guards on the signed path

- **The direct twin is `delegate(address)` 0x5c19a95c.** Stub 0x03c0 → 0x1446 → `_delegate(CALLER, delegatee)` at
  the same 0x3931. The holder sets the same delegation by a direct call.
- Guards on `delegateBySig`: expiry (signed data), the per-signer nonce (it does not close the path) and the
  signature. No Pausable namespace (`0xcd5ed15c…`) and no pause check appear on the path. The path is **live**
  while the implementation stands. An upgrade by the role holder could change that (to read who holds it).

## Likely root issue and pattern

- **Likely `finding`, `signed-shortcut-lost` (PQ-19), INFORMATIONAL, evidence `bytecode`.** This is the old claim.
- Deciding offsets: 0x450a (all gas), 0x3c4e → 0x3931 (the recovered signer becomes the delegator, no ERC-1271),
  0x1446 → 0x3931 (`delegate` from CALLER).
- Under EIP-8151 a holder whose account takes real code loses `delegateBySig` and keeps `delegate`. An EIP-7702
  delegation keeps the signed form working. What is lost is a voting delegation shortcut, not funds.
- The earlier offline note's hypothesis ("OZ ERC20Votes + ERC20Permit") is half right: Votes is present, **permit
  is not**.

## State reads at block 26,438,999 (minimum)

1. `cast storage 0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc --block 26438999`
   (implementation; it must be `0xe5bd4b88…`).
2. `cast code 0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91 --block 26438999`. Confirm keccak = `0x555b69d3…` and that
   it matches this bytecode.

That is **2 reads**. Optional, only if the card names the upgrade path: which role guards `upgradeToAndCall` and
who holds it. The holders are known only from logs, so that is a question for the reader.
