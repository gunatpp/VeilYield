// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {IERC20Minimal} from "../interfaces/IERC20Minimal.sol";

contract AaveAdapter {
  IERC20Minimal public immutable asset;
  constructor(IERC20Minimal _asset){ asset = _asset; }
  function deposit(bytes calldata encryptedAmount) external { encryptedAmount; }
  function withdraw(bytes calldata encryptedAmount) external { encryptedAmount; }
}
