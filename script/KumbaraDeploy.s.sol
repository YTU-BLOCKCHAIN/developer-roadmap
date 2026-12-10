// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {KulupKumbarasi} from "../src/bolum-2/KulupKumbarasi.sol";

/*
    3.5 — Kulüp Kumbarası'nı Sepolia'ya deploy et (Notion 3.5)

    Önce yerelde simüle et (hiçbir işlem gönderilmez):
        forge script script/KumbaraDeploy.s.sol

    Sonra Sepolia'ya (keystore şifren sorulur):
        source .env
        forge script script/KumbaraDeploy.s.sol --rpc-url sepolia --account test-cuzdan --broadcast --verify

    vm.startBroadcast() ile vm.stopBroadcast() arasındaki her çağrı gerçek bir
    işlem olarak ağa gider.
*/
contract KumbaraDeploy is Script {
    function run() external returns (KulupKumbarasi kumbara) {
        vm.startBroadcast();
        kumbara = new KulupKumbarasi();
        vm.stopBroadcast();

        console.log("KulupKumbarasi:", address(kumbara));
        console.log("Owner:", kumbara.owner());
    }
}
