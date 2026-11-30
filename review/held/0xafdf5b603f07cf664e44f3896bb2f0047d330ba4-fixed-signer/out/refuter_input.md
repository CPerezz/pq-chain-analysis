# The author proposes: not-affected

This tBTC v1 deposit is a non-upgradeable clone in the LIQUIDATED end state (11) at the block. The signing group's key is fixed per deposit, and the only place this code recovers a signature against it is provideRedemptionSignature, which requires AWAITING_WITHDRAWAL_SIGNATURE. That state is entered only from ACTIVE or COURTESY_CALL (requestRedemption) or from AWAITING_WITHDRAWAL_PROOF (increaseRedemptionFee), and no function leads out of LIQUIDATED, so the fixed key is never checked here again. The ETH it holds leaves through withdrawFunds, which checks no signature. The other 4,305 clones keep their own state and are not covered.

# The author's checks, as run

- [ok] state: the deposit is in state 11 (LIQUIDATED) at the block
    {"call": "0xafdf5b603f07cf664e44f3896bb2f0047d330ba4", "fn": "currentState()(uint256)", "args": [], "is": "11"}
    found: 11
- [ok] enum: state 11 of the States enum is LIQUIDATED
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositStates.sol", "line": 30, "has": "LIQUIDATED"}
    found: solidity/contracts/deposit/DepositStates.sol lines 30-30: LIQUIDATED
- [ok] endstate: LIQUIDATED is an end state
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositStates.sol", "lines": [70, 75], "has": "_d.currentState == uint8(States.LIQUIDATED)"}
    found: solidity/contracts/deposit/DepositStates.sol lines 70-75: function inEndState(DepositUtils.Deposit storage _d) external view returns (bool) { return ( _d.currentState == uint8(St
- [ok] sigguard: the redemption signature is checked only while awaiting a withdrawal signature
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositRedemption.sol", "line": 178, "has": "require(_d.inAwaitingWithdrawalSignature(), \"Not currently awaiting a signature\");"}
    found: solidity/contracts/deposit/DepositRedemption.sol lines 178-178: require(_d.inAwaitingWithdrawalSignature(), "Not currently awaiting a signature");
- [ok] recover: this is the code's only call to the signature recovery
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositRedemption.sol", "line": 195, "has": "_d.signerPubkey().checkSig("}
    found: solidity/contracts/deposit/DepositRedemption.sol lines 195-195: _d.signerPubkey().checkSig(
- [ok] redeemable: a redeemable state is ACTIVE or COURTESY_CALL only
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositStates.sol", "lines": [82, 87], "has": "_d.currentState == uint8(States.COURTESY_CALL)"}
    found: solidity/contracts/deposit/DepositStates.sol lines 82-87: function inRedeemableState(DepositUtils.Deposit storage _d) external view returns (bool) { return ( _d.currentState == u
- [ok] entry: a redemption request needs a redeemable state
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositRedemption.sol", "line": 87, "has": "require(_d.inRedeemableState(), \"Redemption only available from Active or Courtesy state\");"}
    found: solidity/contracts/deposit/DepositRedemption.sol lines 87-87: require(_d.inRedeemableState(), "Redemption only available from Active or Courtesy state");
- [ok] feebump: the other way back into awaiting a signature needs AWAITING_WITHDRAWAL_PROOF
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositRedemption.sol", "line": 221, "has": "require(_d.inAwaitingWithdrawalProof(), \"Fee increase only available after signature provided\");"}
    found: solidity/contracts/deposit/DepositRedemption.sol lines 221-221: require(_d.inAwaitingWithdrawalProof(), "Fee increase only available after signature provided");
- [ok] clone: the address is a 45-byte clone, not an upgradeable proxy
    {"code": "0xafdf5b603f07cf664e44f3896bb2f0047d330ba4", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] withdraw: withdrawFunds pays out in an end state without any signature
    {"source": "0xcffdcb12b74be900e2020b9d96d256f1fea96342", "file": "solidity/contracts/deposit/DepositUtils.sol", "lines": [400, 404], "has": "require(_d.inEndState(), \"Contract not yet terminated\");"}
    found: solidity/contracts/deposit/DepositUtils.sol lines 400-404: function withdrawFunds(DepositUtils.Deposit storage _d) internal { uint256 available = _d.withdrawableAmounts[msg.sender
- [ok] eth: the deposit holds about 49.31 ETH, payable through withdrawFunds
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xafdf5b603f07cf664e44f3896bb2f0047d330ba4"], "is": "49310541936300000000"}
    found: 49310541936300000000
