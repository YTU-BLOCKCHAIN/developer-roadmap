// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 1 — Ziyaretçi Defteri
    ---------------------------
    Herkes deftere bir mesaj bırakabilir. Kontrat SON mesajı, onu YAZANI
    ve toplam kaç mesaj yazıldığını tutar. Her mesajda bir event atılır.

    Öğreneceklerin: state variable, function, visibility (public/external),
    view/pure, require ve custom error, event.

    Görevler (TODO yazan yerleri doldur):
      1. mesajYaz(string): boş mesajı reddet (BosMesaj hatası),
         280 karakterden uzununu reddet (MesajCokUzun hatası),
         sonMesaj, sonYazan ve mesajSayisi'ni güncelle, MesajYazildi event'ini at.
      2. mesajUzunlugu(string): verilen metnin byte uzunluğunu döndüren
         PURE bir fonksiyon. (İpucu: bytes(metin).length)
      3. defterBosMu(): hiç mesaj yazılmadıysa true döndüren VIEW fonksiyon.

    Test etmek için:  forge test --match-path "test/bolum1/*" -vv
*/
contract ZiyaretciDefteri {
    // ----- Hatalar -----
    error BosMesaj();
    error MesajCokUzun(uint256 uzunluk);

    // ----- Event -----
    event MesajYazildi(address indexed yazan, string mesaj, uint256 siraNo);

    // ----- Sabitler -----
    uint256 public constant MAKS_UZUNLUK = 280;

    // ----- Durum değişkenleri (state) -----
    string public sonMesaj;
    address public sonYazan;
    uint256 public mesajSayisi;

    function mesajYaz(string calldata mesaj) external {
        // TODO 1
    }

    function mesajUzunlugu(string calldata metin) public pure returns (uint256) {
        // TODO 2
    }

    function defterBosMu() external view returns (bool) {
        // TODO 3
    }
}
