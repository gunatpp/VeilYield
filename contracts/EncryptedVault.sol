// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title EncryptedVault
/// @notice Stores principal and yield in encrypted form (ciphertexts processed off-chain via FHEVM).
contract EncryptedVault {
  mapping(address => bytes) private _balanceCiphertext;

  event BalanceUpdated(address indexed user, bytes newCiphertext);

  function setBalanceCiphertext(address user, bytes calldata ciphertext) external {
    _balanceCiphertext[user] = ciphertext;
    emit BalanceUpdated(user, ciphertext);
  }

  function getBalanceCiphertext(address user) external view returns (bytes memory) {
    return _balanceCiphertext[user];
  }

  function clearBalance(address user) external {
    delete _balanceCiphertext[user];
  }
}
