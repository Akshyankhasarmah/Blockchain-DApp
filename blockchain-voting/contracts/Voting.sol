// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Voting {

    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    mapping(uint => mapping(uint => Candidate)) public candidates;
    mapping(uint => uint) public candidateCount;
    mapping(address => mapping(uint => bool)) public voted;

    constructor() {
        _addCandidates(1);
        _addCandidates(2);
        _addCandidates(3);
    }

    function _addCandidates(uint categoryId) internal {
        candidates[categoryId][1] = Candidate(1, "Candidate A", 0);
        candidates[categoryId][2] = Candidate(2, "Candidate B", 0);
        candidates[categoryId][3] = Candidate(3, "Candidate C", 0);
        candidates[categoryId][4] = Candidate(4, "Candidate D", 0);

        candidateCount[categoryId] = 4;
    }

    function vote(uint categoryId, uint candidateId) public {
        require(!voted[msg.sender][categoryId], "Already voted");
        require(candidateId > 0 && candidateId <= candidateCount[categoryId], "Invalid candidate");

        candidates[categoryId][candidateId].voteCount++;
        voted[msg.sender][categoryId] = true;
    }

    function getCandidate(uint categoryId, uint candidateId) public view returns (uint, string memory, uint) {
        Candidate memory c = candidates[categoryId][candidateId];
        return (c.id, c.name, c.voteCount);
    }
}