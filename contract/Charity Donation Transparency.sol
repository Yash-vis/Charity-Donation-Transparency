
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Project {
    address public owner;

    struct Donation {
        address donor;
        uint256 amount;
        uint256 timestamp;
    }

    Donation[] public donations;
    mapping(address => uint256) public totalDonatedBy;

    event Donated(address indexed donor, uint256 amount);
    event Withdrawn(address indexed owner, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    // 1. Donate to the charity project
    function donate() external payable {
        require(msg.value > 0, "Donation must be greater than 0");

        donations.push(Donation({
            donor: msg.sender,
            amount: msg.value,
            timestamp: block.timestamp
        }));
        
        totalDonatedBy[msg.sender] += msg.value;
        emit Donated(msg.sender, msg.value);
    }

    // 2. Get number of donations (public array has index getter only)
    function getDonationCount() external view returns (uint256) {
        return donations.length;
    }

    // 3. Owner withdraws funds
    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "Only owner can withdraw");
        require(address(this).balance >= amount, "Insufficient balance");

        payable(owner).transfer(amount);
        emit Withdrawn(owner, amount);
    }
}
