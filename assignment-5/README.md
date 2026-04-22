# Assignment 5: Decentralized Autonomous Organization (DAO)

## Objective
The objective of this assignment is to set up a basic DAO framework using a smart contract. This contract will allow supply chain members to create proposals (e.g., approving a new vendor) and vote on them in a decentralized manner.

## Tools and Technologies Used
* Solidity
* Remix IDE
* MetaMask Wallet
* Ethereum Sepolia Testnet

## Contract Purpose
The `SimpleSupplyChainDAO` contract demonstrates how decentralized decision-making works. It includes basic access control where a manager can add members. Only authorized members can create new proposals and vote on existing proposals. 

## Functions and Logic

### State Variables
- **`manager` (address, public)**: The address that deployed the contract and has the right to add new members.
- **`members` (mapping)**: A list tracking which addresses are authorized DAO members.
- **`proposals` (Array of Proposal struct)**: Stores all created proposals.

### Functions

#### 1. `addMember(address _member)`
- **Visibility**: `public`
- **Description**: Allows the manager to add a new address to the `members` list.

#### 2. `createProposal(string memory _description)`
- **Visibility**: `public`
- **Description**: Allows an authorized member to create a new proposal with a description. It adds a new Proposal struct to the `proposals` array.

#### 3. `vote(uint _proposalIndex)`
- **Visibility**: `public`
- **Description**: Allows an authorized member to cast a vote on a specific proposal by passing its index. It increments the `voteCount` by 1.

#### 4. `getProposal(uint _proposalIndex)`
- **Visibility**: `public`
- **Type**: View function
- **Description**: Returns the description and current vote count for a specific proposal.

## Deployment Details

Network Used:
Ethereum Sepolia Testnet

Contract Address: 0x0000000000000000000000000000000000000000

## Steps Performed
1. Compiled the `contract.sol` in Remix IDE.
2. Deployed to the Sepolia Testnet using MetaMask.
3. Called `addMember` to add another test account.
4. Called `createProposal` to propose "Approve new shipping route".
5. Switched accounts in MetaMask and called `vote` on the proposal.
6. Called `getProposal` to verify the vote count was updated.

## Output Screenshots Included
The following screenshots are included in the images folder:
* Contract deployment confirmation
* Successful execution of `createProposal` transaction
* Successful execution of `vote` transaction
* Result from `getProposal` view function
