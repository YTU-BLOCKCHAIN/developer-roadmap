// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 1 — Alıştırma: Sayaç
    Konu: state variable, custom error ile hata fırlatma.

    - artir(): sayıyı 1 artırır.
    - azalt(): sayıyı 1 azaltır. Sayı zaten 0 ise SifirdanAzaltilamaz hatası verir.
    - sifirla(): sayıyı 0 yapar.

    Her fonksiyondaki revert("TODO"); satırını sil ve kendi kodunu yaz.
    Fonksiyon adlarını ve parametrelerini DEĞİŞTİRME; testler onlara bağlı.

    Test:  forge test --match-path "test/bolum-1/*"
*/
contract Sayac {
    error SifirdanAzaltilamaz();

    uint256 public sayi;

    function artir() external {
        revert("TODO");
    }

    function azalt() external {
        revert("TODO");
    }

    function sifirla() external {
        revert("TODO");
    }
}
