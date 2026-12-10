// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// Testler için basit ERC20. Step 3'teki KulupToken'ın yerine geçer.
contract KulupTokenMock is ERC20 {
    constructor() ERC20("Kulup Token", "KLP") {}

    function mint(address alici, uint256 miktar) external {
        _mint(alici, miktar);
    }
}
