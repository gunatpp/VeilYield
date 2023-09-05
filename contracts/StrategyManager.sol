// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title StrategyManager
/// @notice Chooses the best protocol given public APY/TVL data (privacy on user ops).
contract StrategyManager {
  struct Strategy {
    string name;
    address adapter;
    bool enabled;
  }

  Strategy[] public strategies;
  event StrategyAdded(uint256 id, string name, address adapter);
  event StrategyStatus(uint256 id, bool enabled);

  function addStrategy(string memory name, address adapter) external {
    strategies.push(Strategy({name: name, adapter: adapter, enabled: true}));
    emit StrategyAdded(strategies.length - 1, name, adapter);
  }

  function setEnabled(uint256 id, bool enabled) external {
    strategies[id].enabled = enabled;
    emit StrategyStatus(id, enabled);
  }

  function bestStrategy() external view returns (uint256 id) {
    for (uint256 i = 0; i < strategies.length; i++) {
      if (strategies[i].enabled) return i;
    }
    revert("NO_STRATEGY");
  }

  function strategyCount() external view returns (uint256) { return strategies.length; }
}
