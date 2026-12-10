// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {EtkinlikYoklamasi} from "../../src/bolum-2/EtkinlikYoklamasi.sol";

/*
    BÖLÜM 2 (Notion 5.2) — AI ile kenar durum testleri
    Yoklama.t.sol'un kontrol ETMEDİĞİ 3 durumu bul ve AI'a test olarak yazdır.
    Ama önce durumları SEN bul; AI'a "test yaz" deme, "şu durumu test eden bir
    test yaz" de. Sonra AI'ın yazdığı testi oku ve gerçekten o durumu kontrol
    ettiğinden emin ol (Step 3.3'teki mutation testing).

    Fikir vermek için (bunları kullanmak zorunda değilsin):
      - Bir etkinliğin yoklaması başka bir etkinliği etkiliyor mu?
      - Boş kod ("") ile açılmış bir etkinlik nasıl davranıyor?
      - Fuzz: rastgele yanlış kodların hepsi reddediliyor mu?

    Test adlarını değiştirebilirsin; revert("TODO") satırlarını silmeyi unutma.
    Çalıştır:  forge test --match-path "test/bolum-2/YoklamaEkTestlerim.t.sol" -vv
*/
contract YoklamaEkTestlerim is Test {
    EtkinlikYoklamasi yoklama;
    address owner = makeAddr("owner");

    function setUp() public {
        vm.prank(owner);
        yoklama = new EtkinlikYoklamasi();
    }

    function test_EkDurum1() public {
        revert("TODO: kenar durum 1");
    }

    function test_EkDurum2() public {
        revert("TODO: kenar durum 2");
    }

    function testFuzz_EkDurum3(uint256 x) public {
        revert("TODO: kenar durum 3 (fuzz)");
    }
}
