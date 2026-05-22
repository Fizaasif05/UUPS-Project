// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";

import "../src/Logic2.sol";
import "../src/Logic.sol";

contract Upgrade is Script {

    function run() external {

        vm.startBroadcast();

        // Existing proxy address
       address proxyAddress =
    0x7bc2416a09817495ecd49d1f0ab22160Ce84e404;

        // 1. Deploy new Logic2
        Logic2 logic2 = new Logic2();

        // 2. Upgrade proxy to Logic2
        Logic(proxyAddress).upgradeToAndCall(
            address(logic2),
            bytes("")
        );

        vm.stopBroadcast();

        console.log(
            "Logic2 deployed at:",
            address(logic2)
        );

        console.log(
            "Proxy upgraded at:",
            proxyAddress
        );
    }
}