// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Oparetor {
    uint public a = 1;
    uint public b = 1;

    function calculateSum()public view  returns (uint256) {
        uint result = a+b;
        return result;
    }

    function calculateDiff()public  view returns (uint256){
        uint result = a-b;
        return result;
    }   

     function calculateMultiple()public  view returns (uint256){
        uint result = a*b;
        return result;
    }

     function calculateRemaining ()public  view returns (uint256){
        uint result = a/b;
        return result;
    }
    
     function calculateReminder ()public  view returns (uint256){
        uint result = a%b;
        return result;
    }
     function average(uint x,uint y,uint z)public  pure returns (uint256){
        return (x + y + z) / 3;
}
}