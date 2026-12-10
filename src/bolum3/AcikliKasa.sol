// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 3 — Açıklı Kasa
    ---------------------
    Bu kontrat ÇALIŞIYOR ama içinde 3 güvenlik açığı var. Gerçek hayatta
    milyonlarca dolar bu tür hatalar yüzünden kayboldu.

    Önce testleri çalıştır:  forge test --match-path "test/bolum3/AcikliKasa.t.sol" -vv
    Kırmızı çıkan her test, bir saldırının BAŞARILI olduğunu gösteriyor.
    Görevin: kontratı düzelt, saldırıların hepsi başarısız olsun (testler yeşil).

    İpuçları (önce kendin bulmaya çalış):
      - Açık 1 → cek() fonksiyonu. Anahtar kelime: reentrancy,
        checks-effects-interactions.
      - Açık 2 → sahipDegistir(). Anahtar kelime: access control.
      - Açık 3 → acilDurumCek(). Anahtar kelime: tx.origin vs msg.sender.

    Kural: Fonksiyon adlarını ve parametrelerini DEĞİŞTİRME, sadece içlerini düzelt.
    Her düzeltmenin yanına neden öyle yaptığını açıklayan bir yorum yaz;
    review'da soracağız.
*/
contract AcikliKasa {
    address public sahip;
    mapping(address => uint256) public bakiyeler;

    constructor() {
        sahip = msg.sender;
    }

    /// Herkes kasaya ETH yatırabilir.
    function yatir() external payable {
        require(msg.value > 0, "Sifir yatirilamaz");
        bakiyeler[msg.sender] += msg.value;
    }

    /// Kişi kendi yatırdığı ETH'nin tamamını geri çeker.
    function cek() external {
        uint256 miktar = bakiyeler[msg.sender];
        require(miktar > 0, "Bakiye yok");

        (bool ok,) = msg.sender.call{value: miktar}("");
        require(ok, "Gonderim basarisiz");

        bakiyeler[msg.sender] = 0;
    }

    /// Kasanın sahibini değiştirir.
    function sahipDegistir(address yeniSahip) external {
        require(yeniSahip != address(0), "Gecersiz adres");
        sahip = yeniSahip;
    }

    /// Acil durumda kasadaki TÜM parayı belirtilen adrese gönderir. Sadece sahip.
    function acilDurumCek(address payable alici) external {
        require(tx.origin == sahip, "Sadece sahip");
        (bool ok,) = alici.call{value: address(this).balance}("");
        require(ok, "Gonderim basarisiz");
    }
}
