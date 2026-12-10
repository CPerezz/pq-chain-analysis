# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Yodl router's fixed rate signer must keep a plain account to keep rates valid

Contract: YodlRouter 0xd89f15383385a492a86005af4accd9486312a3f3 · project yodl
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd89f15383385a492a86005af4accd9486312a3f3#code)

Why this severity: Signed exchange rates stop verifying only if the fixed rate signer moves its account to real code.

What happens: Yodl's router converts payment amounts with a signed exchange rate when a payer picks an external price feed. The rate must be signed with ECDSA by one signer fixed in the code, with no setter. If that signer's account takes real code, these payments fail; an EIP-7702 delegation keeps working.

What the team can do: Deploy a router with a replaceable rate verifier before the rate signer's account moves to real code.

Evidence:
- [verifyRateSignature](https://etherscan.io/address/0xd89f15383385a492a86005af4accd9486312a3f3#code) recovers the rate signature with ECDSA and compares it with the constant RATE_VERIFIER.

# Sentences of What happens

- what-1: Yodl's router converts payment amounts with a signed exchange rate when a payer picks an external price feed.  (checks: external, transfer-gate)
- what-2: The rate must be signed with ECDSA by one signer fixed in the code, with no setter.  (checks: constant, recover, verifier-call)
- what-3: If that signer's account takes real code, these payments fail; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover)

# Other parts and their checks

- evidence-1: checks recover, constant
- justification: checks constant, recover, verifier-code
- action: checks constant, not-proxy
- whose (operator): checks sweep
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "yodl"}

# The author's checks, as run

- [ok] constant: the rate signer is a constant in the code, so no function can replace it
    {"source": "0xd89f15383385a492a86005af4accd9486312a3f3", "file": "src/AbstractYodlRouter.sol", "line": 18, "has": "address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;"}
    found: src/AbstractYodlRouter.sol lines 18-18: address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
- [ok] recover: the rate signature is recovered with ECDSA and must match RATE_VERIFIER
    {"source": "0xd89f15383385a492a86005af4accd9486312a3f3", "file": "src/AbstractYodlRouter.sol", "line": 253, "has": "return ECDSA.recover(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;"}
    found: src/AbstractYodlRouter.sol lines 253-253: return ECDSA.recover(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
    {"source": "0xd89f15383385a492a86005af4accd9486312a3f3", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] external: an external price feed reverts the conversion unless the rate signature verifies
    {"source": "0xd89f15383385a492a86005af4accd9486312a3f3", "file": "src/AbstractYodlRouter.sol", "lines": [133, 136], "has": "if (!verifyRateSignature(priceFeeds[0])) {"}
    found: src/AbstractYodlRouter.sol lines 133-136: if (priceFeeds[0].feedType == EXTERNAL_FEED) { if (!verifyRateSignature(priceFeeds[0])) { revert("Invalid signature for 
- [ok] transfer-gate: a payment converts its amount through exchangeRate when a price feed is given
    {"source": "0xd89f15383385a492a86005af4accd9486312a3f3", "file": "src/routers/YodlTransferRouter.sol", "lines": [82, 86], "has": "exchangeRate(params.priceFeeds, params.amount)"}
    found: src/routers/YodlTransferRouter.sol lines 82-86: if (params.priceFeeds[0].feedType != NULL_FEED || params.priceFeeds[1].feedType != NULL_FEED) { { int256[2] memory price
- [ok] verifier-call: the deployed router checks rates against this signer
    {"call": "0xd89f15383385a492a86005af4accd9486312a3f3", "fn": "RATE_VERIFIER()(address)", "args": [], "is": "0xc71f6e1e4665d319610afA526BE529202cA13bB7"}
    found: 0xc71f6e1e4665d319610afa526be529202ca13bb7
- [ok] verifier-code: the rate signer has no code at the block, so its signatures still verify
    {"code": "0xc71f6e1e4665d319610afa526be529202ca13bb7", "is": "empty"}
    found: empty, 0 bytes
- [ok] verifier-nonce: the rate signer has never sent a transaction
    {"nonce": "0xc71f6e1e4665d319610afa526be529202ca13bb7", "is": 0}
    found: 0
- [ok] not-proxy: the router is a contract of its own (the scaffold found no proxy slots and no upgrade function)
    {"code": "0xd89f15383385a492a86005af4accd9486312a3f3", "is": "contract"}
    found: contract, 14,942 bytes
- [ok] sweep: whatever the router holds is fees or slippage sent to Yodl's fee treasury
    {"source": "0xd89f15383385a492a86005af4accd9486312a3f3", "file": "src/AbstractYodlRouter.sol", "lines": [198, 206], "has": "TransferHelper.safeTransfer(token, yodlFeeTreasury, IERC20(token).balanceOf(address(this)));"}
    found: src/AbstractYodlRouter.sol lines 198-206: function sweep(address token) external { if (token == NATIVE_TOKEN) { // transfer native token out of contract (bool suc
