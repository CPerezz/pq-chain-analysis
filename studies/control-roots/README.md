---
id: control-roots
title: "Who controls the registry's and the census's contracts (upgrade, owner, mint, admin roles), and does that control rest on a plain account whose public key is on chain?"
authors: [CPerezz]
status: published
started: 2026-12-09
published: 2026-12-09
topic: pre-quantum-exposure
code:
  - https://gist.github.com/CPerezz/ead78506efb907904827e746b3364c89/6ec6107d18e432e5951eeefc0bef3abe81424f8d
---

## Goal

The registry files cryptography that a contract verifies itself. It leaves out control that rests on an account's
own transaction signature: who can upgrade a contract, mint its token, replace its verifier or move what it holds.
Decision #362 (option 3) asked for that control as a study, not as cards. For each contract, the study resolves the
control to its root: a plain account, a multisig of plain accounts, a timelock, a governor, another contract, or
nothing. It also says whether a plain account's public key is already on chain. A quantum computer that recovers keys
from public keys needs that public key, and once it has it, the root decides what can be taken. This list is for
outreach. It is not a set of findings.

## Setup

- Block 26,590,000 (2026-12-09 03:39 UTC), read through a reth archive node.
- Targets:
  - the registry: every `contract.address` in `findings/` and `triage/` at commit
    `60952ae1acd378ceca4df9e81a6fa0a2b1059f5c`, which gives 13,008 addresses. The value of each is the card's
    `value.usd`, with its basis: held, market-cap or escrow.
  - the curve census's 27 accounts that hold value and have no card (`studies/curve-precompile-census`, #307), valued
    at the block (ETH and the priced tokens of `tools/tokens.json`).
  - the 50 priced tokens of `tools/tokens.json`, valued at supply times on-chain price. The registry's own
    valuation does the same (`tools/new_finding.py`, `Value`).
  - THORChain's router `0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146`, valued at what it holds.
- Tools: Python 3, eth-abi, pyyaml and pycryptodome. The script imports the registry's `tools/new_finding.py` for its
  storage slots and valuation.

## Procedure

`control_roots.py` (in the gist linked in the header) does every step:

1. **Controls of each target.** These are:
   - the EIP-1967 or ZeppelinOS admin slot (`upgrade`);
   - else the beacon's `owner()` (`upgrade (beacon owner)`);
   - else, for a proxy with an implementation slot and no admin, the proxy's `owner()` (`upgrade (UUPS: owner)`). A
     proxy whose `owner()` does not answer is "upgradeable, upgrade key not read".
   - `owner()`;
   - `admin()`, when it differs from `owner()`;
   - `masterMinter()`;
   - the members of `DEFAULT_ADMIN_ROLE` for contracts that enumerate them (`role admin`).

   A target with no code, or with an EIP-7702 delegation, is controlled by its own key (`own key`). A target that is a
   Safe or a Gnosis MultiSigWallet is controlled by its owners. A contract that answers a selector no contract has is
   treated as answering anything, and its getters are ignored.
2. **THORChain's router.** The router credits each deposit to a vault's allowance. `transferOut` pays from the
   caller's own allowance, and nothing else is checked (`THORChain_Router.sol`, lines 107-116). The vaults named in its
   `TransferOut` and `Deposit` logs over the 100,000 blocks to the block that hold an allowance are its roots.
3. **Roots.** Each control's address is followed to its root:
   - no code: a plain account, its key exposed if it has sent a transaction;
   - an EIP-7702 delegation: a plain account whose key is exposed, because its authorization is on chain;
   - `getThreshold()` or `required()` with `getOwners()`: a multisig. It is "of plain accounts" when every owner is a
     plain account, and its keys count as exposed when at least the threshold of its owners are exposed;
   - `getMinDelay()`, or `delay()` with `admin()`: a timelock;
   - `votingDelay()`: a governor;
   - a contract that answers `owner()` or `admin()`, such as a ProxyAdmin: followed to that address, at most four
     steps;
   - any other contract: "another contract";
   - the zero or dead address: none.
4. **The weakest root.** Each target gets the weakest root among its controls. In order, from weakest: one plain
   account with an exposed key; a multisig with the threshold of keys exposed; one plain account whose key is not
   exposed; a multisig with fewer exposed keys; a multisig with a contract owner; a timelock; a governor; another
   contract; an upgrade key not read; none.

All reads are JSON-RPC batches of 200, sent one at a time.

