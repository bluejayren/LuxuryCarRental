// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract ISDS4111Token is ERC20 {
    constructor(uint256 initialSupply) ERC20("BlueJayren", "BJR") {
        // Mint the initial supply to the deployer's address
        _mint(msg.sender, initialSupply * (10 ** decimals()));
    }
}