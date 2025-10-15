// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
 * 整数转罗马数字
 * 罗马数字转整数
 */
contract T003 {
    function uinToRoman(uint256 _num) public pure returns (string memory) {
        string[13] memory symbols = ['M', 'CM', 'D', 'CD', 'C', 'XC', 'L', 'XL', 'X', 'IX', 'V', 'IV', 'I'];
        uint16[13] memory values = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
        string memory res = '';
        for (uint i = 0; i < values.length; i++) {
            while (_num >= values[i]) {
                _num -= values[i];
                res = string(abi.encodePacked(res, symbols[i]));
            }
        }
        return res;
    }

    function romanToUin(string memory _roman) public pure returns (uint256) {
        bytes memory roman = bytes(_roman);
        uint256 res = 0;
        uint256 i = 0;

        while (i < roman.length) {
            uint256 v1 = romanCharValue(roman[i]);
            if (i + 1 < roman.length) {
                uint256 v2 = romanCharValue(roman[i + 1]);
                if (v1 < v2) {
                    res += v2 - v1;
                    i += 2;
                    continue;
                }
            }
            res += v1;
            i++;
        }
        return res;
    }

    function romanCharValue(bytes1 c) internal pure returns (uint256) {
        if (c == 'I') return 1;
        if (c == 'V') return 5;
        if (c == 'X') return 10;
        if (c == 'L') return 50;
        if (c == 'C') return 100;
        if (c == 'D') return 500;
        if (c == 'M') return 1000;
        revert('Invalid Roman numeral character');
    }
}
