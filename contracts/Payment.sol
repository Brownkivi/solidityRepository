// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentContract {
    address public owner;
    bool public paused = false;
    mapping(address => uint256) public balances;
    uint256 public constant MIN_DEPOSIT = 0.01 ether;

    event Deposit(
        address indexed user,
        uint indexed value
    );

     constructor() {
        owner = msg.sender;
    }
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }
    
    modifier whenNotPaused() {
        require(!paused, "Contract is paused");
        _;
    }
    
    modifier whenPaused() {
        require(paused, "Contract is not paused");
        _;
    }
    
    modifier minValue(uint256 minAmount) {
        require(msg.value >= minAmount, "Insufficient value");
        _;
    }

    function deposit() public payable whenNotPaused minValue(MIN_DEPOSIT){
        balances[msg.sender]+=msg.value;
        emit Deposit(msg.sender, msg.value);
    }
    function withdraw(uint256 value) public whenPaused{
        require(balances[msg.sender]>= value,"invalid value");
        balances[msg.sender]-=value;
        payable(msg.sender).call{value:value};
    }

    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
    
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    receive() external payable { 
        deposit();
    }
}