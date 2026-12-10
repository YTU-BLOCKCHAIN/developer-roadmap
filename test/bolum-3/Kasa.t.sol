// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Kasa} from "../../src/bolum-3/Kasa.sol";

/// SALDIRGAN 1 — Reentrancy:
/// paraCek() ETH gönderdiği an bu kontratın receive() fonksiyonu çalışır.
/// receive() içinden tekrar paraCek() çağırır; bakiye henüz sıfırlanmadığı için
/// kasa aynı parayı tekrar tekrar öder.
contract ReentrancySaldirgani {
    Kasa public kasa;
    uint256 public tur;

    constructor(Kasa _kasa) {
        kasa = _kasa;
    }

    function saldir() external payable {
        kasa.paraYatir{value: msg.value}();
        kasa.paraCek();
    }

    receive() external payable {
        if (address(kasa).balance >= 1 ether && tur < 10) {
            tur++;
            kasa.paraCek();
        }
    }
}

/// SALDIRGAN 2 — tx.origin:
/// Kasa sahibine "hediye kazandın, al" diye gönderilen sahte bir kontrat.
/// Sahip hediyeAl()'ı çağırdığında tx.origin == sahip olur ve bu kontrat
/// sahibin adına acilCekim'i çağırır.
contract SahteHediye {
    Kasa public kasa;
    address payable public saldirgan;

    constructor(Kasa _kasa, address payable _saldirgan) {
        kasa = _kasa;
        saldirgan = _saldirgan;
    }

    function hediyeAl() external {
        kasa.acilCekim(saldirgan);
    }
}

/// Bu dosyayı DEĞİŞTİRME.
contract KasaTest is Test {
    Kasa kasa;
    address sahip = makeAddr("sahip");
    address ayse = makeAddr("ayse");
    address payable saldirgan = payable(makeAddr("saldirgan"));

    function setUp() public {
        vm.prank(sahip);
        kasa = new Kasa();

        // Masum üyeler kasaya 5 ETH yatırıyor.
        vm.deal(ayse, 5 ether);
        vm.prank(ayse);
        kasa.paraYatir{value: 5 ether}();

        vm.deal(saldirgan, 1 ether);
    }

    // ---------- Normal kullanım: baştan yeşil, düzeltmeden sonra da yeşil kalmalı ----------

    function test_NormalYatirVeCek() public {
        vm.prank(ayse);
        kasa.paraCek();
        assertEq(ayse.balance, 5 ether);
        assertEq(kasa.bakiyeler(ayse), 0);
    }

    function test_SahipAcilCekimYapabilir() public {
        vm.prank(sahip, sahip);
        kasa.acilCekim(payable(sahip));
        assertEq(sahip.balance, 5 ether);
    }

    function test_SahipSahipligiDevredebilir() public {
        vm.prank(sahip);
        kasa.sahibiDegistir(ayse);
        assertEq(kasa.sahip(), ayse);
    }

    // ---------- Saldırılar: hepsi BAŞARISIZ olmalı ----------

    /// Açık 1 — Yetki: Yabancı biri kasanın sahibi olamamalı.
    function test_Acik1_YabanciSahipOlamaz() public {
        vm.prank(saldirgan);
        try kasa.sahibiDegistir(saldirgan) {} catch {}
        assertEq(kasa.sahip(), sahip, "Saldirgan kasanin sahibi oldu: YETKI ACIGI");
    }

    /// Açık 2 — Reentrancy: Saldırgan kendi yatırdığından fazlasını çekememeli.
    function test_Acik2_Reentrancy() public {
        ReentrancySaldirgani kotu = new ReentrancySaldirgani(kasa);
        vm.prank(saldirgan);
        try kotu.saldir{value: 1 ether}() {} catch {}

        assertLe(address(kotu).balance, 1 ether, "Saldirgan yatirdigindan fazlasini cekti: REENTRANCY ACIGI");
        assertGe(address(kasa).balance, 5 ether, "Masum uyelerin parasi calindi");
    }

    /// Açık 3 — tx.origin: Sahibi kandıran sahte kontrat kasayı boşaltamamalı.
    function test_Acik3_TxOrigin() public {
        SahteHediye tuzak = new SahteHediye(kasa, saldirgan);
        vm.prank(sahip, sahip); // msg.sender = sahip, tx.origin = sahip
        try tuzak.hediyeAl() {} catch {}

        assertEq(saldirgan.balance, 1 ether, "Sahte kontrat kasayi bosaltti: TX.ORIGIN ACIGI");
        assertEq(address(kasa).balance, 5 ether);
    }
}
