// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";
contract AddressWhiteNote {
    using EnumerableSet for EnumerableSet.AddressSet;

    // 定义一个地址集合
    EnumerableSet.AddressSet  _addressSet;


    function testApi() public {
        _addressSet.add(msg.sender);
        _addressSet.remove(msg.sender);
        _addressSet.contains(msg.sender);
    }

}