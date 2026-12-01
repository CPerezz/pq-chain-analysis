# Sent back by the final reader

Anon decided (2026-12-01): a rotate-signer notice on both addresses: this implementation and its proxy 0x1c61d49eef44ef278d2fd8ae7d2c6806a8ac4263 (a row of its own, added by the reader). The Compact Emissary: setConfig lets any sponsor store an ECDSA signer for itself at any time; a sponsor whose stored signer's account takes real code must rotate the signer first. No config is set yet on either address (no EmissaryConfigUpdated logs, blocks 24,534,681 to 26,438,999): say so. INFORMATIONAL, pattern rotate-signer-before-migrating; say on this card that it is the implementation and that the proxy has its own card. Submit until ACCEPTED.

# The refuter's objections

- Not-affected cannot rest on the log read alone, and no fuller read exists either: the gateway refuses the wide eth_getLogs the question asks about and its cache holds nothing for either address with this topic, so even the reader's own figure is unverifiable here
- Regardless, the row cannot be not-affected: setConfig lets any sponsor set an ECDSA signer for itself at any time with no signature (lines 167-168, 201), so the path stays open (reopened, not path-closed); and the finding belongs on proxy 0x1c61d49e, which runs this code, not on the unused implementation

# Parts the refuter says do not hold

- question: The log read cannot be re-run or extended through the gateway: it refuses eth_getLogs spans over 2,000 blocks for an agent, and the gateway's own cache has no entry for either address with this topic (checked directly in cache.db), so the reader's wider scan was made some other way and cannot be verified here. That is moot either way: setConfig (Emissary.sol 114-218) is permissionless, a sponsor calling it itself (account == msg.sender, line 201) stores an ECDSA signer at any time with no signature at all, and _validateSignature (301-303) then compares ecrecover with it. Empty logs today cannot make the path closed for good.
