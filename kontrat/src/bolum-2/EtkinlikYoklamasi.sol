// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 2 (Notion 5.2) — Etkinlik Yoklaması
    Bu kontratı AI ile yazıyorsun. Ama önce bu açıklamayı ve testleri
    (test/bolum-2/Yoklama.t.sol) OKU, sonra AI'a plan yaptır, sonra kod.

    SPEC
    ----
    Kulüp etkinliklerinde yoklama alınır. Owner etkinlik açar ve bir yoklama
    kodu belirler; kodun kendisini değil keccak256 hash'ini kontrata yazar.
    Etkinliğe gelen üye, kodu girerek yoklama verir.

    etkinlikOlustur(ad, kodHash, bitis) → etkinlik id (1'den başlar)
      - Sadece owner (SadeceOwner)
      - bitis şu andan sonra olmalı (GecersizBitis)
      - EtkinlikOlusturuldu(id, ad, bitis) event'i

    yoklamaVer(id, kod)
      - Etkinlik yoksa EtkinlikYok
      - bitis geçtiyse YoklamaKapandi (bitis anı dahil kapalı: block.timestamp >= bitis)
      - keccak256(bytes(kod)) kodHash'e eşit değilse YanlisKod
      - Aynı kişi ikinci kez yoklama veremez (ZatenKatildin)
      - Katılımcı sayısını ve kişinin toplam katılımını artır
      - YoklamaVerildi(id, katilimci) event'i

    Fonksiyon/değişken/hata adlarını DEĞİŞTİRME, testler onlara bağlı.

    Test:  forge test --match-path "test/bolum-2/*" -vv
*/
contract EtkinlikYoklamasi {
    error SadeceOwner();
    error GecersizBitis();
    error EtkinlikYok();
    error YoklamaKapandi();
    error YanlisKod();
    error ZatenKatildin();

    event EtkinlikOlusturuldu(uint256 indexed id, string ad, uint64 bitis);
    event YoklamaVerildi(uint256 indexed id, address indexed katilimci);

    struct Etkinlik {
        string ad;
        bytes32 kodHash;
        uint64 bitis;
        uint256 katilimciSayisi;
    }

    address public immutable owner;
    uint256 public etkinlikSayisi;
    mapping(uint256 => Etkinlik) public etkinlikler;
    mapping(uint256 => mapping(address => bool)) public katildiMi;
    mapping(address => uint256) public toplamKatilim;

    constructor() {
        owner = msg.sender;
    }

    function etkinlikOlustur(string calldata ad, bytes32 kodHash, uint64 bitis) external returns (uint256 id) {
        revert("TODO");
    }

    function yoklamaVer(uint256 id, string calldata kod) external {
        revert("TODO");
    }
}
