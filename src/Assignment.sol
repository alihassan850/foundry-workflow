// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Counter {
    uint256 public number;
    error ZeroIncrement();
    function increment(uint256 by) external { if(by==0) revert ZeroIncrement(); number+=by; }
}
