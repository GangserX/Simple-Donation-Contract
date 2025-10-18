# 💰 Smart Donation Contract

A simple, secure, and transparent Ethereum-based smart contract that allows anyone to donate ETH to a cause, while ensuring that only the designated owner can withdraw the collected funds. This project serves as a foundational example of how smart contracts can be used for fundraising and crowdfunding in a decentralized manner.

## 📚 Table of Contents

- [📋 Overview](#-overview)
- [✨ Features](#-features)
- [🔧 How It Works](#-how-it-works)
- [📝 Contract API](#-contract-api)
  - [State Variables](#-state-variables)
  - [Functions](#-functions)
  - [Events](#-events)
- [🚀 Getting Started](#-getting-started)
  - [Prerequisites](#-prerequisites)
  - [Installation & Setup](#-installation--setup)
  - [Compiling](#-compiling)
  - [Testing](#-testing)
  - [Deployment](#-deployment)
- [💡 Usage Examples](#-usage-examples)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)

## 📋 Overview

This Solidity smart contract provides a transparent and secure donation platform. It is designed to be simple and easy to understand, making it a great starting point for developers new to smart contract development. The contract ensures that all donations are publicly viewable on the blockchain, and only the contract owner has the authority to withdraw the accumulated funds.

## ✨ Features

- **Public Donations**: Anyone can send ETH to the contract as a donation.
- **Donation Tracking**: The contract keeps a record of the total amount donated by each address.
- **Secure Withdrawals**: Only the owner of the contract can withdraw the funds, preventing unauthorized access.
- **Event-Driven Logging**: All significant actions, such as donations and withdrawals, emit events that can be tracked.
- **Full Transparency**: The contract's balance and transaction history are public on the Ethereum blockchain.

## 🔧 How It Works

The contract follows a simple logic:
1.  **Deployment**: The contract is deployed to the Ethereum blockchain. The address that deploys the contract becomes the `owner`.
2.  **Donation**: Anyone can call the `donate()` function and send ETH. The amount is added to the contract's balance, and the donor's total contribution is updated.
3.  **Withdrawal**: The `owner` can call the `withdraw()` function at any time to transfer the entire balance of the contract to their own wallet.

## � Contract API

### State Variables

- `owner`: `address payable` - The address of the contract owner, set during deployment.
- `donations`: `mapping(address => uint256)` - A mapping that stores the total amount donated by each address.
- `totalDonations`: `uint256` - The total amount of ETH ever donated to the contract.

### Functions

#### `donate()`
- **Visibility**: `external payable`
- **Description**: Allows anyone to donate ETH to the contract. The value sent with the transaction is registered as a donation.
- **Requirements**: The donation amount must be greater than 0.
- **Emits**: `Donated` event.

#### `withdraw()`
- **Visibility**: `external`
- **Description**: Allows the owner to withdraw the entire balance of the contract.
- **Requirements**: 
  - Must be called by the `owner`.
  - The contract balance must be greater than 0.
- **Emits**: `Withdrawn` event.

#### `getBalance()`
- **Visibility**: `external view`
- **Description**: Returns the current ETH balance of the contract.
- **Returns**: `uint256` - The current balance in Wei.

### Events

- `Donated(address indexed donor, uint256 amount)`: Emitted when a donation is successfully made.
- `Withdrawn(uint256 amount)`: Emitted when the owner successfully withdraws the funds.

## 🚀 Getting Started

This section guides you through setting up the project for local development using Hardhat.

### Prerequisites
- [Node.js](https://nodejs.org/en/) (v16 or later)
- [npm](https://www.npmjs.com/)
- An Ethereum wallet like [MetaMask](https://metamask.io/).

### Installation & Setup

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/GangserX/Simple-Donation-Contract.git
    cd Simple-Donation-Contract
    ```

2.  **Install Hardhat and dependencies:**
    ```bash
    npm init -y
    npm install --save-dev hardhat @nomiclabs/hardhat-waffle ethereum-waffle chai @nomiclabs/hardhat-ethers ethers
    ```

3.  **Initialize Hardhat project:**
    ```bash
    npx hardhat
    ```
    Select `Create a basic sample project` and agree to the defaults. This will create the necessary folder structure.

4.  **Move the contract:**
    Place the `smart-donation.sol` file inside the `contracts/` directory.

### Compiling

To compile the smart contract, run:
```bash
npx hardhat compile
```

### Testing

You can write tests for this contract in the `test/` directory. Create a file like `test/Donation-test.js` and use Chai and Waffle for assertions.

Example test structure:
```javascript
const { expect } = require("chai");

describe("DonationContract", function () {
  it("Should allow donations and owner withdrawal", async function () {
    // Test logic here
  });
});
```

Run tests with:
```bash
npx hardhat test
```

### Deployment

1.  **Create a deployment script:**
    Create a file in the `scripts/` directory (e.g., `deploy.js`):
    ```javascript
    async function main() {
      const DonationContract = await ethers.getContractFactory("smart-donation");
      const donationContract = await DonationContract.deploy();
      await donationContract.deployed();
      console.log("DonationContract deployed to:", donationContract.address);
    }

    main().catch((error) => {
      console.error(error);
      process.exitCode = 1;
    });
    ```

2.  **Deploy to a local network:**
    ```bash
    npx hardhat run scripts/deploy.js --network localhost
    ```

## 💡 Usage Examples

Here’s how you can interact with the contract using `Web3.js` or `Ethers.js`.

### Donating ETH (Ethers.js)
```javascript
const { ethers } = require("ethers");
const provider = new ethers.providers.Web3Provider(window.ethereum);
const signer = provider.getSigner();
const contractAddress = "YOUR_CONTRACT_ADDRESS";
const contractABI = [ /* ABI here */ ];

const donationContract = new ethers.Contract(contractAddress, contractABI, signer);

await donationContract.donate({ value: ethers.utils.parseEther("1.0") });
```

### Checking Balance (Ethers.js)
```javascript
const balance = await provider.getBalance(contractAddress);
console.log("Contract balance:", ethers.utils.formatEther(balance), "ETH");
```

### Withdrawing Funds (Owner Only, Ethers.js)
```javascript
await donationContract.withdraw();
```

## 🤝 Contributing

Contributions are welcome! If you have any ideas, suggestions, or find a bug, please open an issue or submit a pull request.

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

## 📄 License

This project is licensed under the MIT License. See the `LICENSE` file for details.


## 🔒 Security Features

- **Owner-Only Withdrawal**: Only the deployer can withdraw funds
- **Secure Transfer Method**: Uses `call()` for ETH transfers (best practice)
- **Input Validation**: Ensures donations are greater than 0
- **Event Logging**: All transactions are logged for transparency

## 📝 Events

### `Donated(address indexed donor, uint256 amount)`
Emitted when a donation is made.

### `Withdrawn(address indexed owner, uint256 amount)`
Emitted when the owner withdraws funds.

## ⚠️ Important Notes

- The contract deployer becomes the owner automatically
- There is no function to change ownership (intentional for simplicity)
- Always test on a testnet (Goerli, Sepolia) before mainnet deployment
- Ensure you have the private key for the owner address securely stored

## 🧪 Testing

Consider testing:
1. Donations from multiple addresses
2. Owner withdrawal functionality
3. Non-owner withdrawal attempts (should fail)
4. Zero-value donation attempts (should fail)
5. Balance checking after various operations

## 📜 License

This project is licensed under the MIT License.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the issues page.

## 👤 Author

Your Name/GitHub Handle

## 🌟 Show Your Support

Give a ⭐️ if this project helped you!

---

**Disclaimer**: This smart contract is provided as-is for educational purposes. Always audit your smart contracts before deploying to mainnet with real funds.
