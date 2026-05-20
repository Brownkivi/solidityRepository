// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.19;

abstract contract Animal {
    string public species;
    
    constructor(string memory _species) {
        species = _species;
    }

    function makeSound() public virtual returns (string memory);

    function eat() public pure returns (string memory){
        return  "eating ...";
    }
    function sleep() public pure returns (string memory){
        return "sleep";
    }

}


contract Dog is Animal{
    constructor() Animal("Dog") { }
    
    function makeSound() public pure override returns (string memory) {
        return "Woof! Woof!";
    }
}