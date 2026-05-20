// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SafeArray {
    uint[] public data;
    uint public  constant MAX_SIZE = 100;

    // TODO: 实现以下功能
    
    // 1. 安全添加
    function safePush(uint value) public {
        require(data.length<MAX_SIZE,"array too long");
        data.push(value);
    }
    
    // 2. 保序删除
    function removeOrdered(uint index) public {
        require(index<data.length,"index out of bounds");
        for(uint i = index;i<data.length-1;i++){
            data[i] = data[ i+1];
        }
        data.pop();
    }
    
    // 3. 快速删除
    function removeUnordered(uint index) public {
        require(index < data.length, "Index out of bounds");
        data[index] = data[data.length - 1];
        data.pop();
    }
    
    // 4. 分批求和
    function sumRange(uint start, uint end) public view returns (uint) {
        require(start <= end && end < data.length, "Invalid range");
        uint[] memory copy = data;
        uint total = 0;
        for(uint i = start;i<=end;i++){
            total += copy[i];
        }
        return total;
    }
    
    // 5. 查找元素
    function findElement(uint value) public view returns (bool, uint) {
        uint len =data.length;
        for(uint i = 0;i<len;i++){
            if(data[i]==value){
                return (true,i);
            }
        }
        return (false,0);
    }
    
    // 6. 获取所有元素
    function getAll() public view returns (uint[] memory) {
        
        return data;
    }
}