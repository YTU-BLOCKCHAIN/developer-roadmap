// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Sayac} from "../../src/bolum-1/Sayac.sol";
import {GasHesaplayici} from "../../src/bolum-1/GasHesaplayici.sol";
import {ZiyaretciDefteri} from "../../src/bolum-1/ZiyaretciDefteri.sol";

/// Bu dosyayı DEĞİŞTİRME. Bölüm 1 kontratlarını kontrol ediyor.

contract SayacTest is Test {
    Sayac sayac;

    function setUp() public {
        sayac = new Sayac();
    }

    function test_BaslangictaSifir() public view {
        assertEq(sayac.sayi(), 0);
    }

    function test_Artir() public {
        sayac.artir();
        sayac.artir();
        assertEq(sayac.sayi(), 2);
    }

    function test_Azalt() public {
        sayac.artir();
        sayac.artir();
        sayac.artir();
        sayac.azalt();
        assertEq(sayac.sayi(), 2);
    }

    function test_SifirdanAzaltilamaz() public {
        vm.expectRevert(Sayac.SifirdanAzaltilamaz.selector);
        sayac.azalt();
    }

    function test_Sifirla() public {
        sayac.artir();
        sayac.artir();
        sayac.sifirla();
        assertEq(sayac.sayi(), 0);
    }
}

contract GasHesaplayiciTest is Test {
    GasHesaplayici hesap;

    function setUp() public {
        hesap = new GasHesaplayici();
    }

    function test_GweiToWei() public view {
        assertEq(hesap.gweiToWei(1), 1_000_000_000);
        assertEq(hesap.gweiToWei(20), 20_000_000_000);
        assertEq(hesap.gweiToWei(0), 0);
    }

    function test_IslemUcreti_Step2Ornegi() public view {
        // Step 2'deki örnek: 21000 gas x 20 gwei = 0.00042 ETH
        assertEq(hesap.islemUcreti(21_000, 20), 420_000_000_000_000);
        assertEq(hesap.islemUcreti(21_000, 20), 0.00042 ether);
    }

    function test_IslemUcreti_Diger() public view {
        assertEq(hesap.islemUcreti(100_000, 3), 300_000 gwei);
    }

    function test_TransferUcreti() public view {
        assertEq(hesap.transferUcreti(10), 21_000 * 10 gwei);
    }
}

contract ZiyaretciDefteriTest is Test {
    ZiyaretciDefteri defter;
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event MesajBirakildi(address indexed yazan, string mesaj, uint256 sira);

    function setUp() public {
        defter = new ZiyaretciDefteri();
    }

    function test_MesajBirakinca_Guncellenir() public {
        vm.prank(ayse);
        defter.mesajBirak("Merhaba YTU Blockchain!");

        assertEq(defter.sonMesaj(), "Merhaba YTU Blockchain!");
        assertEq(defter.sonYazan(), ayse, "sonYazan msg.sender olmali");
        assertEq(defter.mesajSayisi(), 1);
    }

    function test_IkinciMesaj_IlkininYerineGecer() public {
        vm.prank(ayse);
        defter.mesajBirak("ilk");
        vm.prank(mehmet);
        defter.mesajBirak("ikinci");

        assertEq(defter.sonMesaj(), "ikinci");
        assertEq(defter.sonYazan(), mehmet);
        assertEq(defter.mesajSayisi(), 2);
    }

    function test_EventYayinlanir_IlkSira1() public {
        vm.expectEmit(true, false, false, true, address(defter));
        emit MesajBirakildi(ayse, "gm", 1);
        vm.prank(ayse);
        defter.mesajBirak("gm");

        vm.expectEmit(true, false, false, true, address(defter));
        emit MesajBirakildi(mehmet, "gn", 2);
        vm.prank(mehmet);
        defter.mesajBirak("gn");
    }

    function test_BosMesaj_Reddedilir() public {
        vm.expectRevert(ZiyaretciDefteri.BosMesaj.selector);
        defter.mesajBirak("");
    }

    function test_CokUzunMesaj_Reddedilir() public {
        bytes memory uzun = new bytes(281);
        for (uint256 i = 0; i < uzun.length; i++) uzun[i] = "a";
        vm.expectRevert(abi.encodeWithSelector(ZiyaretciDefteri.MesajCokUzun.selector, 281));
        defter.mesajBirak(string(uzun));
    }

    function test_TamSinirdakiMesaj_Kabul() public {
        bytes memory sinir = new bytes(280);
        for (uint256 i = 0; i < sinir.length; i++) sinir[i] = "a";
        defter.mesajBirak(string(sinir));
        assertEq(defter.mesajSayisi(), 1);
    }
}
