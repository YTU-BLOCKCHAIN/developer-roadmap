// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {EtkinlikYoklamasi} from "../../src/bolum-2/EtkinlikYoklamasi.sol";

/// Bu dosyayı DEĞİŞTİRME. AI'a kontratı yazdırmadan önce bu testleri oku: spec'in koda dökülmüş hali.
contract YoklamaTest is Test {
    EtkinlikYoklamasi yoklama;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");
    bytes32 constant KOD = keccak256(bytes("gm-ytu"));
    uint64 bitis;

    event EtkinlikOlusturuldu(uint256 indexed id, string ad, uint64 bitis);
    event YoklamaVerildi(uint256 indexed id, address indexed katilimci);

    function setUp() public {
        vm.warp(1_800_000_000);
        bitis = uint64(block.timestamp + 2 hours);
        vm.prank(owner);
        yoklama = new EtkinlikYoklamasi();
    }

    function _olustur() internal returns (uint256) {
        vm.prank(owner);
        return yoklama.etkinlikOlustur("Solidity Workshop", KOD, bitis);
    }

    function test_EtkinlikOlustur() public {
        vm.expectEmit(true, false, false, true, address(yoklama));
        emit EtkinlikOlusturuldu(1, "Solidity Workshop", bitis);
        uint256 id = _olustur();
        assertEq(id, 1);
        assertEq(yoklama.etkinlikSayisi(), 1);
        (string memory ad, bytes32 h, uint64 b, uint256 sayi) = yoklama.etkinlikler(1);
        assertEq(ad, "Solidity Workshop");
        assertEq(h, KOD);
        assertEq(b, bitis);
        assertEq(sayi, 0);
        vm.prank(owner);
        assertEq(yoklama.etkinlikOlustur("Ikinci", KOD, bitis), 2);
    }

    function test_SadeceOwnerOlusturur() public {
        vm.prank(ayse);
        vm.expectRevert(EtkinlikYoklamasi.SadeceOwner.selector);
        yoklama.etkinlikOlustur("x", KOD, bitis);
    }

    function test_GecmisBitisReddedilir() public {
        vm.startPrank(owner);
        vm.expectRevert(EtkinlikYoklamasi.GecersizBitis.selector);
        yoklama.etkinlikOlustur("x", KOD, uint64(block.timestamp));
        vm.expectRevert(EtkinlikYoklamasi.GecersizBitis.selector);
        yoklama.etkinlikOlustur("x", KOD, uint64(block.timestamp - 1));
        vm.stopPrank();
    }

    function test_YoklamaVer() public {
        uint256 id = _olustur();
        vm.expectEmit(true, true, false, false, address(yoklama));
        emit YoklamaVerildi(id, ayse);
        vm.prank(ayse);
        yoklama.yoklamaVer(id, "gm-ytu");

        assertTrue(yoklama.katildiMi(id, ayse));
        assertFalse(yoklama.katildiMi(id, mehmet));
        assertEq(yoklama.toplamKatilim(ayse), 1);
        (,,, uint256 sayi) = yoklama.etkinlikler(id);
        assertEq(sayi, 1);
    }

    function test_YanlisKod() public {
        uint256 id = _olustur();
        vm.prank(ayse);
        vm.expectRevert(EtkinlikYoklamasi.YanlisKod.selector);
        yoklama.yoklamaVer(id, "GM-YTU");
    }

    function test_IkiKezYoklamaYok() public {
        uint256 id = _olustur();
        vm.startPrank(ayse);
        yoklama.yoklamaVer(id, "gm-ytu");
        vm.expectRevert(EtkinlikYoklamasi.ZatenKatildin.selector);
        yoklama.yoklamaVer(id, "gm-ytu");
        vm.stopPrank();
    }

    function test_OlmayanEtkinlik() public {
        vm.prank(ayse);
        vm.expectRevert(EtkinlikYoklamasi.EtkinlikYok.selector);
        yoklama.yoklamaVer(42, "gm-ytu");
    }

    function test_BitisAnindaKapali() public {
        uint256 id = _olustur();
        vm.warp(bitis - 1);
        vm.prank(ayse);
        yoklama.yoklamaVer(id, "gm-ytu"); // son saniye: açık

        vm.warp(bitis);
        vm.prank(mehmet);
        vm.expectRevert(EtkinlikYoklamasi.YoklamaKapandi.selector);
        yoklama.yoklamaVer(id, "gm-ytu");
    }

    function test_ToplamKatilimEtkinliklerArasi() public {
        uint256 a = _olustur();
        uint256 b = _olustur();
        vm.startPrank(ayse);
        yoklama.yoklamaVer(a, "gm-ytu");
        yoklama.yoklamaVer(b, "gm-ytu");
        vm.stopPrank();
        assertEq(yoklama.toplamKatilim(ayse), 2);
    }
}
