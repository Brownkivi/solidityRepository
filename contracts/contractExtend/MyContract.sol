// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./Ownable.sol";
import "./Pauseable.sol";

contract MyContract is Ownalbe, Pauseable {
    uint256 public value;
    
    function setValue(uint256 _value) public onlyOwner whenNotPaused {
        value = _value;
    }
    
    function pause() public onlyOwner {
        _pause();
    }
    
    function unpause() public onlyOwner {
        _unpause();
    }
}