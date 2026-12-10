// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 3 — Alıştırma 1: Açık Bul — Kasa
    Kulüp üyelerinin ETH yatırıp çekebildiği bir kasa. Çalışıyor gibi görünüyor
    ama içinde 3 GÜVENLİK AÇIĞI var.

    Önce testleri çalıştır:
        forge test --match-path "test/bolum-3/Kasa.t.sol" -vv
    Normal kullanım testleri yeşil; test_Acik1, test_Acik2, test_Acik3 kırmızı.
    Kırmızılar, saldırıların ŞU AN BAŞARILI olduğunu gösteriyor.

    Görevin: Kasa'yı düzelt. Saldırı testleri yeşile dönsün, normal kullanım
    testleri yeşil kalsın. Fonksiyon adlarını/parametrelerini DEĞİŞTİRME.
    İpuçları Notion 3.3'te (önce kendin dene).

    PR'da her açığı kendi cümlelerinle anlatacaksın: ne yanlıştı, saldırgan ne
    yapabiliyordu, nasıl kapattın.
*/
contract Kasa {
    address public sahip;
    mapping(address => uint256) public bakiyeler;

    constructor() {
        sahip = msg.sender;
    }

    /// Kasaya ETH yatır.
    function paraYatir() external payable {
        require(msg.value > 0, "Sifir yatirilamaz");
        bakiyeler[msg.sender] += msg.value;
    }

    /// Kendi yatırdığın ETH'nin tamamını geri çek.
    function paraCek() external {
        uint256 miktar = bakiyeler[msg.sender];
        require(miktar > 0, "Bakiye yok");

        (bool basarili,) = msg.sender.call{value: miktar}("");
        require(basarili, "Gonderim basarisiz");

        bakiyeler[msg.sender] = 0;
    }

    /// Kasanın sahibini değiştir.
    function sahibiDegistir(address yeniSahip) external {
        require(yeniSahip != address(0), "Gecersiz adres");
        sahip = yeniSahip;
    }

    /// Acil durumda kasadaki TÜM ETH'yi belirtilen adrese gönder. Sadece sahip.
    function acilCekim(address payable alici) external {
        require(tx.origin == sahip, "Sadece sahip");
        (bool basarili,) = alici.call{value: address(this).balance}("");
        require(basarili, "Gonderim basarisiz");
    }
}
