// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {AcikliKasa} from "../../src/bolum3/AcikliKasa.sol";

/// Reentrancy saldırganı: cek() ETH gönderirken receive() içinden tekrar cek() çağırır.
contract ReentrancySaldirgani {
    AcikliKasa public kasa;
    uint256 public tekrarSayisi;

    constructor(AcikliKasa _kasa) {
        kasa = _kasa;
    }

    function saldir() external payable {
        kasa.yatir{value: msg.value}();
        kasa.cek();
    }

    receive() external payable {
        // Kasada hâlâ para varsa ve çok uzamadıysa tekrar çek.
        if (address(kasa).balance >= 1 ether && tekrarSayisi < 10) {
            tekrarSayisi++;
            kasa.cek();
        }
    }
}

/// tx.origin saldırganı: Sahibi "ödül al" diye kandırıp kasayı boşaltan sahte kontrat.
contract SahteOdulKontrati {
    AcikliKasa public kasa;
    address payable public saldirgan;

    constructor(AcikliKasa _kasa, address payable _saldirgan) {
        kasa = _kasa;
        saldirgan = _saldirgan;
    }

    function odulAl() external {
        // Sahip bu fonksiyonu çağırdığında tx.origin == sahip olur.
        kasa.acilDurumCek(saldirgan);
    }
}

/// Bu dosyayı DEĞİŞTİRME. Her test bir saldırıyı dener; saldırı BAŞARISIZ olmalı.
contract AcikliKasaTest is Test {
    AcikliKasa kasa;
    address sahip = makeAddr("sahip");
    address ayse = makeAddr("ayse");
    address payable saldirgan = payable(makeAddr("saldirgan"));

    function setUp() public {
        vm.prank(sahip);
        kasa = new AcikliKasa();

        // Masum kullanıcılar kasaya 5 ETH yatırıyor.
        vm.deal(ayse, 5 ether);
        vm.prank(ayse);
        kasa.yatir{value: 5 ether}();

        vm.deal(saldirgan, 1 ether);
    }

    // ---------- Normal kullanım bozulmamalı ----------

    function test_NormalYatirVeCek_Calisir() public {
        uint256 once = ayse.balance;
        vm.prank(ayse);
        kasa.cek();
        assertEq(ayse.balance, once + 5 ether, "Ayse parasini geri alamadi");
        assertEq(kasa.bakiyeler(ayse), 0);
    }

    function test_SahipAcilDurumdaCekebilir() public {
        vm.prank(sahip, sahip);
        kasa.acilDurumCek(payable(sahip));
        assertEq(sahip.balance, 5 ether);
    }

    function test_SahipSahipligiDevredebilir() public {
        vm.prank(sahip);
        kasa.sahipDegistir(ayse);
        assertEq(kasa.sahip(), ayse);
    }

    // ---------- Açık 1: Reentrancy ----------

    function test_Acik1_ReentrancySaldirisi_Basarisiz() public {
        ReentrancySaldirgani kotuKontrat = new ReentrancySaldirgani(kasa);

        vm.prank(saldirgan);
        try kotuKontrat.saldir{value: 1 ether}() {} catch {}

        assertLe(address(kotuKontrat).balance, 1 ether, "Saldirgan kendi yatirdigindan fazlasini cekti: REENTRANCY ACIGI");
        assertGe(address(kasa).balance, 5 ether, "Masum kullanicilarin parasi calindi");
    }

    // ---------- Açık 2: Access control ----------

    function test_Acik2_YabanciSahipligiAlamaz() public {
        vm.prank(saldirgan);
        vm.expectRevert();
        kasa.sahipDegistir(saldirgan);
    }

    // ---------- Açık 3: tx.origin ----------

    function test_Acik3_SahteKontratKasayiBosaltamaz() public {
        SahteOdulKontrati tuzak = new SahteOdulKontrati(kasa, saldirgan);

        // Sahip tuzak kontratı çağırıyor (msg.sender = sahip, tx.origin = sahip).
        vm.prank(sahip, sahip);
        try tuzak.odulAl() {} catch {}

        assertEq(saldirgan.balance, 1 ether, "Saldirgan kasayi bosaltti: TX.ORIGIN ACIGI");
        assertEq(address(kasa).balance, 5 ether);
    }
}
