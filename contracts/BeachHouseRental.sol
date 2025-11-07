// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.0 <0.9.0;

contract BeachHouseRental (

    address payable public owner;
    bool public available;
    uint public ratePerDay;

    function bookBeachHouse(uint numDays) public payable
        require(available, "Beach house not available");
        uint minOffer = ratePerDay * numDays;
        require(msg.value >= minOffer, "Not enough ether provided");

    owner.transfer(msg.value);

    available = false

)