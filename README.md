# Blockchain Lab Assignments

**Program:** B. Tech. (Computer Engineering) Semester VI  
**Course:** Blockchain Technology (BCE26PE02)  
**Theme:** Decentralized Supply Chain Management System

This repository contains the laboratory assignments for the Blockchain Technology course. The assignments follow a consistent problem statement throughout, building a minimal viable Supply Chain Tracking application.

## Directory Structure

* **`assignment-1/`**: Smart Contract Development
  * Contains the base `SupplyChainTracker` Solidity contract and deployment instructions.
* **`assignment-2/`**: Polygon Deployment
  * Contains instructions and details for deploying the `SupplyChainTracker` contract to the Polygon Amoy testnet.
* **`assignment-3/`**: Web Interface + MetaMask
  * Contains a simple HTML/CSS/JS frontend to interact with a smart contract on the Sepolia testnet using MetaMask.
* **`assignment-4/`**: IPFS Integration
  * Contains documentation and steps for uploading supply chain documents to IPFS via the IPFS Desktop app and storing the CID on the blockchain.
* **`assignment-5/`**: DAO Smart Contract
  * Contains a basic `SimpleSupplyChainDAO` smart contract to handle decentralized decision-making (like approving a new supply chain route).

## How to use this repository

Each assignment folder contains a `README.md` file detailing the specific objectives, tools used, steps performed, and expected outcomes for that assignment. Navigate to individual folders to review the code and documentation.

## Repository guide

Semester VI blockchain lab assignments building a Solidity supply-chain tracking application with deployment, web UI and IPFS exercises.

### Get the source

```sh
git clone https://github.com/bhasker32/blockchain-supply-chain-lab.git
cd blockchain-supply-chain-lab
```

### Contents

- [assignment-1](assignment-1) directory
- [assignment-2](assignment-2) directory
- [assignment-3](assignment-3) directory
- [assignment-4](assignment-4) directory
- [assignment-5](assignment-5) directory

### Setup and use

Serve the repository locally with Python 3, then open the chosen page in a browser.

```sh
python -m http.server 8080 --bind 127.0.0.1
```

Pages include [assignment-3/index.html](http://127.0.0.1:8080/assignment-3/index.html).

### Documentation scope

This guide reflects the files and package scripts inspected on 29 November 2026. Application commands were not executed during this documentation update. Existing verification reports describe their own tested environments.
