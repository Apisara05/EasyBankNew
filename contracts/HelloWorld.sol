// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract EasyBank{
    mapping(address=>uint256) balances;

   // แก้ไข state (เพิ่ม 1) ทุกครั้งที่เรียก
function getBalance() public returns (uint256) {
    balances[msg.sender] += 1;
    return balances[msg.sender];
    }
}