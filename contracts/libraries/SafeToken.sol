// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IERC20Minimal} from "../interfaces/IERC20Minimal.sol";

library SafeToken {
  function safeTransfer(IERC20Minimal token, address to, uint256 value) internal {
    require(token.transfer(to, value), "TRANSFER_FAILED");
  }
  function safeTransferFrom(IERC20Minimal token, address from, address to, uint256 value) internal {
    require(token.transferFrom(from, to, value), "TRANSFER_FROM_FAILED");
  }
  function safeApprove(IERC20Minimal token, address spender, uint256 value) internal {
    require(token.approve(spender, value), "APPROVE_FAILED");
  }
}
