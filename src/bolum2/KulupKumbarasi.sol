// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 2 — Kulüp Kumbarası
    -------------------------
    Herkes kumbaraya ETH bağışlayabilir. Kontrat kimin ne kadar bağışladığını
    tutar. Parayı SADECE kumbarayı deploy eden kişi (sahip) çekebilir.

    Öğreneceklerin: mapping, struct, array, msg.sender, msg.value,
    modifier, owner kavramı, payable, ETH gönderme (call).

    Görevler:
      1. constructor: sahip'i deploy eden adres yap.
      2. sadeceSahip modifier'ı: çağıran sahip değilse YetkisizErisim hatası.
      3. bagisYap(): 0 ETH'yi reddet (SifirBagis). Bağışı bagislar mapping'ine
         ekle. Kişi İLK kez bağış yapıyorsa bagiscilar dizisine ekle (aynı kişi
         iki kez eklenmesin). kayitlar dizisine bir BagisKaydi ekle.
         BagisAlindi event'ini at.
      4. receive(): kontrata doğrudan ETH gönderilirse de bağış sayılsın.
      5. cek(miktar): sadece sahip. Kontrat bakiyesinden fazlasını isterse
         YetersizBakiye hatası. ETH'yi sahibe gönder, başarısızsa GonderimBasarisiz.
         ParaCekildi event'ini at.
      6. bagisciSayisi() ve toplamBakiye() view fonksiyonları.

    Test etmek için:  forge test --match-path "test/bolum2/*" -vv
*/
contract KulupKumbarasi {
    // ----- Hatalar -----
    error YetkisizErisim();
    error SifirBagis();
    error YetersizBakiye(uint256 istenen, uint256 mevcut);
    error GonderimBasarisiz();

    // ----- Event'ler -----
    event BagisAlindi(address indexed bagisci, uint256 miktar);
    event ParaCekildi(address indexed sahip, uint256 miktar);

    // ----- Struct -----
    struct BagisKaydi {
        address bagisci;
        uint256 miktar;
        uint256 zaman; // block.timestamp
    }

    // ----- Durum -----
    address public sahip;
    mapping(address => uint256) public bagislar; // kişi => toplam bağışı
    address[] public bagiscilar; // bağış yapmış herkes (tekrar yok)
    BagisKaydi[] public kayitlar; // her bağışın kaydı

    constructor() {
        // TODO 1
    }

    modifier sadeceSahip() {
        // TODO 2
        _;
    }

    function bagisYap() public payable {
        // TODO 3
    }

    receive() external payable {
        // TODO 4
    }

    function cek(uint256 miktar) external sadeceSahip {
        // TODO 5
    }

    function bagisciSayisi() external view returns (uint256) {
        // TODO 6
    }

    function toplamBakiye() external view returns (uint256) {
        // TODO 6
    }

    function kayitSayisi() external view returns (uint256) {
        return kayitlar.length;
    }
}
