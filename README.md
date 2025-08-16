# FHE Rating System

🔐 **FHE Rating System** is a privacy-preserving web application powered by Zama's Fully Homomorphic Encryption Virtual Machine (FHEVM). It allows users to submit ratings (1-10) without revealing their individual scores. Ratings are encrypted on the client side and aggregated on-chain without decryption, ensuring complete user privacy.

## 🚀 Features

* **Encrypted Ratings**: All ratings are homomorphically encrypted using FHEVM.
* **Privacy by Design**: Individual ratings are never decrypted, only aggregated results (sum, count) are accessible.
* **Zama FHEVM Integration**: Uses Zama's official SDK and smart contracts for secure encrypted computation.
* **MetaMask Support**: Connect, sign, and interact securely with Sepolia testnet.
* **Relayer SDK Integration**: Handles ZK proofs and encryption client-side.
* **Interactive UI**: Built-in dynamic star rating interface with futuristic visuals.

## 🛠 Installation

### Prerequisites

* Node.js (>= 16.x)
* Hardhat (installed via `npx` or globally)
* MetaMask browser extension
* Git

### Clone the Repository

```bash
git clone https://github.com/your-username/fhe-rating-system.git
cd fhe-rating-system
```

### Install Dependencies

```bash
npm install
```

### Configure Environment

1. Create a `.env` file:

```bash
cp .env.example .env
```

2. Fill in your wallet private key and API keys as needed.

### Compile Contracts

```bash
npx hardhat compile
```

### Deploy to Sepolia

```bash
npx hardhat run scripts/deploy.ts --network sepolia
```

### Run Locally

You can use a local server or open the `index.html` file directly in your browser. Make sure you are connected to the Sepolia network in MetaMask.

## 🧠 How It Works

* Users select a star rating.
* The rating is encrypted via the Zama Relayer SDK.
* The encrypted value is sent to the smart contract.
* The contract homomorphically adds the new value to the sum and count.
* On request, users can decrypt the aggregated results via the relayer.

## 📄 Contracts

Located in the `contracts/` directory. The main contract is `EncryptedRating.sol`.

## 📚 Technologies

* Solidity + Hardhat
* Zama FHEVM
* Ethers.js v6
* Zama Relayer SDK (v0.1.2)
* HTML/CSS/JS (Vanilla + futuristic styles)

## ✅ Demo

Hosted version (optional): *coming soon*

## 🔐 Disclaimer

This is a demonstration project for FHEVM integration and is not audited for production use.

## 📄 License

MIT License.

---

Enjoy building privacy-first blockchain apps with Zama! 🔐✨
