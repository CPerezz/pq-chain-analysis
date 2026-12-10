# The author proposes: not-affected

This address is Balancer's StableSurgeHook, a swap-fee hook. It inherits no token and has no permit, DOMAIN_SEPARATOR or nonces function in its runtime code, and its code makes no call to the ecrecover precompile: it reads the Vault and calls pools' onSwap. The permit the old row describes belongs to the pool tokens (BalancerPoolToken), which are other addresses.

# The author's checks, as run

- [ok] inherits: the hook inherits no token contract, so no permit
    {"source": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "file": "contracts/StableSurgeHook.sol", "line": 39, "has": "contract StableSurgeHook is IStableSurgeHook, BaseHooks, VaultGuard, SingletonAuthentication, Version {"}
    found: contracts/StableSurgeHook.sol lines 39-39: contract StableSurgeHook is IStableSurgeHook, BaseHooks, VaultGuard, SingletonAuthentication, Version {
- [ok] onswap: StablePool is used only as an interface to call the pool's swap math
    {"source": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "file": "contracts/StableSurgeHook.sol", "line": 136, "has": "StablePool(pool).onSwap(params);"}
    found: contracts/StableSurgeHook.sol lines 136-136: uint256 amountCalculatedScaled18 = StablePool(pool).onSwap(params);
- [ok] pooltoken-permit: the permit in the bundled source is BalancerPoolToken's, a contract this hook does not inherit
    {"source": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "file": "@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol", "line": 127, "has": "function permit("}
    found: @balancer-labs/v3-vault/contracts/BalancerPoolToken.sol lines 127-127: function permit(
- [ok] no-permit: the runtime code has no permit function
    {"selector": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "absent": true}
    found: 0xd505accf absent
- [ok] no-domain: the runtime code has no EIP-712 domain separator getter
    {"selector": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "fn": "DOMAIN_SEPARATOR()", "absent": true}
    found: 0x3644e515 absent
- [ok] no-nonces: the runtime code has no signature nonces
    {"selector": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "fn": "nonces(address)", "absent": true}
    found: 0x7ecebe00 absent
- [ok] has-own: the selector scan finds the hook's own functions, so the absences above are meaningful
    {"selector": "0xbdbadc891bb95dee80ebc491699228ef0f7d6ff1", "fn": "getSurgeThresholdPercentage(address)"}
    found: 0xe2381602 present
