// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Voting {
    enum Vote{
        Yes,
        No,
        Abstain
    }
    event Voted(address indexed voter,Vote vote);
    mapping ( address => Vote ) public votes;
    mapping (address => bool) public hasVoted;
    uint public yesCount;
    uint public noCount;
    uint public abstainCount;

    function vote (Vote _vote)  public  {
        require(!hasVoted[msg.sender], "You have already voted");  

        votes[msg.sender] = _vote;

        hasVoted[msg.sender] = true;

        if(Vote.Yes == _vote){
            yesCount++;
        }else if(Vote.No == _vote){
            noCount++;
        }else{
            abstainCount++;
        }
        emit Voted(msg.sender, _vote);
    }


    function getCount () public view returns (uint , uint, uint) {
        return (yesCount, noCount, abstainCount);
    }



    function getMyVote() public view returns (Vote) {
        require(hasVoted[msg.sender], "You haven't voted");
        return votes[msg.sender];
    }
    
    function getTotalVotes() public view returns (uint) {
        return yesCount + noCount + abstainCount;
    }

    

}