// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {AIBagisHavuzu} from "../../src/bolum-3/AIBagisHavuzu.sol";

/// Bu dosyayı DEĞİŞTİRME. Spec'teki her cümleyi bir test kontrol ediyor.
contract AIBagisHavuzuTest is Test {
    AIBagisHavuzu havuz;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");
    uint64 bitis;

    function setUp() public {
        vm.warp(1_800_000_000);
        bitis = uint64(block.timestamp + 7 days);
        vm.prank(owner);
        havuz = new AIBagisHavuzu(10 ether, bitis);
        vm.deal(ayse, 100 ether);
        vm.deal(mehmet, 100 ether);
    }

    // ---------- Çalışan kısımlar (baştan yeşil) ----------

    function test_BitiseKadarBagis() public {
        vm.prank(ayse);
        havuz.bagisYap{value: 3 ether}();
        assertEq(havuz.toplam(), 3 ether);
        assertEq(havuz.bagislar(ayse), 3 ether);
    }

    function test_BitistenSonraBagisYok() public {
        vm.warp(bitis);
        vm.prank(ayse);
        vm.expectRevert(AIBagisHavuzu.BagisSuresiBitti.selector);
        havuz.bagisYap{value: 1 ether}();
    }

    function test_HedefTuttuysaOwnerBitisteCeker() public {
        vm.prank(ayse);
        havuz.bagisYap{value: 12 ether}();
        vm.warp(bitis);
        vm.prank(owner);
        havuz.cek();
        assertEq(owner.balance, 12 ether);
    }

    function test_HedefTutmadiysaIade() public {
        vm.prank(ayse);
        havuz.bagisYap{value: 4 ether}();
        vm.warp(bitis);
        uint256 once = ayse.balance;
        vm.prank(ayse);
        havuz.iadeAl();
        assertEq(ayse.balance, once + 4 ether);
    }

    // ---------- Spec'e aykırı davranışlar (baştan kırmızı) ----------

    /// "Bitişte hedefe ulaşıldıysa owner parayı çeksin": bitişten ÖNCE çekememeli.
    function test_Hata_OwnerBitistenOnceCekemez() public {
        vm.prank(ayse);
        havuz.bagisYap{value: 12 ether}();
        vm.prank(owner);
        vm.expectRevert(AIBagisHavuzu.HenuzBitmedi.selector);
        havuz.cek();
    }

    /// "Ulaşılamadıysa herkes kendi bağışını geri alabilsin": ulaşıldıysa iade YOK.
    function test_Hata_HedefTuttuysaIadeYok() public {
        vm.prank(ayse);
        havuz.bagisYap{value: 6 ether}();
        vm.prank(mehmet);
        havuz.bagisYap{value: 6 ether}();
        vm.warp(bitis);
        vm.prank(ayse);
        vm.expectRevert(AIBagisHavuzu.HedefeUlasildi.selector);
        havuz.iadeAl();
    }

    /// "İlerleme yüzdesi": 10 ETH hedefin 2,5 ETH'si %25'tir, 0 değil.
    function test_Hata_IlerlemeYuzdesi() public {
        assertEq(havuz.ilerlemeYuzdesi(), 0);
        vm.prank(ayse);
        havuz.bagisYap{value: 2.5 ether}();
        assertEq(havuz.ilerlemeYuzdesi(), 25, "10 ETH hedefin 2.5 ETH'si %25");
        vm.prank(mehmet);
        havuz.bagisYap{value: 7.5 ether}();
        assertEq(havuz.ilerlemeYuzdesi(), 100);
    }

    function testFuzz_Hata_IlerlemeYuzdesi(uint256 miktar) public {
        miktar = bound(miktar, 0.1 ether, 50 ether);
        vm.prank(ayse);
        havuz.bagisYap{value: miktar}();
        assertEq(havuz.ilerlemeYuzdesi(), miktar * 100 / 10 ether);
    }
}
