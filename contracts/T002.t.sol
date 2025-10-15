// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {T002} from './T002.sol';
import {Test} from 'forge-std/Test.sol';
import 'hardhat/console.sol';

contract T002Test is Test {
    T002 t;

    function setUp() public {
        t = new T002();
    }

    function test_reverse() public view{
        string memory a = t.reverse('abcde');
        console.log("a=%s", a);
    }

}
