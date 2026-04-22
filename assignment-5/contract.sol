// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleSupplyChainDAO {
    
    struct Proposal {
        string description;
        uint voteCount;
    }

    address public manager;
    mapping(address => bool) public members;
    Proposal[] public proposals;

    constructor() {
        manager = msg.sender;
        members[msg.sender] = true;
    }

    function addMember(address _member) public {
        require(msg.sender == manager, "Only manager can add members");
        members[_member] = true;
    }

    function createProposal(string memory _description) public {
        require(members[msg.sender], "Only members can create proposals");
        proposals.push(Proposal({
            description: _description,
            voteCount: 0
        }));
    }

    function vote(uint _proposalIndex) public {
        require(members[msg.sender], "Only members can vote");
        require(_proposalIndex < proposals.length, "Invalid proposal");
        
        proposals[_proposalIndex].voteCount += 1;
    }

    function getProposal(uint _proposalIndex) public view returns (string memory, uint) {
        require(_proposalIndex < proposals.length, "Invalid proposal");
        Proposal memory p = proposals[_proposalIndex];
        return (p.description, p.voteCount);
    }
}
