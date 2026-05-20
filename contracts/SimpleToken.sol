// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleToken {
    // 状态变量
    string public name = "My Token";
    string public symbol = "MTK";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    
    address public owner;

    mapping (address=>uint256) public balanceOf;

    event Transfer(
        address indexed  from,
        address indexed  to,
        uint256 indexed value

    );

    constructor(uint256 _initialSupply) {
        owner = msg.sender;
        totalSupply= _initialSupply * 10 ** uint256(decimals);
        balanceOf[address(this)] = totalSupply;
    }
               

    function transfer(address to , uint256 value) public returns(bool){
        require(to != address(0), "Invalid address");
        require(balanceOf[msg.sender]>= value,"Insufficient balance");
        balanceOf[msg.sender] -=value;
        balanceOf[to] += value;
        emit Transfer(msg.sender,to,value);
        return true;
    }

    
    function getBalance(address _owner) public view returns(uint256){
        require(owner != address(0),"invalid address");
        return balanceOf[_owner];
    }

    // 铸造代币（仅owner）
    function mint(address _to, uint256 _amount) public {
        require(msg.sender == owner, "Only owner can mint");
        require(_to != address(0), "Cannot mint to zero address");
        
        totalSupply += _amount;
        balanceOf[address(this)] += _amount;
        
        emit Transfer(address(0), _to, _amount);
    }



}