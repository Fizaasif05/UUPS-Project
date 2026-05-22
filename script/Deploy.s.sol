// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";

import "../src/Logic.sol";
import "../src/MyProxy.sol";

contract Deploy is Script {

    function run() external {

        vm.startBroadcast();

        // 1. Deploy Logic
        Logic logic = new Logic();

        // 2. initialize() calldata
        bytes memory data =
            abi.encodeWithSignature("initialize()");

        // 3. Deploy Proxy
        MyProxy proxy =
            new MyProxy(address(logic), data);

        vm.stopBroadcast();

        console.log("Logic deployed at:", address(logic));
        console.log("Proxy deployed at:", address(proxy));
    }
}