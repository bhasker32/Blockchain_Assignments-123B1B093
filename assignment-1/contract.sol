// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SupplyChainTracker {

    string public productName;
    string public currentLocation;

    function updateProduct(string memory _productName, string memory _location) public {
        productName = _productName;
        currentLocation = _location;
    }

    function getProductDetails() public view returns(string memory, string memory) {
        return (productName, currentLocation);
    }
}
