// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 3 (Notion 5.3) — AI'ın yazdığı kodu review et
    ---------------------------------------------------
    Bu kontratı bir AI asistanına şu prompt'la yazdırdık:

      "Kulüp için bir bağış havuzu kontratı yaz. Owner bir hedef ve bitiş zamanı
       belirlesin. Bitişe kadar herkes bağış yapabilsin. Bitişte hedefe
       ulaşıldıysa owner parayı çeksin; ulaşılamadıysa herkes kendi bağışını
       geri alabilsin. Bir de ilerleme yüzdesi fonksiyonu ekle."

    Kod derleniyor, düzgün görünüyor, yorumları bile var. Ama İÇİNDE 3 HATA VAR.
    AI kodunda en sık karşılaşılan türden hatalar: biri mantık, biri yetki/zaman,
    biri aritmetik.

    Görevin:
      1. Önce testleri çalıştırmadan kodu OKU ve hataları bulmaya çalış.
         Bulduklarını not al (AI_GUNLUGU.md'ye yazacaksın).
      2. Sonra testleri çalıştır:  forge test --match-path "test/bolum-3/*" -vv
      3. Hataları düzelt. Fonksiyon adlarını değiştirme.

    İpucu: "Spec'te ne yazıyordu?" sorusunu her fonksiyon için tek tek sor.
*/
contract AIBagisHavuzu {
    error SadeceOwner();
    error BagisSuresiBitti();
    error HenuzBitmedi();
    error HedefeUlasildi();
    error HedefeUlasilamadi();
    error IadeEdilecekBagisYok();
    error TransferBasarisiz();

    event BagisYapildi(address indexed bagisci, uint256 miktar);
    event ParaCekildi(uint256 miktar);
    event IadeEdildi(address indexed bagisci, uint256 miktar);

    address public immutable owner;
    uint256 public immutable hedef;
    uint64 public immutable bitis;
    uint256 public toplam;
    mapping(address => uint256) public bagislar;

    constructor(uint256 _hedef, uint64 _bitis) {
        owner = msg.sender;
        hedef = _hedef;
        bitis = _bitis;
    }

    /// Bitişe kadar herkes bağış yapabilir.
    function bagisYap() external payable {
        if (block.timestamp >= bitis) revert BagisSuresiBitti();
        bagislar[msg.sender] += msg.value;
        toplam += msg.value;
        emit BagisYapildi(msg.sender, msg.value);
    }

    /// Hedefe ulaşıldıysa owner parayı çeker.
    function cek() external {
        if (msg.sender != owner) revert SadeceOwner();
        if (toplam < hedef) revert HedefeUlasilamadi();

        uint256 miktar = address(this).balance;
        (bool ok,) = owner.call{value: miktar}("");
        if (!ok) revert TransferBasarisiz();
        emit ParaCekildi(miktar);
    }

    /// Hedefe ulaşılamadıysa bağışçı kendi bağışını geri alır.
    function iadeAl() external {
        if (block.timestamp < bitis) revert HenuzBitmedi();

        uint256 miktar = bagislar[msg.sender];
        if (miktar == 0) revert IadeEdilecekBagisYok();
        bagislar[msg.sender] = 0;

        (bool ok,) = msg.sender.call{value: miktar}("");
        if (!ok) revert TransferBasarisiz();
        emit IadeEdildi(msg.sender, miktar);
    }

    /// Hedefin yüzde kaçına ulaşıldı (0-100 arası, 100'ü geçebilir).
    function ilerlemeYuzdesi() external view returns (uint256) {
        return toplam / hedef * 100;
    }
}
