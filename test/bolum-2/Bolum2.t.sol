// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {UyeKaydi} from "../../src/bolum-2/UyeKaydi.sol";
import {KulupKumbarasi} from "../../src/bolum-2/KulupKumbarasi.sol";

/// Bu dosyayı DEĞİŞTİRME. Bölüm 2 kontratlarını kontrol ediyor.

contract UyeKaydiTest is Test {
    UyeKaydi kayit;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event UyeKaydoldu(address indexed uye, string ad);

    function setUp() public {
        vm.prank(owner);
        kayit = new UyeKaydi();
    }

    function test_OwnerDeployEden() public view {
        assertEq(kayit.owner(), owner);
    }

    function test_KayitOl() public {
        vm.warp(1_700_000_000);
        vm.expectEmit(true, false, false, true, address(kayit));
        emit UyeKaydoldu(ayse, "Ayse");
        vm.prank(ayse);
        kayit.kayitOl("Ayse");

        (string memory ad, uint256 zaman, bool aktif) = kayit.uyeler(ayse);
        assertEq(ad, "Ayse");
        assertEq(zaman, 1_700_000_000);
        assertTrue(aktif);
        assertTrue(kayit.kayitliMi(ayse));
        assertTrue(kayit.aktifMi(ayse));
        assertEq(kayit.uyeSayisi(), 1);
        assertEq(kayit.uyeListesi(0), ayse);
    }

    function test_KayitsizAdres_KayitliDegil() public view {
        assertFalse(kayit.kayitliMi(mehmet), "Mapping tuzagi: kayitsiz adres kayitli gorunmemeli");
        assertFalse(kayit.aktifMi(mehmet));
    }

    function test_BosAd_Reddedilir() public {
        vm.prank(ayse);
        vm.expectRevert(UyeKaydi.BosAd.selector);
        kayit.kayitOl("");
    }

    function test_IkiKezKayitOlunamaz() public {
        vm.startPrank(ayse);
        kayit.kayitOl("Ayse");
        vm.expectRevert(UyeKaydi.ZatenKayitli.selector);
        kayit.kayitOl("Ayse 2");
        vm.stopPrank();
    }

    function test_OwnerPasifYapabilir() public {
        vm.prank(ayse);
        kayit.kayitOl("Ayse");
        vm.prank(owner);
        kayit.uyeyiPasifYap(ayse);
        assertFalse(kayit.aktifMi(ayse));
        assertTrue(kayit.kayitliMi(ayse), "Pasif uye hala kayitli sayilmali");
    }

    function test_OwnerOlmayanPasifYapamaz() public {
        vm.prank(ayse);
        kayit.kayitOl("Ayse");
        vm.prank(mehmet);
        vm.expectRevert(UyeKaydi.SadeceOwner.selector);
        kayit.uyeyiPasifYap(ayse);
    }

    function test_KayitsizUyePasifYapilamaz() public {
        vm.prank(owner);
        vm.expectRevert(UyeKaydi.KayitliDegil.selector);
        kayit.uyeyiPasifYap(mehmet);
    }
}

contract KulupKumbarasiTest is Test {
    KulupKumbarasi kumbara;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    event BagisYapildi(address indexed bagisci, uint256 miktar);
    event ParaCekildi(address indexed owner, uint256 miktar);

    function setUp() public {
        vm.prank(owner);
        kumbara = new KulupKumbarasi();
        vm.deal(ayse, 10 ether);
        vm.deal(mehmet, 10 ether);
    }

    function test_OwnerDeployEden() public view {
        assertEq(kumbara.owner(), owner);
    }

    function test_BagisYap() public {
        vm.expectEmit(true, false, false, true, address(kumbara));
        emit BagisYapildi(ayse, 1 ether);
        vm.prank(ayse);
        kumbara.bagisYap{value: 1 ether}();

        assertEq(kumbara.bagislar(ayse), 1 ether);
        assertEq(kumbara.toplamBagis(), 1 ether);
        assertEq(kumbara.bagisciSayisi(), 1);
        assertEq(address(kumbara).balance, 1 ether);
    }

    function test_AzBagis_Reddedilir() public {
        vm.prank(ayse);
        vm.expectRevert(
            abi.encodeWithSelector(KulupKumbarasi.BagisCokDusuk.selector, 0.0005 ether, kumbara.MIN_BAGIS())
        );
        kumbara.bagisYap{value: 0.0005 ether}();
    }

    function test_TamMinimumKabul() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 0.001 ether}();
        assertEq(kumbara.toplamBagis(), 0.001 ether);
    }

    function test_AyniKisi_IkiKezListeyeEklenmez() public {
        vm.startPrank(ayse);
        kumbara.bagisYap{value: 1 ether}();
        kumbara.bagisYap{value: 2 ether}();
        vm.stopPrank();
        assertEq(kumbara.bagislar(ayse), 3 ether);
        assertEq(kumbara.bagisciSayisi(), 1, "Ayni kisi iki kez eklenmemeli");
    }

    function test_IkiBagisci() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 1 ether}();
        vm.prank(mehmet);
        kumbara.bagisYap{value: 0.5 ether}();
        assertEq(kumbara.bagisciSayisi(), 2);
        assertEq(kumbara.bagiscilar(0), ayse);
        assertEq(kumbara.bagiscilar(1), mehmet);
        assertEq(kumbara.toplamBagis(), 1.5 ether);
    }

    function test_DogrudanGonderim_BagisSayilir() public {
        vm.prank(ayse);
        (bool ok,) = address(kumbara).call{value: 1 ether}("");
        assertTrue(ok, "receive() calismadi");
        assertEq(kumbara.bagislar(ayse), 1 ether);
        assertEq(kumbara.bagisciSayisi(), 1);
    }

    function test_OwnerCekebilir() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 2 ether}();

        vm.expectEmit(true, false, false, true, address(kumbara));
        emit ParaCekildi(owner, 2 ether);
        vm.prank(owner);
        kumbara.cek();

        assertEq(owner.balance, 2 ether);
        assertEq(address(kumbara).balance, 0);
        assertEq(kumbara.toplamBagis(), 2 ether, "toplamBagis gecmis toplam; cekince azalmaz");
    }

    function test_YabanciCekemez() public {
        vm.prank(ayse);
        kumbara.bagisYap{value: 1 ether}();
        vm.prank(mehmet);
        vm.expectRevert(KulupKumbarasi.SadeceOwner.selector);
        kumbara.cek();
    }

    function test_BosKumbaradanCekilemez() public {
        vm.prank(owner);
        vm.expectRevert(KulupKumbarasi.CekilecekParaYok.selector);
        kumbara.cek();
    }
}
