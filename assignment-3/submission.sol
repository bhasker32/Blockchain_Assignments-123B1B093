// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SupplyChainSubmission {

    string public productName;
    string public currentLocation;
    string public cid;
    address public submittedBy;

    event ProductUpdated(
        string productName,
        string location,
        string cid,
        address wallet
    );

    function updateProduct(
        string memory _productName,
        string memory _location,
        string memory _cid
    ) public {

        productName = _productName;
        currentLocation = _location;
        cid = _cid;
        submittedBy = msg.sender;

        emit ProductUpdated(
            _productName,
            _location,
            _cid,
            msg.sender
        );
    }

    function getProduct()
        public
        view
        returns(
            string memory,
            string memory,
            string memory,
            address
        )
    {
        return (
            productName,
            currentLocation,
            cid,
            submittedBy
        );
    }
}
