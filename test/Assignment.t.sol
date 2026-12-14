// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testIncrement() public { Counter c=new Counter(); c.increment(7); assertEq(c.number(),7); }
    function testZeroReverts() public { Counter c=new Counter(); vm.expectRevert(Counter.ZeroIncrement.selector); c.increment(0); }
    function testFuzzIncrement(uint128 n) public { vm.assume(n>0); Counter c=new Counter(); c.increment(n); assertEq(c.number(),n); }
}
