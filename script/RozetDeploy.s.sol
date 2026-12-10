// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {KulupRozeti} from "../src/teslim/KulupRozeti.sol";

/*
    TESLİM — Rozet kontratını deploy et ve kendine Builder rozeti ver

        source .env
        forge script script/RozetDeploy.s.sol --rpc-url sepolia --account deployer --broadcast --verify

    Çıktıdaki kontrat adresini ve Etherscan linkini PR açıklamana ekle.
*/
contract RozetDeploy is Script {
    function run() external returns (KulupRozeti rozet) {
        vm.startBroadcast();
        rozet = new KulupRozeti();
        uint256 id = rozet.rozetVer(msg.sender, KulupRozeti.Seviye.Builder);
        vm.stopBroadcast();

        console.log("Rozet kontrati:", address(rozet));
        console.log("Builder rozeti id:", id);
        console.log("Etherscan:");
        console.log(string.concat("https://sepolia.etherscan.io/address/", vm.toString(address(rozet))));
    }
}
