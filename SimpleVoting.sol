// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleVoting {
    address public admin;
    bool public votingOpen;

    uint public candidate1Votes;
    uint public candidate2Votes;

    // Tracks whether a wallet address has already voted
    mapping(address => bool) public hasVoted;

    // Runs once on deployment: sets deployer as admin and starts voting as closed (or true if you prefer open)
    constructor() {
        admin = msg.sender;
        votingOpen = true;
    }

    // Bonus: Admin-controlled On/Off switch for voting
    function setVotingStatus(bool _status) external {
        require(msg.sender == admin, "Only admin can change voting status");
        votingOpen = _status;
    }

    // Cast a vote for Candidate 1 or Candidate 2
    function vote(uint candidateId) external {
        require(votingOpen, "Voting is currently closed");
        require(!hasVoted[msg.sender], "You have already voted");
        require(candidateId == 1 || candidateId == 2, "Invalid candidate ID (choose 1 or 2)");

        hasVoted[msg.sender] = true;

        if (candidateId == 1) {
            candidate1Votes += 1;
        } else {
            candidate2Votes += 1;
        }
    }

    // Returns the vote counts of both candidates
    function getVotes() external view returns (uint candidate1, uint candidate2) {
        return (candidate1Votes, candidate2Votes);
    }
}
