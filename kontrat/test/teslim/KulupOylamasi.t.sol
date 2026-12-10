// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {KulupOylamasi} from "../../src/teslim/KulupOylamasi.sol";
import {IKulupRozeti} from "../../src/IKulupRozeti.sol";
import {MockRozet} from "../mocks/MockRozet.sol";

/// Bu dosyayı DEĞİŞTİRME. Teslim kontratını kontrol ediyor.
contract KulupOylamasiTest is Test {
    KulupOylamasi oylama;
    MockRozet rozet;
    address hacker = makeAddr("hacker");
    address builder = makeAddr("builder");
    address caylak = makeAddr("caylak");
    address yabanci = makeAddr("yabanci");

    event OnergeOlusturuldu(uint256 indexed id, address indexed olusturan, string baslik, uint64 bitis);
    event OyVerildi(uint256 indexed id, address indexed secmen, bool evet, uint256 agirlik);

    function setUp() public {
        vm.warp(1_800_000_000);
        rozet = new MockRozet();
        oylama = new KulupOylamasi(IKulupRozeti(address(rozet)));
        rozet.ver(hacker, 0);
        rozet.ver(hacker, 1);
        rozet.ver(hacker, 2);
        rozet.ver(builder, 0);
        rozet.ver(builder, 1);
        rozet.ver(caylak, 0);
    }

    function _onerge() internal returns (uint256) {
        vm.prank(builder);
        return oylama.onergeOlustur("Kulup tisortu basalim mi?", 3 days);
    }

    // ---------- Oy ağırlığı ----------

    function test_OyAgirligi() public view {
        assertEq(oylama.oyAgirligi(hacker), 3);
        assertEq(oylama.oyAgirligi(builder), 2);
        assertEq(oylama.oyAgirligi(caylak), 1);
        assertEq(oylama.oyAgirligi(yabanci), 0);
    }

    function test_OyAgirligi_EnYuksekRozet() public {
        address sadeceHacker = makeAddr("sadeceHacker");
        rozet.ver(sadeceHacker, 2); // alt seviyeleri yok, yine de 3
        assertEq(oylama.oyAgirligi(sadeceHacker), 3);
    }

    // ---------- Önerge ----------

    function test_OnergeOlustur() public {
        vm.expectEmit(true, true, false, true, address(oylama));
        emit OnergeOlusturuldu(1, builder, "Kulup tisortu basalim mi?", uint64(block.timestamp + 3 days));
        uint256 id = _onerge();
        assertEq(id, 1);
        assertEq(oylama.onergeSayisi(), 1);
        (string memory baslik, address olusturan, uint64 bitis, uint256 evet, uint256 hayir) = oylama.onergeler(1);
        assertEq(baslik, "Kulup tisortu basalim mi?");
        assertEq(olusturan, builder);
        assertEq(bitis, block.timestamp + 3 days);
        assertEq(evet, 0);
        assertEq(hayir, 0);
    }

    function test_CaylakVeYabanciOnergeAcamaz() public {
        vm.prank(caylak);
        vm.expectRevert(KulupOylamasi.YetkiYok.selector);
        oylama.onergeOlustur("x", 1 days);
        vm.prank(yabanci);
        vm.expectRevert(KulupOylamasi.YetkiYok.selector);
        oylama.onergeOlustur("x", 1 days);
    }

    function test_BosBaslikOlmaz() public {
        vm.prank(hacker);
        vm.expectRevert(KulupOylamasi.BosBaslik.selector);
        oylama.onergeOlustur("", 1 days);
    }

    function test_SureSinirlari() public {
        vm.startPrank(builder);
        vm.expectRevert(KulupOylamasi.GecersizSure.selector);
        oylama.onergeOlustur("x", 1 hours - 1);
        vm.expectRevert(KulupOylamasi.GecersizSure.selector);
        oylama.onergeOlustur("x", 30 days + 1);
        assertEq(oylama.onergeOlustur("alt sinir", 1 hours), 1);
        assertEq(oylama.onergeOlustur("ust sinir", 30 days), 2);
        vm.stopPrank();
    }

    // ---------- Oy ----------

    function test_AgirlikliOy() public {
        uint256 id = _onerge();
        vm.expectEmit(true, true, false, true, address(oylama));
        emit OyVerildi(id, hacker, true, 3);
        vm.prank(hacker);
        oylama.oyVer(id, true);
        vm.prank(caylak);
        oylama.oyVer(id, false);
        vm.prank(builder);
        oylama.oyVer(id, false);

        (,,, uint256 evet, uint256 hayir) = oylama.onergeler(id);
        assertEq(evet, 3);
        assertEq(hayir, 3);
        assertTrue(oylama.oyVerdiMi(id, hacker));
        assertFalse(oylama.oyVerdiMi(id, yabanci));
    }

    function test_RozetsizOyVeremez() public {
        uint256 id = _onerge();
        vm.prank(yabanci);
        vm.expectRevert(KulupOylamasi.OyHakkiYok.selector);
        oylama.oyVer(id, true);
    }

    function test_IkiKezOyYok() public {
        uint256 id = _onerge();
        vm.startPrank(caylak);
        oylama.oyVer(id, true);
        vm.expectRevert(KulupOylamasi.ZatenOyVerdin.selector);
        oylama.oyVer(id, false);
        vm.stopPrank();
    }

    function test_OlmayanOnerge() public {
        vm.prank(caylak);
        vm.expectRevert(KulupOylamasi.OnergeYok.selector);
        oylama.oyVer(7, true);
        vm.expectRevert(KulupOylamasi.OnergeYok.selector);
        oylama.sonuc(7);
    }

    function test_BitisteOylamaKapali() public {
        uint256 id = _onerge();
        vm.warp(block.timestamp + 3 days - 1);
        vm.prank(caylak);
        oylama.oyVer(id, true);
        vm.warp(block.timestamp + 1);
        vm.prank(builder);
        vm.expectRevert(KulupOylamasi.OylamaBitti.selector);
        oylama.oyVer(id, true);
    }

    // ---------- Sonuç ----------

    function test_Sonuc_Devam() public {
        uint256 id = _onerge();
        vm.prank(hacker);
        oylama.oyVer(id, true);
        assertEq(uint256(oylama.sonuc(id)), uint256(KulupOylamasi.Durum.Devam));
    }

    function test_Sonuc_Kabul() public {
        uint256 id = _onerge();
        vm.prank(hacker);
        oylama.oyVer(id, true); // 3
        vm.prank(builder);
        oylama.oyVer(id, false); // 2
        vm.warp(block.timestamp + 3 days);
        assertEq(uint256(oylama.sonuc(id)), uint256(KulupOylamasi.Durum.Kabul));
    }

    function test_Sonuc_EsitlikRed() public {
        uint256 id = _onerge();
        vm.prank(builder);
        oylama.oyVer(id, true); // 2
        vm.prank(caylak);
        oylama.oyVer(id, false); // 1
        address digerCaylak = makeAddr("digerCaylak");
        rozet.ver(digerCaylak, 0);
        vm.prank(digerCaylak);
        oylama.oyVer(id, false); // 1 → 2-2
        vm.warp(block.timestamp + 3 days);
        assertEq(uint256(oylama.sonuc(id)), uint256(KulupOylamasi.Durum.Red));
    }

    function test_Sonuc_HicOyYoksaRed() public {
        uint256 id = _onerge();
        vm.warp(block.timestamp + 3 days);
        assertEq(uint256(oylama.sonuc(id)), uint256(KulupOylamasi.Durum.Red));
    }

    function testFuzz_OylarToplanir(uint8 evetSayisi, uint8 hayirSayisi) public {
        evetSayisi = uint8(bound(evetSayisi, 0, 20));
        hayirSayisi = uint8(bound(hayirSayisi, 0, 20));
        uint256 id = _onerge();
        for (uint256 i = 0; i < uint256(evetSayisi) + hayirSayisi; i++) {
            address s = address(uint160(0x10000 + i));
            rozet.ver(s, 0);
            vm.prank(s);
            oylama.oyVer(id, i < evetSayisi);
        }
        (,,, uint256 evet, uint256 hayir) = oylama.onergeler(id);
        assertEq(evet, evetSayisi);
        assertEq(hayir, hayirSayisi);
    }
}
