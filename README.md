# 🧬 Generative NFT Launchpad with Merkle Allowlist

A full-stack Web3 NFT launchpad implementing ERC-721 NFTs with a
gas-efficient Merkle Tree allowlist, reveal mechanism, and minting DApp.

---

## 🚀 Features

- ERC-721 NFT Smart Contract
- ERC-2981 Royalty Support
- Allowlist Minting using Merkle Tree
- Public Minting Phase
- Reveal Mechanism
- Wallet-based Mint Limits
- Dockerized Hardhat + Frontend Setup

---

## 🏗 Tech Stack

- Solidity
- Hardhat
- OpenZeppelin
- MerkleTree.js
- Next.js
- Ethers.js
- Docker & Docker Compose

---

## 📦 Project Structure

```
contracts/        # Solidity contracts
scripts/          # Deploy, Merkle, IPFS scripts
frontend/         # Next.js DApp
test/             # Smart contract tests
```

---

## 🐳 Run with Docker

```bash
docker-compose up --build
```

- Hardhat Node → http://localhost:8545  
- Frontend → http://localhost:3000  

---

## 🔐 Merkle Allowlist

Allowlisted addresses are stored off-chain in `allowlist.json`.
A Merkle root is generated and stored on-chain for gas-efficient verification.

---

## 🧪 Testing

```bash
npm run test
```

---

## 🌍 Deployment

```bash
npm run deploy:sepolia
```

---

## 📜 License

MIT
