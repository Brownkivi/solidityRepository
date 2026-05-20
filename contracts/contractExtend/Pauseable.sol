// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Pauseable {
    bool public paused;
    event Paused(address account);
    event Unpaused(address account);
    
    modifier whenNotPaused() {
        require(!paused, "Contract is paused");
        _;
    }
    
    modifier whenPaused() {
        require(paused, "Contract is not paused");
        _;
    }
    
    function _pause() internal whenNotPaused {
        paused = true;
        emit Paused(msg.sender);
    }
    
    function _unpause() internal whenPaused {
        paused = false;
        emit Unpaused(msg.sender);
    }
}