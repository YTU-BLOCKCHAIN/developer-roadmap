// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 1 — Mini proje: Ziyaretçi Defteri
    Herkes deftere mesaj bırakabilir. Kontrat SON mesajı, onu YAZANI ve
    toplam mesaj sayısını tutar. Her mesajda MesajBirakildi event'i yayınlanır.

    Yeni kavram: msg.sender — fonksiyonu çağıran adres.

    mesajBirak(mesaj):
      - Boş mesajı reddet: BosMesaj
      - 280 karakterden (byte) uzun mesajı reddet: MesajCokUzun(uzunluk)
      - sonMesaj, sonYazan ve mesajSayisi'ni güncelle
      - MesajBirakildi(yazan, mesaj, sira) event'ini yayınla. İlk mesajın sırası 1.

    İpucu: bir string'in uzunluğu: bytes(mesaj).length

    Test:  forge test --match-path "test/bolum-1/*"
*/
contract ZiyaretciDefteri {
    error BosMesaj();
    error MesajCokUzun(uint256 uzunluk);

    event MesajBirakildi(address indexed yazan, string mesaj, uint256 sira);

    uint256 public constant MAKS_UZUNLUK = 280;

    string public sonMesaj;
    address public sonYazan;
    uint256 public mesajSayisi;

    function mesajBirak(string calldata mesaj) external {
        revert("TODO");
    }
}
