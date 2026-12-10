// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {KulupKumbarasi} from "../../src/bolum2/KulupKumbarasi.sol";

/// Bu dosyayı DEĞİŞTİRME. Testler senin kontratını kontrol ediyor.
contract KulupKumbarasiTest is Test {
    KulupKumbarasi kumbara;
    address sahip = makeAddr("sahip");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event BagisAlindi(address indexed bagisci, uint256 miktar);
    event ParaCekildi(address indexed sahip, uint256 miktar);

    function setUp() public {
        vm.prank(sahip);
        kumbara = new KulupKumbarasi();
        vm.deal(ayse, 10 ether);
        vm.deal(mehmet, 10 ether);
    }

    function test_SahipDeployEdenAdres() public view {
        assertEq(kumbara.sahip(), sahip, "sahip deploy eden adres olmali");
    }

    function test_BagisYap_KaydedilirVeEventAtilir() public {
        vm.expectEmit(true, false, false, true, address(kumbara));
        emit BagisAlindi(ayse, 1 ether);

        vm.prank(ayse);
        kumbara.bagisYap{value: 1 ether}();

        assertEq(kumbara.bagislar(ayse), 1 ether);
        assertEq(kumbara.toplamBakiye(), 1 ether);
        assertEq(kumbara.bagisciSayisi(), 1);
        assertEq(kumbara.kayitSayisi(), 1);

        (address bagisci, uint256 miktar, uint256 zaman) = kumbara.kayitlar(0);
        assertEq(bagisci, ayse);
        assertEq(miktar, 1 ether);
        assertEq(zaman, block.timestamp);
    }

    function test_SifirBagis_Reddedilir() public {
        vm.prank(ayse);
        vm.expectRevert(KulupKumbarasi.SifirBagis.selector);
        kumbara.bagisYap{value: 0}();
    }

    function test_AyniKisi_IkiKezListeyeEklenmez() public {
        vm.startPrank(ayse);
        kumbara.bagisYap{value: 1 ether}();
        kumbara.bagisYap{value: 2 ether}();
        vm.stopPrank();

        assertEq(kumbara.bagislar(ayse), 3 ether, "bagislar toplanmali");
        assertEq(kumbara.bagisciSayisi(), 1, "ayni kisi iki kez eklenmemeli");
        assertEq(kumbara.kayitSayisi(), 2, "her bagis ayri kayit olmali");
    }

    function test_IkiFarkliBagisci() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 1 ether}();
        vm.prank(mehmet);
        kumbara.bagisYap{value: 0.5 ether}();

        assertEq(kumbara.bagisciSayisi(), 2);
        assertEq(kumbara.bagiscilar(0), ayse);
        assertEq(kumbara.bagiscilar(1), mehmet);
        assertEq(kumbara.toplamBakiye(), 1.5 ether);
    }

    function test_DogrudanGonderilenEth_BagisSayilir() public {
        vm.prank(ayse);
        (bool ok,) = address(kumbara).call{value: 1 ether}("");
        assertTrue(ok, "receive calismadi");
        assertEq(kumbara.bagislar(ayse), 1 ether);
        assertEq(kumbara.bagisciSayisi(), 1);
    }

    function test_SahipCekebilir() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 2 ether}();

        uint256 once = sahip.balance;
        vm.expectEmit(true, false, false, true, address(kumbara));
        emit ParaCekildi(sahip, 1.5 ether);

        vm.prank(sahip);
        kumbara.cek(1.5 ether);

        assertEq(sahip.balance, once + 1.5 ether);
        assertEq(kumbara.toplamBakiye(), 0.5 ether);
    }

    function test_SahipOlmayanCekemez() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 2 ether}();

        vm.prank(mehmet);
        vm.expectRevert(KulupKumbarasi.YetkisizErisim.selector);
        kumbara.cek(1 ether);
    }

    function test_BakiyedenFazlaCekilemez() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 1 ether}();

        vm.prank(sahip);
        vm.expectRevert(abi.encodeWithSelector(KulupKumbarasi.YetersizBakiye.selector, 2 ether, 1 ether));
        kumbara.cek(2 ether);
    }
}
