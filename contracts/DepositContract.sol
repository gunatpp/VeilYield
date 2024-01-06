// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IERC20Minimal} from "./interfaces/IERC20Minimal.sol";
import {SafeToken} from "./libraries/SafeToken.sol";

/// @title DepositContract
/// @notice Accepts encrypted deposit/withdraw requests and emits events for off-chain FHE processing.
contract DepositContract {
  using SafeToken for IERC20Minimal;

  IERC20Minimal public immutable asset;
  address public immutable vault;

  event EncryptedDeposit(address indexed user, bytes ciphertextAmount, bytes metadata);
  event EncryptedWithdraw(address indexed user, bytes ciphertextAmount, bytes metadata);

  constructor(IERC20Minimal _asset, address _vault) {
    asset = _asset;
    vault = _vault;
  }

  function depositEncrypted(bytes calldata ciphertextAmount, bytes calldata metadata) external {
    emit EncryptedDeposit(msg.sender, ciphertextAmount, metadata);
  }

  function withdrawEncrypted(bytes calldata ciphertextAmount, bytes calldata metadata) external {
    emit EncryptedWithdraw(msg.sender, ciphertextAmount, metadata);
  }

  event VaultSynchronized(address indexed user, bytes ciphertextDelta);
  function syncVault(address user, bytes calldata ciphertextDelta) external {
    emit VaultSynchronized(user, ciphertextDelta);
  }

  function version() external pure returns (string memory) { return "1.0.0"; }
}
