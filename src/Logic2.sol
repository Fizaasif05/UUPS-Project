// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./Logic.sol";

contract Logic2 is Logic {

    function decrement() public {
        num -= 1;
    }

    function increment() public override {
        num += 10;
    }
}