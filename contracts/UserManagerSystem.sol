// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UserManagementSystem {
    // TODO: 定义User结构体
    struct User {
        string name;
        string email;
        uint256 balance;
        uint256 registeredAt;
        bool exists;
        // name, email, balance, registeredAt, exists
    }
    
    // TODO: 定义数据存储
    mapping(address => User) public users;
    address[] public userAddresses;
    uint256 public userCount;
    uint256 public constant MAX_USERS = 1000;
    //注册事件
    event Register(
        address indexed user,
        string name
    );
    //更新事件
    event Update(
        address indexed user,
        uint indexed time
    );
    event Deposit(
        address indexed user,
        uint indexed value
    );

    // TODO: 实现注册功能
    function register(string memory name, string memory email) public returns(bool flag){
        // 检查是否已注册
        require(!users[msg.sender].exists, "User already registered");
        require(userCount < MAX_USERS, "Maximum user limit reached");
        users[msg.sender] = User({
             name:name,
             email:email,
             balance:0,
             registeredAt:block.timestamp,
             exists:true
        });
        userAddresses.push(msg.sender);
        userCount++;
        emit Register(msg.sender, name);
        return true;
    }
    
    // TODO: 实现其他功能...

    //实现更新个人资料
    function update(string memory name, string memory email) public returns (bool){
        require(users[msg.sender].exists,"user not exist");
        users[msg.sender].name = name;
        users[msg.sender].email = email;
        emit Update(msg.sender, block.timestamp);
        return true;
    }
    //查询用户信息
    function getUser(address _user) public view returns (User memory u){
        require(users[_user].exists,"user not exist");
        return users[_user];
    }
    //获取所有用户
    function getAllUser() public view returns (address[] memory){
        return userAddresses;
    }

    //分批获取用户
    function getUserByRange(uint256 start, uint256 end) public view returns (address[] memory){
        require(start <= end, "Invalid range");
        require(end <= userAddresses.length, "Invalid range");
        address[] memory result = new address[](end - start);
        for (uint256 i = start; i < end; i++) {
            result[i - start] = userAddresses[i];
        }
        return result;
    }
    //存款功能
    function deposit() public payable {
        require(users[msg.sender].exists,"user not exist");
        require(msg.value>0,"invalid ETH");
        users[msg.sender].balance +=msg.value;
        emit Deposit(msg.sender,msg.value);
    }

}