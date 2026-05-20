// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract MyToken is ERC20,Ownable,ERC20Burnable {
    
    // ✅ 构造函数：给 ERC20 和 Ownable 传参数
    constructor() ERC20("MyToken", "MTK") Ownable(msg.sender) {
        // 初始发行 100万 代币（18位小数）
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    // 重写这两个函数（必须）
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    function burn(uint256 amount) public override onlyOwner {
        _burn(msg.sender, amount);
    }
}