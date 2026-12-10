// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {KulupRozeti} from "../src/teslim/KulupRozeti.sol";

/*
    TESLİM — Görev 2: Deploy script'ini yaz (Notion 3.7)
    KumbaraDeploy.s.sol'a bakarak yaz. Script:
      1. KulupRozeti kontratını deploy etmeli,
      2. deploy cüzdanına (msg.sender) bir Builder rozeti vermeli,
      3. kontrat adresini ve rozet id'sini console.log ile yazdırmalı.

    Önce yerelde dene:
        forge script script/RozetDeploy.s.sol
    Sonra Sepolia'ya:
        source .env
        forge script script/RozetDeploy.s.sol --rpc-url sepolia --account test-cuzdan --broadcast --verify
*/
contract RozetDeploy is Script {
    function run() external returns (KulupRozeti rozet) {
        revert("TODO");
    }
}
