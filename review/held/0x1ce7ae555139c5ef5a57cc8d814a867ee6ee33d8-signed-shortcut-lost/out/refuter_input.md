# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token.Store makers with real code lose signed orders; withdraw stays

Contract: TokenStore 0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $1,144,303, users' funds (this address)
Activity: 72 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code)

Why this severity: Breaks only for a maker who moves its own account to real code; taking and withdrawing stay.

What happens: Token.Store fills an order only when its ECDSA signature recovers to the maker. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working. It still takes orders as caller and withdraws by direct call; nothing is locked.

What the team can do: Tell makers moving to real code that their signed orders stop filling; they can still take and withdraw.

Evidence:
- [trade](https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code) requires the maker's recovered ECDSA signature; the taker is the caller.
- [withdraw and withdrawToken](https://etherscan.io/address/0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8#code) pay the caller its own balance without a signature.

# Sentences of What happens

- what-1: Token.Store fills an order only when its ECDSA signature recovers to the maker.  (checks: trade)
- what-2: A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working.  (checks: trade)
- what-3: It still takes orders as caller and withdraws by direct call; nothing is locked.  (checks: trade-caller, withdraw, withdraw-token)

# Other parts and their checks

- evidence-1: checks trade, trade-caller
- evidence-2: checks withdraw, withdraw-token
- justification: checks trade, withdraw, withdraw-token
- action: checks trade, withdraw, withdraw-token
- whose (users): checks withdraw, withdraw-token
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] trade: the order signature must recover to the maker named in the call
    {"source": "0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8", "file": "TokenStore.sol", "line": 219, "has": "_v, _r, _s) != _user ||"}
    found: TokenStore.sol lines 219-219: if (ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash), _v, _r, _s) != _user ||
- [ok] trade-caller: the taker is the caller and signs nothing
    {"source": "0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8", "file": "TokenStore.sol", "line": 224, "has": "_user, msg.sender, _amount);"}
    found: TokenStore.sol lines 224-224: tradeBalances(_tokenGet, _amountGet, _tokenGive, _amountGive, _user, msg.sender, _amount);
- [ok] withdraw: withdraw pays the caller its ETH balance with no signature
    {"source": "0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8", "file": "TokenStore.sol", "lines": [174, 177], "has": "if (!msg.sender.call.value(_amount)()) {"}
    found: TokenStore.sol lines 174-177: function withdraw(uint _amount) { require(tokens[0][msg.sender] >= _amount); tokens[0][msg.sender] = safeSub(tokens[0][m
- [ok] withdraw-token: withdrawToken pays the caller its token balance with no signature
    {"source": "0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8", "file": "TokenStore.sol", "lines": [194, 198], "has": "if (!Token(_token).transfer(msg.sender, _amount)) {"}
    found: TokenStore.sol lines 194-198: function withdrawToken(address _token, uint _amount) { require(_token != 0); require(tokens[_token][msg.sender] >= _amou
- [ok] not-deprecated: the exchange is not deprecated at the block
    {"call": "0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8", "fn": "deprecated()(bool)", "is": "false"}
    found: False
