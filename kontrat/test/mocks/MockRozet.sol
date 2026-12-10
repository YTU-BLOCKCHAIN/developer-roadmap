// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IKulupRozeti} from "../../src/IKulupRozeti.sol";

/// Testler için sahte rozet kontratı: kime hangi rozeti vereceğimizi biz belirliyoruz.
contract MockRozet is IKulupRozeti {
    mapping(address => mapping(uint8 => bool)) public rozetiVar;
    mapping(address => uint256) public balanceOf;

    function ver(address kisi, uint8 seviye) external {
        if (!rozetiVar[kisi][seviye]) {
            rozetiVar[kisi][seviye] = true;
            balanceOf[kisi] += 1;
        }
    }
}
