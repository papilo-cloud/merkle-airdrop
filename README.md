# Merkle Airdrop (Foundry)

This project implements a **Merkle Airdrop** system using Solidity and Foundry.  
It allows efficient token distribution to multiple addresses using a **Merkle Tree**, minimizing gas costs and ensuring verifiable claims.

---

## 🚀 Features

- **Merkle Proof Verification** – Ensures users can only claim tokens once.
- **Gas Efficient** – Uses Merkle trees for batch eligibility validation.
- **Automated Scripts** – Includes Foundry scripts for deployment, interaction, and input generation.
- **Test Coverage** – Includes test cases using Foundry’s `forge test`.

---

## ⚙️ Setup Instructions

1. **Install Foundry**
   ```bash
   curl -L https://foundry.paradigm.xyz | bash
   foundryup
