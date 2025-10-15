// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Voting} from './T001.sol';
import {Test} from 'forge-std/Test.sol';
import 'hardhat/console.sol';

contract T001Test is Test {
    Voting voting;

    function setUp() public {
        voting = new Voting();
        voting.vote('zhangsan');
        voting.vote('zhangsan');
        voting.vote('zhangsan');
        voting.vote('lisi');
        voting.vote('lisi');
        voting.vote('wangwu');
        voting.vote('wangwu');
        voting.vote('wangwu');
        voting.vote('lisi');
        voting.vote('zhangsan');
    }

    function test_vote() public view{
        require(voting.getVotes('zhangsan') == 4);
        require(voting.getVotes('lisi') == 3);
        require(voting.getVotes('wangwu') == 3);
        console.log('zhangsan: %s', voting.getVotes('zhangsan'));
        console.log('lisi: %s', voting.getVotes('lisi'));
        console.log('wangwu: %s', voting.getVotes('wangwu'));
    }

    function test_getCandidates() public view{
        require(voting.getCandidates().length == 3);
        for (uint i; i < voting.getCandidates().length; i++) {
            console.log('candidate: %s', voting.getCandidates()[i]);
        }
    }

    function test_resetVotes() public {
        voting.resetVotes();
        require(voting.getVotes('zhangsan') == 0);
        require(voting.getVotes('lisi') == 0);
        require(voting.getVotes('wangwu') == 0);
    }
}
