// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StateMachine {
    enum state{
        Fundraising, Success, Failed, PaidOut}

    mapping ( address => state ) public user;    

    modifier onlySuccess() {
        require(user[msg.sender] == state.Success,"invalid state");
        _;
    }

    
}