// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * @title 反转字符串
 * solidity中只能先转bytes，再循环组装
 */
contract T002 {
    function reverse(string memory _str) public pure returns (string memory) {
        bytes memory strBytes = bytes(_str);
        bytes memory reversed = new bytes(strBytes.length);
        for (uint256 i = 0; i < strBytes.length; i++) {
            reversed[strBytes.length - i - 1] = strBytes[i];
        }
        return string(reversed);
    }
}