# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Transit orders stop if the quote signer's account takes real code

Contract: TransitStation 0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,690 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code)

Why this severity: Breaks only if the quote signer moves to real code; an authorised caller can replace that key first.

What happens: Every order submitted to this Transit station needs a quote signed with ECDSA by one stored backend key. If that key's account takes real code, new orders here are refused until an authorised caller sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Replace the quote signer with setQuoteSigner before moving that key's account to real code.

Evidence:
- [_verifyAndCollect](https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code) recovers the quote's signer and reverts unless it equals the stored quoteSigner.
- A real [order](https://etherscan.io/tx/0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc) reverts when replayed with real code at the quote signer, and succeeds with a delegation.

# Sentences of What happens

- what-1: Every order submitted to this Transit station needs a quote signed with ECDSA by one stored backend key.  (checks: recover, signer, stored, paused)
- what-2: If that key's account takes real code, new orders here are refused until an authorised caller sets a new key; an EIP-7702 delegation keeps working.  (checks: recover, setter, replay-code, replay-7702)

# Other parts and their checks

- evidence-1: checks recover, stored
- evidence-2: checks tx, replay-code, replay-7702
- justification: checks recover, setter, owner
- action: checks setter, owner, signer
- whose (users): checks collect
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] recover: the quote's digest is recovered with ECDSA and must equal the stored quoteSigner
    {"source": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "file": "src/transit/TransitStation.sol", "lines": [594, 596], "has": "if (signer != quoteSigner) revert InvalidSigner(signer);"}
    found: src/transit/TransitStation.sol lines 594-596: digest = keccak256(abi.encodePacked(hex"1901", _domainSeparator(), hashQuote(quote))); address signer = ECDSA.recover(di
- [ok] stored: the quote signer is a stored backend key
    {"source": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "file": "src/transit/TransitStation.sol", "lines": [110, 111], "has": "address public quoteSigner;"}
    found: src/transit/TransitStation.sol lines 110-111: /// @notice Trusted backend key; every `Quote` must carry its EIP-712 signature. address public quoteSigner;
- [ok] setter: setQuoteSigner replaces the key, callable by the owner or an allowed role
    {"source": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "file": "src/transit/TransitStation.sol", "lines": [423, 426], "has": "function setQuoteSigner(address signer) external requiresAuth {"}
    found: src/transit/TransitStation.sol lines 423-426: function setQuoteSigner(address signer) external requiresAuth { if (signer == address(0)) revert ZeroAddress(); quoteSig
- [ok] owner: the owner that can call setQuoteSigner is set (a Safe)
    {"call": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "fn": "owner()(address)", "is": "0x0000000000417626Ef34D62C4DC189b021603f2F"}
    found: 0x0000000000417626ef34d62c4dc189b021603f2f
- [ok] signer: the quote signer at the block
    {"call": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "fn": "quoteSigner()(address)", "is": "0xE4a40e9E04eb7F33368D998FD423073b778Ce420"}
    found: 0xe4a40e9e04eb7f33368d998fd423073b778ce420
- [ok] signer-code: the quote signer has no code at the block, so it signs today
    {"code": "0xe4a40e9e04eb7f33368d998fd423073b778ce420", "is": "empty"}
    found: empty, 0 bytes
- [ok] collect: the money moved is the submitting user's own offer
    {"source": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "file": "src/transit/TransitStation.sol", "lines": [604, 608], "has": "offer.safeTransferFrom(msg.sender, offerReceiver, net);"}
    found: src/transit/TransitStation.sol lines 604-608: if (quote.protocolFee > 0) offer.safeTransferFrom(msg.sender, protocolFeeRecipient, quote.protocolFee); if (quote.integr
- [ok] tx: a real order sent straight to this station succeeded
    {"tx": "0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc", "to": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "ok": true}
    found: block 26,352,158, to 0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28, succeeded
- [ok] replay-code: with real code at the quote signer the order reverts
    {"replay": "0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-7702: with an EIP-7702 delegation at the quote signer the order succeeds
    {"replay": "0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] paused: the station is not paused at the block
    {"call": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "fn": "paused()(bool)", "is": "false"}
    found: False
