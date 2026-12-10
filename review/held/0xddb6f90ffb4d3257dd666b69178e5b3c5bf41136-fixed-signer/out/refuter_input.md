# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RedStone weETH price feed refuses oracle keys moved to real code

Contract: MergedAdapterWithRoundsWeethV1 0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136 · project redstone
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 899 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a#code)

Why this severity: Nothing breaks unless oracle keys move to real code; the five keys can be replaced only by upgrading the code.

What happens: RedStone's weETH price feed accepts a price only when two of five oracle keys set in its code sign it. A key moved to real code makes updates carrying its signature revert; an EIP-7702 delegation keeps working. With fewer than two plain keys, updates stop until the feed is upgraded.

What the team can do: Upgrade the feed to a new signer list before any of its five oracle keys moves its account to real code.

Evidence:
- The [verified code](https://etherscan.io/address/0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a#code) recovers each signature with ecrecover, accepts five fixed addresses, reverts on any other, and needs two.
- The feed is a proxy of an [admin contract](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573) owned by a [2-of-3 multisig](https://etherscan.io/address/0x6906f3a09bcc1b7cd3b0c8626724299618df4472), which can upgrade it.
- A [signed update](https://etherscan.io/tx/0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0) succeeded and still does under the change, but reverts when one of its signers has real code.

# Sentences of What happens

- what-1: RedStone's weETH price feed accepts a price only when two of five oracle keys set in its code sign it.  (checks: feed-id, update, ecrecover, recover, signers, threshold, quorum)
- what-2: A key moved to real code makes updates carrying its signature revert; an EIP-7702 delegation keeps working.  (checks: revert0, replay-code, replay-delegated)
- what-3: With fewer than two plain keys, updates stop until the feed is upgraded.  (checks: quorum, threshold, padmin, upgrade-sel)

# Other parts and their checks

- evidence-1: checks ecrecover, recover, signers, threshold, revert0
- evidence-2: checks padmin, admin-impl, upgrade-sel, admin-owner, safe-threshold, safe-owners
- evidence-3: checks tx, replay-today, replay-8151, replay-code, round
- justification: checks ecrecover, signers, padmin, admin-owner, replay-today, replay-8151
- action: checks signers, padmin, admin-impl, admin-owner, upgrade-sel
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed
- facts the author states beside the tool's: {"project": "redstone"}

# The author's checks, as run

- [ok] feed-id: the feed is weETH
    {"call": "0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136", "fn": "getDataFeedId()(bytes32)", "is": "0x7765455448000000000000000000000000000000000000000000000000000000"}
    found: 0x7765455448000000000000000000000000000000000000000000000000000000
- [ok] update: an update takes its values from the signed packages in the calldata
    {"source": "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a", "file": "@redstone-finance/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol", "line": 102, "has": "uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray);"}
    found: @redstone-finance/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol lines 102-102: uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray);
- [ok] ecrecover: each package signer is recovered with ecrecover
    {"source": "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a", "file": "@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol", "line": 25, "has": "return ecrecover(signedHash, v, r, s);"}
    found: @redstone-finance/evm-connector/contracts/libs/SignatureLib.sol lines 25-25: return ecrecover(signedHash, v, r, s);
- [ok] recover: the recovered address is looked up in the authorised signer list
    {"source": "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a", "file": "@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol", "lines": [220, 224], "has": "signerIndex = getAuthorisedSignerIndex(signerAddress);"}
    found: @redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol lines 220-224: signerAddress = SignatureLib.recoverSignerAddress( signedHash, calldataNegativeOffset + SIG_BS ); signerIndex = getAutho
- [ok] signers: five addresses fixed in the code are accepted; any other reverts
    {"source": "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a", "file": "@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol", "lines": [15, 22], "has": "revert SignerNotAuthorised(signerAddress);"}
    found: @redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol lines 15-22: if (signerAddress == 0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774) { return 0; } else if (signerAddress == 0xdEB22f54738d5
- [ok] threshold: the feed requires two distinct signers
    {"call": "0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136", "fn": "getUniqueSignersThreshold()(uint8)", "is": 2}
    found: 2
- [ok] quorum: fewer distinct signers than the threshold reverts the update
    {"source": "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a", "file": "@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol", "lines": [299, 302], "has": "revert InsufficientNumberOfUniqueSigners("}
    found: @redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol lines 299-302: if (uniqueSignerCountForDataFeedIds[dataFeedIndex] < uniqueSignersThreshold) { revert InsufficientNumberOfUniqueSigners(
- [ok] revert0: an empty recovery (zero address) is refused with a revert
    {"call": "0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136", "fn": "getAuthorisedSignerIndex(address)(uint8)", "args": ["0x0000000000000000000000000000000000000000"], "reverts": true}
    found: reverted (eth_call: {'data': '0xec459bc000000000000000000000000000000000000000000000000000)
- [ok] padmin: the proxy's admin is 0x8223...f573
    {"storage": "0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573"}
    found: 0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573
- [ok] upgrade-sel: the admin contract has the upgrade function
    {"selector": "0x8223a6271d1e0bda019ee55d545d7b86eff1f573", "fn": "upgrade(address,address)"}
    found: 0x99a88ec4 present
- [ok] admin-impl: the admin contract manages this proxy
    {"call": "0x8223a6271d1e0bda019ee55d545d7b86eff1f573", "fn": "getProxyImplementation(address)(address)", "args": ["0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136"], "is": "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a"}
    found: 0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a
- [ok] admin-owner: the admin contract's owner, who can upgrade
    {"call": "0x8223a6271d1e0bda019ee55d545d7b86eff1f573", "fn": "owner()(address)", "is": "0x6906f3a09bcc1b7cd3b0c8626724299618df4472"}
    found: 0x6906f3a09bcc1b7cd3b0c8626724299618df4472
- [ok] safe-threshold: the owner is a multisig needing two signatures
    {"call": "0x6906f3a09bcc1b7cd3b0c8626724299618df4472", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] safe-owners: the multisig has three owners
    {"call": "0x6906f3a09bcc1b7cd3b0c8626724299618df4472", "fn": "getOwners()(address[])", "is": ["0xded99b7f82a3ddada95bc102f7d172e74d24a981", "0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1", "0x52acd229e2550518400d3af420b80cfa843a5e6d"]}
    found: ('0xded99b7f82a3ddada95bc102f7d172e74d24a981', '0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1', '0x52acd229e2550518400d3af420b80cfa843a5e6d')
- [ok] tx: a real signed update to this feed succeeded
    {"tx": "0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0", "to": "0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136", "ok": true}
    found: block 26,413,694, to 0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136, succeeded
- [ok] round: the feed has recorded 12,763 rounds
    {"call": "0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136", "fn": "latestRound()(uint80)", "is": 12763}
    found: 12763
- [ok] replay-today: the replay reproduces the update today
    {"replay": "0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: the update still succeeds under EIP-8151 with nobody migrating
    {"replay": "0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: with real code at a signer the update reverts
    {"replay": "0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-delegated: with an EIP-7702 delegation at the signer the update succeeds
    {"replay": "0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
