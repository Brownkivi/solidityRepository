// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts@4.9.3/utils/Strings.sol";

contract StringLibTest {

    using Strings for string;
    function testEqual(string memory A,string  memory B) public pure  returns(bool) {
        return Strings.equal(A,B);

    }
    function testConcat(string memory a,string memory b) public pure returns(string memory) {
        string memory res =string.concat(a,b);
    
        
        return res;
    }

}