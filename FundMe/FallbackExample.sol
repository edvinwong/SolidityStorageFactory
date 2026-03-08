// SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

contract FallbackExample {
    uint256 public results;

    receive() external  payable {
        results = 1;
    }

    fallback() external payable {
        results = 2;
    }
}