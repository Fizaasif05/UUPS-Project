pytrunm,// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract Logic is
    Initializable,
    UUPSUpgradeable,
    OwnableUpgradeable
{
    uint256 public num;

    constructor() {
        _disableInitializers();
    }

    function initialize() public initializer {
    __Ownable_init(msg.sender);
    num = 0;
}

    function setNum(uint256 _num) public {
        num = _num;
    }

    function increment() public virtual{
        num += 5;
    }

    // 🔥 upgrade permission    
    function _authorizeUpgrade(address newImplementation)
        internal
        override
        onlyOwner
    {}
}