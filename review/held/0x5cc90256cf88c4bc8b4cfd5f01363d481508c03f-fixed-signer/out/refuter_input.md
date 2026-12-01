# The author proposes: not-affected

The only signature check is in accept, which runs once: it reverts once accepted is set, accepted is already true at the block, and nothing ever clears it. The payout path, withdraw, recovers no signature.

# The author's checks, as run

- [ok] recover: accept is where the signature is recovered
    {"source": "0x5cc90256cf88c4bc8b4cfd5f01363d481508c03f", "file": "src/MetricScopedPayout.sol", "line": 162, "has": "if (_recover(digest, signature) != owner) revert InvalidSignature();"}
    found: src/MetricScopedPayout.sol lines 162-162: if (_recover(digest, signature) != owner) revert InvalidSignature();
- [ok] once: accept runs only once
    {"source": "0x5cc90256cf88c4bc8b4cfd5f01363d481508c03f", "file": "src/MetricScopedPayout.sol", "line": 158, "has": "if (accepted) revert AlreadyAccepted();"}
    found: src/MetricScopedPayout.sol lines 158-158: if (accepted) revert AlreadyAccepted();
- [ok] set: accept sets the flag
    {"source": "0x5cc90256cf88c4bc8b4cfd5f01363d481508c03f", "file": "src/MetricScopedPayout.sol", "line": 179, "has": "accepted = true;"}
    found: src/MetricScopedPayout.sol lines 179-179: accepted = true;
- [ok] withdraw: withdraw checks the Safe state, not a signature
    {"source": "0x5cc90256cf88c4bc8b4cfd5f01363d481508c03f", "file": "src/MetricScopedPayout.sol", "lines": [191, 197], "has": "function withdraw() external {"}
    found: src/MetricScopedPayout.sol lines 191-197: function withdraw() external { if (entered) revert ReentrantCall(); entered = true; if (block.chainid != chainId) revert
- [ok] accepted: the permission is already accepted at the block
    {"call": "0x5cc90256cf88c4bc8b4cfd5f01363d481508c03f", "fn": "accepted()(bool)", "is": "true"}
    found: True
