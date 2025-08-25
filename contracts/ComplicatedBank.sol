// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract ComplicatedBank {
    mapping(address=>uint256) balances;
    address[] accounts;
    uint public  rate = 3;
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner(){
        require(msg.sender == owner, "Only owner can call this");
        _;
    }
     function calculateInterest(address _borrower) external view returns (uint256){
        uint256 interest = balances[_borrower]*rate /100;
        return interest;
     }

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    //function getBalance() public view returns (uint256) {
    //return balances[msg.sender];
    // } 

    function getSystemBalance() public view returns(uint256){
        return address(this).balance;
    }
    
    function withdraw(uint amount) public {
        require(balances[msg.sender]>= amount, "Insuffient money to withdraw!!!");

        balances[msg.sender] -= amount;

        (bool success, )=msg.sender.call{value: amount}("");

        require(success, "Withdraw failed!!");
        
    }
}