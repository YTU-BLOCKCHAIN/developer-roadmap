// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {KulupKumbarasi} from "../../src/bolum-2/KulupKumbarasi.sol";

/*
    BÖLÜM 3 — Alıştırma 2: Kendi testlerini yaz
    Bölüm 2'deki Kulüp Kumbarası'nın testlerini bu sefer SEN yazıyorsun.
    test/ klasöründe değiştirmene izin verilen TEK dosya bu.

    Her fonksiyondaki revert("TODO"); satırını sil, testi yaz.
    Her test en az bir assert ya da vm.expectRevert içermeli.

    Araçlar: makeAddr, vm.deal, vm.prank, vm.expectRevert, vm.expectEmit,
             assertEq, assertTrue, bound (fuzz için)
    Örnek: test/bolum-2/Bolum2.t.sol

    Çalıştır:  forge test --match-path "test/bolum-3/KumbaraTestlerim.t.sol" -vv

    Bitirince mutation testing yap: KulupKumbarasi.sol'da cek()'ten sadeceOwner'ı
    sil. test_YabanciCekemez kırmızıya dönüyor mu? Sonra geri al.
*/
contract KumbaraTestlerim is Test {
    KulupKumbarasi kumbara;
    address owner = makeAddr("owner");
    address ayse = makeAddr("ayse");
    address mehmet = makeAddr("mehmet");

    function setUp() public {
        vm.prank(owner);
        kumbara = new KulupKumbarasi();
        vm.deal(ayse, 100 ether);
        vm.deal(mehmet, 100 ether);
    }

    /// 1) Ayşe bağış yapınca bagislar(ayse), toplamBagis ve bagisciSayisi doğru güncellenmeli.
    function test_BagisKaydedilir() public {
        revert("TODO");
    }

    /// 2) MIN_BAGIS'ten az bağış BagisCokDusuk hatasıyla reddedilmeli.
    function test_AzBagisReddedilir() public {
        revert("TODO");
    }

    /// 3) Aynı kişi iki kez bağış yapınca bagisciSayisi 1 kalmalı, bagislar toplanmalı.
    function test_AyniKisiIkiKezEklenmez() public {
        revert("TODO");
    }

    /// 4) Owner cek() çağırınca kumbaradaki TÜM ETH owner'a geçmeli.
    function test_OwnerCekebilir() public {
        revert("TODO");
    }

    /// 5) Owner olmayan biri cek() çağırırsa SadeceOwner hatası almalı.
    function test_YabanciCekemez() public {
        revert("TODO");
    }

    /// 6) Fuzz: MIN_BAGIS ile 10 ether arasındaki HER miktar doğru kaydedilmeli.
    /// İpucu: miktar = bound(miktar, 0.001 ether, 10 ether);
    function testFuzz_HerMiktar(uint256 miktar) public {
        revert("TODO");
    }
}
