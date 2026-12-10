// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 2 — Alıştırma: Üye Kaydı
    Konu: struct, mapping, array, constructor, modifier.

    - constructor: owner'ı deploy eden adres yap.
    - sadeceOwner modifier'ı: çağıran owner değilse SadeceOwner hatası.
    - kayitOl(ad): boş adı reddet (BosAd), aynı adres iki kez kayıt olamaz
      (ZatenKayitli). Üyeyi uyeler mapping'ine ve uyeListesi dizisine ekle,
      UyeKaydoldu event'ini yayınla.
    - uyeyiPasifYap(uye): SADECE owner çağırabilmeli. Modifier'ı fonksiyona
      SEN ekleyeceksin. Kayıtlı olmayan adres için KayitliDegil hatası.
    - kayitliMi, aktifMi, uyeSayisi: view fonksiyonlar.

    ⚠️ Mapping tuzağı: Kayıtlı olmayan bir adresi okursan hata almazsın, sıfır
    değerli bir Uye gelir. "Kayıtlı mı?" sorusunu kayitZamani != 0 ile cevapla.

    Test:  forge test --match-path "test/bolum-2/*"
*/
contract UyeKaydi {
    struct Uye {
        string ad;
        uint256 kayitZamani; // block.timestamp
        bool aktif;
    }

    error SadeceOwner();
    error BosAd();
    error ZatenKayitli();
    error KayitliDegil();

    event UyeKaydoldu(address indexed uye, string ad);
    event UyePasifYapildi(address indexed uye);

    address public immutable owner;
    mapping(address => Uye) public uyeler;
    address[] public uyeListesi;

    constructor() {
        owner = address(0); // TODO: bu satırı düzelt
    }

    modifier sadeceOwner() {
        revert("TODO");
        _;
    }

    function kayitOl(string calldata ad) external {
        revert("TODO");
    }

    // TODO: Bu fonksiyonu sadece owner çağırabilmeli. Modifier'ı ekle.
    function uyeyiPasifYap(address uye) external {
        revert("TODO");
    }

    function kayitliMi(address kisi) public view returns (bool) {
        revert("TODO");
    }

    function aktifMi(address kisi) external view returns (bool) {
        revert("TODO");
    }

    function uyeSayisi() external view returns (uint256) {
        revert("TODO");
    }
}
