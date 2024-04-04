# VeilYield Architecture

- Contracts handle encrypted I/O and public control flow.
- FHE processing occurs off-chain or within compatible FHEVM environments.
- Oracles provide public market data; sensitive user state remains encrypted.

## Strategy Selection

Public APY/TVL feeds inform selection; per-user amounts remain encrypted.

## FHE Integration

Use FHEVM-compatible SDK to evaluate ciphertext ops; only users decrypt results.

## Governance

DAO governs strategy allow-list and upgrades.

## Future Work

- Cross-chain expansion
- AI-assisted strategies
