// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {KulupKumbarasi} from "../src/bolum2/KulupKumbarasi.sol";

/*
    BÖLÜM 3.5 — Kumbara'yı Sepolia'ya deploy et

    Private key'i ASLA .env'e ya da komuta yazmıyoruz. Önce şifreli keystore oluştur:
        cast wallet new                                 # yeni TEST cüzdanı üretir
        cast wallet import deployer --interactive       # private key'i şifreleyip saklar
    Sonra (önce .env.example'ı .env olarak kopyala ve doldur):
        source .env
        forge script script/KumbaraDeploy.s.sol --rpc-url sepolia --account deployer --broadcast --verify
*/
contract KumbaraDeploy is Script {
    function run() external returns (KulupKumbarasi kumbara) {
        vm.startBroadcast();
        kumbara = new KulupKumbarasi();
        vm.stopBroadcast();

        console.log("Kumbara adresi:", address(kumbara));
        console.log("Sahip:", kumbara.sahip());
    }
}
