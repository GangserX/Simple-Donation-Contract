// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title Simple Donation Smart Contract
/// @author ...
/// @notice This contract allows anyone to donate Ether and only the owner can withdraw
contract Donation {
    // Address of the contract deployer (owner)
    address public owner;

    // Mapping to keep track of how much each address has donated
    mapping(address => uint256) public donations;

    // Total amount donated to this contract
    uint256 public totalDonations;

    // Events for logging
    event Donated(address indexed donor, uint256 amount);
    event Withdrawn(address indexed owner, uint256 amount);

    // Constructor runs once — sets the deployer as owner
    constructor() {
        owner = msg.sender;  // msg.sender is the address deploying the contract
    }

    /// @notice Function to donate Ether to the contract
    function donate() external payable {
        require(msg.value > 0, "Donation must be greater than 0");

        // Update state variables
        donations[msg.sender] += msg.value;
        totalDonations += msg.value;

        // Emit event for blockchain log
        emit Donated(msg.sender, msg.value);
    }

    /// @notice Function to withdraw all Ether (only owner)
    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");

        uint256 amount = address(this).balance; // get all ETH in contract
        require(amount > 0, "No funds to withdraw");

        // Transfer funds to the owner using call (more secure than transfer)
        (bool success, ) = payable(owner).call{value: amount}("");
        require(success, "Withdrawal failed");

        emit Withdrawn(owner, amount);
    }

    /// @notice Function to get the contract balance (for transparency)
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
