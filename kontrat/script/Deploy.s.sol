// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {KulupStaking} from "../src/yol-a/KulupStaking.sol";
import {ImzaliYoklama} from "../src/yol-b/ImzaliYoklama.sol";

/*
    Seçtiğin yolun kontratını Sepolia'ya deploy et (Notion 6.2).

        cd kontrat && source .env
        # Yol A (.env'de KULUP_TOKEN_ADRESI olmalı):
        forge script script/Deploy.s.sol:StakingDeploy --rpc-url sepolia --account test-cuzdan --broadcast --verify
        # Yol B:
        forge script script/Deploy.s.sol:YoklamaDeploy --rpc-url sepolia --account test-cuzdan --broadcast --verify
*/
contract StakingDeploy is Script {
    function run() external returns (KulupStaking staking) {
        address token = vm.envAddress("KULUP_TOKEN_ADRESI");
        vm.startBroadcast();
        staking = new KulupStaking(IERC20(token));
        vm.stopBroadcast();
        console.log("KulupStaking:", address(staking));
    }
}

contract YoklamaDeploy is Script {
    function run() external returns (ImzaliYoklama yoklama) {
        vm.startBroadcast();
        yoklama = new ImzaliYoklama();
        vm.stopBroadcast();
        console.log("ImzaliYoklama:", address(yoklama));
    }
}
