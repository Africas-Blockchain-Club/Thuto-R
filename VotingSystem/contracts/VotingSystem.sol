//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract VotingSystem {
    struct proposal {
        string description;
        uint256 yesVotes;
        uint256 noVotes;
        uint256 totalVotes;
    }

    struct voter {
        address voterAddress;
        bool hasVoted;
    }

    address public owner;
    proposal[] public proposals;
    mapping(address => voter) public voters;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the contract owner can call this function");
        _;
    }

    function createProposal(string memory _description) public onlyOwner {
        proposals.push(proposal(_description, 0, 0, 0));
    }

    function vote(uint256 _proposalId, bool _vote) public {
        require(!voters[msg.sender].hasVoted, "You have already voted");
        require(_proposalId < proposals.length, "Invalid proposal ID");

        if (_vote) {
            proposals[_proposalId].yesVotes++;
        } else {
            proposals[_proposalId].noVotes++;
        }

        voters[msg.sender].hasVoted = true;
    }

    function getProposal(uint256 _proposalId) public view returns (proposal memory) {
        require(_proposalId < proposals.length, "Invalid proposal ID");
        return proposals[_proposalId];
    }

    function getVoter(address _voterAddress) public view returns (voter memory) {
        return voters[_voterAddress];
    }
}