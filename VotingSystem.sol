// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleVoting {

    // Public variables - These WILL show buttons
    uint public candidate1Votes;
    uint public candidate2Votes;
    bool public isVotingOpen;

    // Private variables - These will NOT show buttons
    address private owner;
    mapping(address => bool) private hasVoted;

    // Constructor runs once when contract is deployed
    constructor() {
        owner = msg.sender; // Set the deployer as owner
        isVotingOpen = true; // Voting is On by default
    }

    // Modifier to ensure only the Owner can call a function
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can do this");
        _;
    }

    // Function to vote for a candidate (1 or 2)
    function vote(uint _candidateId) public {
        // Check if voting is Open
        require(isVotingOpen == true, "Voting is closed");

        // Check if the sender has already voted
        // We can still use 'hasVoted' inside the code even if it is private
        require(hasVoted[msg.sender] == false, "You already voted");

        // Check if candidate ID is valid (only 1 or 2 allowed)
        require(_candidateId == 1 || _candidateId == 2, "Invalid Candidate ID");

        // Mark this wallet as voted
        hasVoted[msg.sender] = true;

        // Increase the vote count based on ID
        if (_candidateId == 1) {
            candidate1Votes++;
        } else {
            candidate2Votes++;
        }
    }

    // Function to change voting status (Only Owner can call this)
    function setVotingStatus(bool _status) public onlyOwner {
        isVotingOpen = _status;
    }
}