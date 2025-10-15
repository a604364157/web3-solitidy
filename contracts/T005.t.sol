// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {BinarySearch} from './T005.sol';
import {Test} from 'forge-std/Test.sol';
import 'hardhat/console.sol';

contract T005Test is Test {
    BinarySearch bs;

    function setUp() public {
        bs = new BinarySearch();
    }

    function testBinarySearch() public view {
        uint256[] memory arr = new uint256[](100);
        for (uint256 i = 0; i < arr.length; i++) {
            arr[i] = i;
        }
        (bool b, uint256 a) = bs.binarySearch(arr, 50);
        assertEq(b, true);
        assertEq(a, 50);
        console.log('a = %s, b = %s', a, b);
    }
}
