// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {T003} from './T003.sol';
import {Test} from 'forge-std/Test.sol';
import 'hardhat/console.sol';

contract T003Test is Test {
    T003 t;

    function setUp() public {
        t = new T003();
    }

    function test_uinToRoman() public view {
        string memory a = t.uinToRoman(1994);
        console.log('a=%s', a);
    }

    function test_romanToUin() public view {
        uint256 b = t.romanToUin('MCMXCIV');
        console.log('b=%s', b);
    }
}
