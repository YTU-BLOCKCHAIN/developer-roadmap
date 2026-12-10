// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {ZiyaretciDefteri} from "../../src/bolum1/ZiyaretciDefteri.sol";

/// Bu dosyayı DEĞİŞTİRME. Testler senin kontratını kontrol ediyor.
contract ZiyaretciDefteriTest is Test {
    ZiyaretciDefteri defter;
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event MesajYazildi(address indexed yazan, string mesaj, uint256 siraNo);

    function setUp() public {
        defter = new ZiyaretciDefteri();
    }

    function test_BaslangictaDefterBos() public view {
        assertTrue(defter.defterBosMu(), "Yeni defter bos olmali");
        assertEq(defter.mesajSayisi(), 0);
    }

    function test_MesajYazinca_SonMesajVeYazanGuncellenir() public {
        vm.prank(ayse);
        defter.mesajYaz("Merhaba YTU Blockchain!");

        assertEq(defter.sonMesaj(), "Merhaba YTU Blockchain!", "sonMesaj guncellenmedi");
        assertEq(defter.sonYazan(), ayse, "sonYazan msg.sender olmali");
        assertEq(defter.mesajSayisi(), 1, "mesajSayisi artmadi");
        assertFalse(defter.defterBosMu(), "Mesajdan sonra defter bos olmamali");
    }

    function test_IkinciMesaj_IlkininUzerineYazar() public {
        vm.prank(ayse);
        defter.mesajYaz("ilk");
        vm.prank(mehmet);
        defter.mesajYaz("ikinci");

        assertEq(defter.sonMesaj(), "ikinci");
        assertEq(defter.sonYazan(), mehmet);
        assertEq(defter.mesajSayisi(), 2);
    }

    function test_MesajYazinca_EventAtilir() public {
        vm.expectEmit(true, false, false, true, address(defter));
        emit MesajYazildi(ayse, "gm", 1);

        vm.prank(ayse);
        defter.mesajYaz("gm");
    }

    function test_BosMesaj_Reddedilir() public {
        vm.expectRevert(ZiyaretciDefteri.BosMesaj.selector);
        defter.mesajYaz("");
    }

    function test_CokUzunMesaj_Reddedilir() public {
        bytes memory uzun = new bytes(281);
        for (uint256 i = 0; i < uzun.length; i++) uzun[i] = "a";

        vm.expectRevert(abi.encodeWithSelector(ZiyaretciDefteri.MesajCokUzun.selector, 281));
        defter.mesajYaz(string(uzun));
    }

    function test_TamSinirdakiMesaj_Kabul() public {
        bytes memory sinir = new bytes(280);
        for (uint256 i = 0; i < sinir.length; i++) sinir[i] = "a";

        defter.mesajYaz(string(sinir));
        assertEq(defter.mesajSayisi(), 1);
    }

    function test_MesajUzunlugu() public view {
        assertEq(defter.mesajUzunlugu(""), 0);
        assertEq(defter.mesajUzunlugu("abc"), 3);
        assertEq(defter.mesajUzunlugu("gm frens"), 8);
    }
}
