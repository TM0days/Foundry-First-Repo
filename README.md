# 🚀 FundMe — Foundry Project

A simple decentralized crowdfunding contract built using **Solidity**, **Foundry**, and **Chainlink Price Feeds**.  
This project is part of my journey into learning smart contract development with Foundry.

---

## 📌 Overview

FundMe is a basic funding smart contract where:

- Users can **send ETH** to the contract.
- The contract owner can **withdraw** all funds.
- The contract uses **Chainlink Price Feeds** to enforce a **minimum USD value** for deposits.
- Fully tested using **Foundry (forge)**.
- Includes deployment and interaction scripts with **foundry-devops**.

This project is inspired by the standard FundMe contract used in Web3 learning tracks.

---

## 🛠 Tech Stack

- **Solidity (0.8.18)**
- **Foundry** (forge / cast / anvil)
- **Chainlink Price Feeds**
- **foundry-devops** for automated deployment lookup
- **GitHub Actions** CI (optional)

---

## 📂 Project Structure

├── src/
│ └── FundMe.sol
├── script/
│ ├── DeployFundMe.s.sol
│ └── FundFundMe.s.sol
├── test/
│ └── FundMeTest.t.sol
└── foundry.toml




### What each part does:

- **FundMe.sol** — main funding smart contract  
- **DeployFundMe.s.sol** — script to deploy the contract  
- **FundFundMe.s.sol** — script to fund the contract after deployment  
- **FundMeTest.t.sol** — unit tests for pricing, funding, and withdrawal  

---

## 🧪 Running Tests

```bash
forge test
To see gas reports:


forge test --gas-report
🏗 Deployment
Deploy locally (Anvil)
Start local blockchain:



anvil
Deploy:



forge script script/DeployFundMe.s.sol --rpc-url http://localhost:8545 --broadcast
Deploy on Sepolia (example)


forge script script/DeployFundMe.s.sol \
    --rpc-url $SEPOLIA_RPC_URL \
    --broadcast \
    --private-key $PRIVATE_KEY
💰 Interact With the Contract
Fund it


forge script script/FundFundMe.s.sol \
    --rpc-url $RPC_URL \
    --broadcast \
    --private-key $PRIVATE_KEY
Withdraw

Copy code
cast send <contract_address> "withdraw()" --private-key $PRIVATE_KEY --rpc-url $RPC_URL
🧠 Why This Project?
This project helped me learn:

Using Foundry effectively

Writing advanced Solidity tests

Using interfaces + mocks

Gas reporting and optimization

Deployment scripting

Integrating Chainlink oracles

Working with custom networks (Sepolia, local Anvil)

📎 Future Improvements
Add events for fund/withdraw

Create a frontend with Next.js + Wagmi

Add multiple funding tiers

Add refund logic

🙌 Acknowledgements
Special thanks to:

Patrick Collins for the Web3 course structure

Chainlink for price feed oracles

The Foundry team for amazing developer tools


If you want a **more professional**, **shorter**, or **more advanced** version — just tell me