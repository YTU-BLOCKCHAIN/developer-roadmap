// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {KulupOylamasi} from "../src/teslim/KulupOylamasi.sol";
import {IKulupRozeti} from "../src/IKulupRozeti.sol";

/*
    TESLİM — Kulüp Oylaması'nı Sepolia'ya deploy et (Notion 5.7)
    Step 3'teki KulupRozeti adresini .env dosyasına ROZET_ADRESI olarak yaz.

        cd kontrat
        source .env
        forge script script/OylamaDeploy.s.sol --rpc-url sepolia --account test-cuzdan --broadcast --verify
*/
contract OylamaDeploy is Script {
    function run() external returns (KulupOylamasi oylama) {
        address rozetAdresi = vm.envAddress("ROZET_ADRESI");
        vm.startBroadcast();
        oylama = new KulupOylamasi(IKulupRozeti(rozetAdresi));
        vm.stopBroadcast();
        console.log("KulupOylamasi:", address(oylama));
        console.log("Rozet:", rozetAdresi);
    }
}
