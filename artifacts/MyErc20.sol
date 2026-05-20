// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyERC20  {
    // 1. 代币基本信息
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;

    // 2. 状态变量
    mapping(address => uint256) public balanceOf;
    //授权映射
    mapping(address => mapping(address => uint256)) public allowance;
    
    // 3. 所有者（用于权限控制）
    address public owner;
    
    // 4. 事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    
    // 5. 修饰符
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }
    
    // 6. 构造函数
    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply
    ) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        totalSupply = _initialSupply * 10**_decimals;
        owner = msg.sender;
        balanceOf[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }


    //transfer
    function transfer(address to, uint256 amount) public returns (bool){
        // 1. 检查接收地址
         require(to != address(0), "Cannot transfer to zero address");
    
    // 2. 检查余额
         require(balanceOf[msg.sender] >= amount, "Insufficient balance");
         balanceOf[msg.sender] -= amount;
         balanceOf[to] += amount;
         emit Transfer(msg.sender, to, amount);
         return true;
    }
    //approve函数
    function approve(address spender, uint256 amount) public returns (bool){
         require(spender != address(0), "Cannot approve zero address");
         allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }


   function balanceof(address account) public view returns (uint256) {
        return balanceOf[account];
    }

    function getAllowance(address _owner, address _spender) 
        public view returns (uint256) 
    {
        return allowance[_owner][_spender];
    }

    //授权额度的转账函数
    function transferFrom(address from, address to, uint256 amount) public returns (bool){
        require(from != address(0), "From zero");
        require(to != address(0), "To zero");
        require(balanceOf[from] >= amount, "Insufficient balance");
        require(allowance[from][msg.sender] >= amount, "Insufficient allowance");
        balanceOf[from] -=amount;
        balanceOf[to] += amount;
        allowance[from][to] -=amount;
        return true;
    }




    
    //代币铸造
    function mint(address to,uint256 amount) public onlyOwner{
        require(to != address(0),"cant mint to zero address");
        totalSupply += amount;
        balanceOf[to] +=amount;
        emit Transfer(address(0), to, amount);
    }

     //代币销毁
    function burn(uint256 amount) public {
        require(amount <= balanceOf[msg.sender], "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        totalSupply -= amount;
        emit Transfer(msg.sender, address(0), amount);
    }


}