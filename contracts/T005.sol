// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/*
在一个有序数组中查找目标值，并采用2分查找
*/
contract BinarySearch {
    function binarySearch(uint256[] memory arr, uint256 target) public pure returns (bool, uint256) {
        uint256 left = 0;
        if (arr.length == 0) {
            return (false, 0);
        }
        uint256 right = arr.length - 1;
        while (left <= right) {
            uint256 mid = left + (right - left) / 2;
            if (arr[mid] == target) {
                return (true, mid);
            } else if (arr[mid] < target) {
                left = mid + 1;
            } else {
                right = mid - 1;
            }
        }
        return (false, 0);
    }
}
