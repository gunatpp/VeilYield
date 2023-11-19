// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title GovernanceTreasury
/// @notice Accrues management fees on encrypted yield (percent configured off-chain).
contract GovernanceTreasury {
  address public feeRecipient;
  uint256 public managementFeeBps; // e.g., 500 = 5%

  event FeeParamsUpdated(address recipient, uint256 bps);

  constructor(address _recipient, uint256 _bps) {
    feeRecipient = _recipient;
    managementFeeBps = _bps;
  }

  function setFeeParams(address _recipient, uint256 _bps) external {
    feeRecipient = _recipient;
    managementFeeBps = _bps;
    emit FeeParamsUpdated(_recipient, _bps);
  }

  function getFeeRecipient() external view returns (address) { return feeRecipient; }
  function getFeeBps() external view returns (uint256) { return managementFeeBps; }
}
