// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {KulupKumbarasi} from "../../src/bolum2/KulupKumbarasi.sol";

/*
    BÖLÜM 3 — Kendi testlerini yaz
    ------------------------------
    Bu sefer testleri SEN yazıyorsun. Bölüm 2'de yazdığın Kulüp Kumbarası'nı test et.

    Kullanacağın araçlar:
      assertEq(a, b)          → a ile b eşit mi?
      vm.prank(adres)         → bir sonraki çağrıyı o adres yapmış gibi yap
      vm.deal(adres, miktar)  → adrese test ETH'si ver
      vm.expectRevert(...)    → bir sonraki çağrının hata vermesini bekle
      fuzz test               → parametre alan test; Foundry yüzlerce rastgele değerle dener

    Her fonksiyondaki revert("TODO ...") satırını SİL ve yerine testi yaz.
    Her test en az bir assert ya da expectRevert içermeli; review'da bakacağız.

    Çalıştır:  forge test --match-path "test/bolum3/KumbaraTestlerim.t.sol" -vv
*/
contract KumbaraTestlerim is Test {
    KulupKumbarasi kumbara;
    address sahip = makeAddr("sahip");
    address ayse = makeAddr("ayse");

    function setUp() public {
        vm.prank(sahip);
        kumbara = new KulupKumbarasi();
        vm.deal(ayse, 100 ether);
    }

    /// Ayşe bağış yapınca bagislar(ayse) ve toplamBakiye() artmalı.
    function test_Bagis_BakiyeyiArtirir() public {
        revert("TODO: bu testi yaz");
    }

    /// Sahip olmayan biri cek() çağırırsa YetkisizErisim hatası almalı.
    function test_SahipOlmayan_Cekemez() public {
        revert("TODO: bu testi yaz");
    }

    /// Sahip cek() çağırınca para sahibin cüzdanına gitmeli.
    function test_SahipCekince_ParaSahibeGider() public {
        revert("TODO: bu testi yaz");
    }

    /// Fuzz: 0'dan büyük HER miktar doğru kaydedilmeli.
    /// İpucu: miktar = bound(miktar, 1, 100 ether); ile aralığı sınırla.
    function testFuzz_HerMiktarDogruKaydedilir(uint256 miktar) public {
        revert("TODO: bu testi yaz");
    }
}