## Reproduce

In a checkout of this repository at `60952ae1acd378ceca4df9e81a6fa0a2b1059f5c`, with `control_roots.py` from the gist:

```sh
ETH_RPC_URL=<archive node> uv run --with pycryptodome --with pyyaml --with eth-abi \
  python control_roots.py . 26590000 studies/control-roots/results
```

About four minutes through one node on a local network.

## Results

`results/` holds:

|File|What it holds|
|---|---|
|`summary.csv`|Addresses and value per set and weakest root|
|`plain_by_control.csv`|The same per control, for targets behind one plain account|
|`plain_account_roots.csv`|Every target whose weakest root is one plain account, holding $10,000 or more|
|`thorchain_router_vaults.csv`|The router's vaults and their allowances|
|`targets.csv.gz`|Every target with its weakest root|
|`controls.csv.gz`|Every control, its path and its root|

**The registry's held value.** These are the 12,911 addresses whose card values what they hold, $14.76B in all:

|Weakest control root|Addresses|Held (USD)|
|---|---|---|
|Multisig of plain accounts, fewer keys exposed than the threshold|175|4,002,369,779|
|Multisig of plain accounts, threshold of keys exposed|858|2,627,636,860|
|Timelock|259|2,414,017,019|
|Multisig with a contract owner|44|2,322,202,430|
|Another contract|341|1,369,590,170|
|No control found|4,534|1,349,230,190|
|Upgradeable, upgrade key not read|230|426,025,056|
|One plain account, key exposed (a contract's control)|6,178|161,442,125|
|One plain account, key exposed (an EIP-7702 account's own key)|117|89,917,498|
|One plain account, key not exposed|135|876,394|
|None (zero or dead address)|30|32,479|
|Governor|10|0|

Most of the 6,178 contracts behind one exposed plain account hold little: 5,653 hold under $100 and 98 hold $10,000
or more. The largest held amounts behind one plain account are:

|Contract|Card|Held (USD)|Control|Root|
|---|---|---|---|---|
|`0x77777777dcc4d5a8b6e418fd04d8997ef11000ee`|`gatewaywallet-77777777-operator-signer-keys`|56,780,896|upgrade (UUPS: owner)|`0x2a6a86466f181721ec8ff946967b56f1aa4758c5`|
|`0x8d12a197cb00d4747a1fe03395095ce2a5cc6819`|`etherdelta-8d12a197-order-signature`|36,635,794|admin|`0x1ed014aec47fae44c9e55bac7662c0b78ae61798`|
|`0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208`|`exchange-2a0c0dbe-signed-shortcut-lost`|28,325,595|owner|`0x6b770f1a6bff9151f437f2eab907fff132dd86a5`|
|`0xbee3211ab312a8d065c4fef0247448e17a8da000`|`contract-bee3211a-rotate-signer-before-migrating`|10,419,984|upgrade|`0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569`|
|`0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b`|`contract-4d55f76c-signed-shortcut-lost`|4,473,651|admin|`0x4499514831219df01cf5d6b66c76ca9d76ac4f74`|
|`0xa2e3356610840701bdf5611a53974510ae27e2e1`|`fiattokenproxy-a2e33566-signed-shortcut-lost`|2,716,460|upgrade|`0xa3ee6926edcce93bacf05f4222c243c4d9f6d853`|
|`0xfa59075dfce274e028b58bddfcc3d709960f594a`|`ybusd-fa59075d-signed-shortcut-lost`|2,603,151|role admin|`0x65b5cfaad25c39063a248684da546cab1cc46cf5`|
|`0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433`|`tradingvault-b5378cf5-rotate-signer-before-migrating`|2,142,511|upgrade (UUPS: owner)|`0x4cc434ab0b2e4e5f9c6b6326b00f88d15f4cb7a4`|
|`0x9f452b7cc24e6e6fa690fe77cf5dd2ba3dbf1ed9`|`bridge-9f452b7c-bridge-authorities`|2,024,119|upgrade (UUPS: owner)|`0x7c63e722a7d3ca4fafc29270d82b07e6b07fc564`|

Every root in this table has sent transactions. A control by `owner` or `admin` is not always a control of the funds:
EtherDelta's admin, for example, sets its fees, fee account and account-levels contract, while only a user
withdraws that user's balance. What each
function allows is left to the reader of `controls.csv.gz`.

**Tokens.** The 50 priced tokens, at market cap:

|Weakest control root|Tokens|Market cap (USD)|
|---|---|---|
|Multisig of plain accounts, threshold of keys exposed|9|86,010,825,588|
|One plain account, key exposed|6|48,471,724,307|
|No control found|19|46,707,629,612|
|Upgradeable, upgrade key not read|4|12,354,621,935|
|Timelock|5|7,486,159,985|
|Multisig with a contract owner|1|5,509,076,209|
|One plain account, key not exposed|1|2,628,867,463|
|Another contract|3|1,739,991,618|
|Multisig of plain accounts, fewer keys exposed than the threshold|2|382,318,870|

Seven tokens rest on one plain account:

|Token|Root|Control|Key|
|---|---|---|---|
|USDC|`0x807a96288a1a408dbc13de2b1d087d10356395d2`|proxy admin|exposed|
|cbBTC|`0x42d90b3faf2287475cdc863706bd7cc3e938c2af`|proxy admin|not exposed|
|PYUSD|`0xc94bcf6e1d8b3558e3b62e743630d50497e3851c`|proxy admin|exposed|
|cbETH|`0x4b8741c89abff2562e854899e24d67a36406ea03`|owner|exposed|
|USDtb|`0xd93826bb299765c87d13aeba2a7e5d9b27a03956`|proxy admin, through its ProxyAdmin|exposed|
|BNB|`0x00c5e04176d95a286fcce0e68c683ca0bfec8454`|owner|exposed|
|USDP|`0xc94bcf6e1d8b3558e3b62e743630d50497e3851c`|proxy admin|exposed|

Six of them are #362's six; the seventh, PYUSD, has the same admin key as USDP. Together they are $51.1B of supply
value. USDT's owner is a 3-of-6 Gnosis MultiSigWallet whose six owners are plain accounts, and all six have sent
transactions.

**THORChain's router.** The router holds 3.41M USDC and 2.11M USDT ($6.85M with its other tokens). Five vaults hold
it as allowances, each a plain account that has sent transactions:

|Vault|USDC and USDT allowance|
|---|---|
|`0x8c479a5882246ee5dd6937f128712e7f30eeb3a5`|1,638,540|
|`0x78a40c432cb69d9bf4ea6169c2200ee0850a63e1`|1,018,823|
|`0xf5f4ef1edc78d91ba7ddb8be70435e3735d3a26e`|805,255|
|`0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd`|746,315|
|`0x5eff2b6656ce2fce45962096c578674d56fc48b8`|652,435|

THORChain describes its vaults as threshold keys shared by its nodes. On Ethereum, each vault is still one secp256k1
key, so recovering it from its public key needs none of the shares.

**Census.** Of the curve census's 27 accounts without a card, 5 rest on one plain account with an exposed key
($4,970). One rests on a multisig of plain accounts ($45,246), one on another contract ($7,234), and 20 have no
control found.

## Limits

- Controls not read:
  - AccessControl roles that are not enumerable (RLUSD);
  - `wards` (DAI, USDS, sUSDS);
  - Aragon's ACL (stETH);
  - proxies whose admin is immutable (Aave's aToken proxies);
  - getters under other names (`governance()`, `guardian()`, `operator()`);
  - diamonds;
  - signers kept by a contract's own code.

  "No control found" therefore mixes contracts that are immutable with contracts whose control this method does not
  read. "Upgradeable, upgrade key not read" names the proxies among them.
- A UUPS proxy's upgrader is taken to be its `owner()`, the common case. A contract may gate upgrades otherwise.
- A key counts as exposed only when its account has sent a transaction or signed an EIP-7702 authorization. A key is
  also exposed by any signature recovered on chain: a Safe owner's signature in `execTransaction`, a permit, an order.
  So "not exposed", and a multisig with "fewer keys exposed than the threshold", may be exposed already.
- A timelock's proposers and a governor's voters are not resolved. A timelock delays an upgrade but does not stop it.
- Multisigs other than Safe and Gnosis MultiSigWallet count as "another contract". Contract owners of a multisig are
  not followed.
- The registry's values are the cards' own: read at each card's block, on its basis (held, market-cap or escrow), so
  the sets' totals are not comparable to each other.
- THORChain's vaults are found from the router's logs over the last 100,000 blocks. A vault with an allowance and no
  log in that window is missed. Maya Protocol's router was not read: no address for it on Ethereum was found in the
  registry or the task.
- One block: a control changed after 26,590,000 is not seen.
