// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract complicatedBank {
    mapping(address => uint256) public balances;
    address[] accounts;
    uint public rate = 3;
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function getSystemBalance() public view returns (uint256) {
        return address(this).balance;
    }   

    modifier onlyOwner {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function deposit() public payable {
        require(msg.value > 0, "Deposit must be greater than 0");
        if (balances[msg.sender] == 0) {
            accounts.push(msg.sender);
        }
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance to withdraw");
        balances[msg.sender] -= amount;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Withdraw failed!");
    }

    function calculateInterest(address account) public view returns (uint256) {
        uint256 interest = (balances[account] * rate) / 100;
        return interest;
    }

    function totalInterestPerYear() public returns (uint256) {
        uint256 total = 0;
        for (uint256 i = 0; i < accounts.length; i++) {
            address account = accounts[i];
            uint256 interest = (balances[account] * rate) / 100;
            balances[account] += interest;
            total += interest;
        }
        return total;
    }
}