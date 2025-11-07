// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

/**
 * @title LuxuryCarRental
 * @dev Smart contract for renting a luxury vehicle at a fixed daily rate of 1 ether.
 */
contract LuxuryCarRental {

    // ------------------------------------
    // STATE VARIABLES
    // ------------------------------------
    address payable public owner;
    string public carModel;
    uint public ratePerDay;       // always 1 ether
    bool public available;

    // ------------------------------------
    // EVENTS
    // ------------------------------------
    event Log(address indexed sender, string message);
    event OwnershipTransferred(address indexed oldOwner, address indexed newOwner);

    // ------------------------------------
    // CONSTRUCTOR
    // ------------------------------------
    constructor(string memory _carModel) {
        owner = payable(msg.sender);
        carModel = _carModel;
        ratePerDay = 1 ether;   // ✅ Set rate per day to 1 ether
        available = true;
    }

    // ------------------------------------
    // MODIFIERS
    // ------------------------------------
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function.");
        _;
    }

    modifier carAvailable() {
        require(available, "Car is not available.");
        _;
    }

    // ------------------------------------
    // PUBLIC FUNCTIONS
    // ------------------------------------

    function rentCar(uint numDays)
        public
        payable
        carAvailable
    {
        uint requiredAmount = ratePerDay * numDays;
        require(msg.value >= requiredAmount, "Insufficient payment.");

        (bool sent, ) = owner.call{value: msg.value}("");
        require(sent, "Payment transfer failed.");

        available = false;

        emit Log(msg.sender, "Luxury car rented successfully.");
    }

    function makeCarAvailable() public onlyOwner {
        available = true;
        emit Log(msg.sender, "Car is now available for rental.");
    }

    function updateRate(uint newRate) public onlyOwner {
        ratePerDay = newRate;
        emit Log(msg.sender, "Rental rate updated.");
    }

    function calculateCost(uint numDays) public view returns (uint) {
        return ratePerDay * numDays;
    }

    // ------------------------------------
    // OWNERSHIP TRANSFER
    // ------------------------------------
    function transferOwnership(address payable newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid new owner address.");

        address oldOwner = owner;
        owner = newOwner;

        emit OwnershipTransferred(oldOwner, newOwner);
    }
}
