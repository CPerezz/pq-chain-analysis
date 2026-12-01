# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Subscription tickets stop if the ticket signer's account takes real code

Contract: AdminUpgradeabilityProxy 0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $701, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519#code)

Why this severity: Breaks only if the ticket signer's account takes real code; that same account is the proxy admin and can upgrade first.

What happens: This subscription contract accepts a new subscription, a plan change or an extension only with a ticket signed by its ticket signer, set once at setup. If that signer's account takes real code these calls revert until an upgrade; a 7702 delegation keeps working. Unsubscribe, withdraw need no ticket.

What the team can do: Before account 0x69cf…402e takes real code, use its proxy admin role to upgrade to code that can replace the ticket signer, then replace it.

Evidence:
- [_validateTicket](https://etherscan.io/address/0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519#code) recovers the signer with ecrecover and reverts unless it is the stored ticket provider.
- The [ticket signer](https://etherscan.io/address/0x69cf20bc28fbc0632f95529e4410a0c2ba25402e) has no code and is also this proxy's admin, which can call upgradeTo.

# Sentences of What happens

- what-1: This subscription contract accepts a new subscription, a plan change or an extension only with a ticket signed by its ticket signer, set once at setup.  (checks: validate, subscribe, initwrite, initializer)
- what-2: If that signer's account takes real code these calls revert until an upgrade; a 7702 delegation keeps working. Unsubscribe, withdraw need no ticket.  (checks: recover, validate, upgrade, unsub, withdraw)

# Other parts and their checks

- evidence-1: checks validate, recover
- evidence-2: checks tp, tpcode, tpnonce, admin, upgrade
- justification: checks tp, admin, upgrade
- action: checks tp, admin, upgrade, initwrite
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "upgradeable": "yes", "admin": "0x69cf20bc28fbc0632f95529e4410a0c2ba25402e"}

# The author's checks, as run

- [ok] impl: the proxy runs SubscriptionETH 0x5f92…5519
    {"storage": "0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6", "slot": "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3", "is": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519"}
    found: 0x0000000000000000000000005f92a7a57d36008fb4af2583de2cf0b4b74c5519
- [ok] admin: the proxy's admin is 0x69cf…402e
    {"storage": "0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6", "slot": "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b", "is": "0x69cf20bc28fbc0632f95529e4410a0c2ba25402e"}
    found: 0x00000000000000000000000069cf20bc28fbc0632f95529e4410a0c2ba25402e
- [ok] upgrade: the admin can replace the implementation
    {"source": "0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6", "file": "AdminUpgradeabilityProxy.sol", "lines": [255, 256], "has": "function upgradeTo(address newImplementation) external ifAdmin {"}
    found: AdminUpgradeabilityProxy.sol lines 255-256: function upgradeTo(address newImplementation) external ifAdmin { _upgradeTo(newImplementation);
- [ok] tp: the ticket signer is 0x69cf…402e, the same account as the admin
    {"call": "0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6", "fn": "ticketProvider()(address)", "is": "0x69cf20bc28fbc0632f95529e4410a0c2ba25402e"}
    found: 0x69cf20bc28fbc0632f95529e4410a0c2ba25402e
- [ok] tpcode: the ticket signer has no code
    {"code": "0x69cf20bc28fbc0632f95529e4410a0c2ba25402e", "is": "empty"}
    found: empty, 0 bytes
- [ok] tpnonce: the ticket signer has never sent a transaction, so it is presumed live
    {"nonce": "0x69cf20bc28fbc0632f95529e4410a0c2ba25402e", "is": 0}
    found: 0
- [ok] validate: the call reverts unless the recovered signer is the stored ticket provider
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "lines": [1062, 1063], "has": "require(_ticketProvider == ticketProvider, \"ticket signer is invalid\");"}
    found: SubscriptionETH.sol lines 1062-1063: address _ticketProvider = getSignerAddress(_plan, _price, _ticketExpiration, _contractAddress, _signature); require(_tic
- [ok] recover: the ticket signer is recovered with ecrecover
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "line": 259, "has": "return ecrecover(hash, v, r, s);"}
    found: SubscriptionETH.sol lines 259-259: return ecrecover(hash, v, r, s);
- [ok] subscribe: subscribe checks a ticket first; upgradePlan, downgradePlan and extendSubscription do the same
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "lines": [725, 732], "has": "_validateTicket(_plan, _price, _ticketExpiration, _contractAddress, _signature);"}
    found: SubscriptionETH.sol lines 725-732: function subscribe( Plan _plan, uint _price, uint _ticketExpiration, address _contractAddress, bytes calldata _signature
- [ok] initwrite: initialize is the only writer of the ticket provider
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "line": 721, "has": "ticketProvider = _ticketProvider;"}
    found: SubscriptionETH.sol lines 721-721: ticketProvider = _ticketProvider;
- [ok] initializer: initialize can run once
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "line": 716, "has": ") public initializer {"}
    found: SubscriptionETH.sol lines 716-716: ) public initializer {
- [ok] unsub: unsubscribe takes no ticket
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "lines": [817, 821], "has": "function unsubscribe() external {"}
    found: SubscriptionETH.sol lines 817-821: function unsubscribe() external { (,,,uint balance,,,) = getSubscriptionStatus(msg.sender); Subscription storage subscri
- [ok] withdraw: withdraw takes no ticket
    {"source": "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519", "file": "SubscriptionETH.sol", "lines": [1037, 1040], "has": "function withdraw() public {"}
    found: SubscriptionETH.sol lines 1037-1040: function withdraw() public { while(isOldestSubscriptionExpired()) { disableOldestSubsription(); }
