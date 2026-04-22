# Assignment 1: SupplyChainTracker Contract

## Contract Purpose

The `SupplyChainTracker` contract is a basic Solidity smart contract designed to demonstrate fundamental blockchain concepts for a decentralized supply chain. It provides a simple mechanism to store and update a product's name and its current location on the blockchain. This serves as an introductory example for understanding how supply chain data is managed in state variables.

## Functions and Logic

### State Variables

**`productName` (string, public)**
- Stores the name of the product being tracked.
- Public visibility allows external access to read the value.

**`currentLocation` (string, public)**
- Stores the current physical location or status of the product.
- Public visibility allows external access to read the value.

### Functions

#### 1. `updateProduct(string memory _productName, string memory _location)`
- **Visibility**: `public`
- **Type**: State-changing function
- **Parameters**: 
  - `_productName` - The name of the product.
  - `_location` - The new location of the product.
- **Description**: Updates the `productName` and `currentLocation` state variables with the provided values. This is a write operation that modifies the blockchain state and costs gas to execute.

#### 2. `getProductDetails()`
- **Visibility**: `public`
- **Type**: View function
- **Returns**: `string, string` - The current product name and location.
- **Description**: Retrieves and returns the current values stored in the state variables. This is a read-only operation that does not modify the blockchain state and does not cost gas to execute.

## Usage Example

```solidity
// Update the product location
updateProduct("Laptop", "Mumbai Warehouse");

// Get the details
(string name, string loc) = getProductDetails(); // Returns "Laptop", "Mumbai Warehouse"
```

## Key Concepts Demonstrated

- **State Variables**: Persistent data storage on the blockchain
- **Public Functions**: Functions accessible from outside the contract
- **View Functions**: Read-only functions that don't consume gas
- **Write Operations**: Functions that modify contract state
