// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/**
创建一个名为Voting的合约，包含以下功能：
一个mapping来存储候选人的得票数
一个vote函数，允许用户投票给某个候选人
一个getVotes函数，返回某个候选人的得票数
一个resetVotes函数，重置所有候选人的得票数
 */
contract Voting {
    // 候选人
    mapping(string => uint) private votes;
    // 候选人列表
    string[] private candidates;

    // 投票
    function vote(string memory candidate) public {
        if (votes[candidate] == 0) {
            candidates.push(candidate);
        }
        votes[candidate] += 1;
    }

    // 获取候选人票数
    function getVotes(string memory candidate) public view returns (uint) {
        return votes[candidate];
    }

    // 获取候选人列表
    function getCandidates() public view returns (string[] memory) {
        return candidates;
    }

    address private owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, 'Only owner can call this function');
        _;
    }

    function resetVotes() public onlyOwner {
        for (uint i = 0; i < candidates.length; i++) {
            votes[candidates[i]] = 0;
        }
    }
}
