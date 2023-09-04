// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract MockOracle {
  int256 public answer;
  function set(int256 a) external { answer = a; }
  function latestAnswer() external view returns (int256) { return answer; }
}
