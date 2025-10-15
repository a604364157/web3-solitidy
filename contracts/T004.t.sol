// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {MergeSortedArray} from './T004.sol';
import {Test} from 'forge-std/Test.sol';
import 'hardhat/console.sol';

contract T004Test is Test {
    function test() public {
        MergeSortedArray msa = new MergeSortedArray();
        uint256[] memory a = new uint256[](3);
        uint256[] memory b = new uint256[](3);
        a[0] = 1;
        a[1] = 3;
        a[2] = 5;

        b[0] = 2;
        b[1] = 4;
        b[2] = 6;

        uint256[] memory c = msa.merge(a, b);
        require(c[0] == 1, 'c[0] != 1');
        for(uint256 i = 0; i<c.length;i++){
            console.log("c[%s] = %s", i, c[i]);
        }
    }
}
