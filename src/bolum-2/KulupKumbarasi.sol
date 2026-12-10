// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 2 — Mini proje: Kulüp Kumbarası
    Herkes ETH bağışlayabilir; parayı SADECE owner çekebilir.
    (Videodaki Fund Me'nin sadeleştirilmiş hali: dolar yerine ETH ile alt sınır.)

    Yeni kavramlar: payable, msg.value, address(this).balance, receive(),
    immutable, constant, call ile ETH göndermek.

    - constructor: owner = deploy eden.
    - sadeceOwner: çağıran owner değilse SadeceOwner.
    - bagisYap(): MIN_BAGIS'ten az bağışı reddet: BagisCokDusuk(gelen, MIN_BAGIS).
      Bağışı bagislar mapping'ine ve toplamBagis'e ekle. Kişi İLK kez bağış
      yapıyorsa bagiscilar dizisine ekle (aynı kişi iki kez eklenmemeli!).
      BagisYapildi event'ini yayınla.
    - receive(): Kontrata doğrudan ETH gönderilirse de bağış sayılsın.
    - cek(): sadece owner. Kontrattaki TÜM ETH'yi owner'a gönder.
      Bakiye 0 ise CekilecekParaYok. Gönderim başarısızsa TransferBasarisiz.
      ParaCekildi event'ini yayınla.
    - bagisciSayisi(): kaç farklı kişi bağış yaptı.

    Test:  forge test --match-path "test/bolum-2/*"
*/
contract KulupKumbarasi {
    error SadeceOwner();
    error BagisCokDusuk(uint256 gelen, uint256 minimum);
    error CekilecekParaYok();
    error TransferBasarisiz();

    event BagisYapildi(address indexed bagisci, uint256 miktar);
    event ParaCekildi(address indexed owner, uint256 miktar);

    uint256 public constant MIN_BAGIS = 0.001 ether;
    address public immutable owner;

    mapping(address => uint256) public bagislar; // kişi => toplam bağışı
    address[] public bagiscilar; // bağış yapmış herkes (tekrarsız)
    uint256 public toplamBagis; // bugüne kadar gelen toplam bağış (wei)

    constructor() {
        owner = address(0); // TODO: bu satırı düzelt
    }

    modifier sadeceOwner() {
        revert("TODO");
        _;
    }

    function bagisYap() public payable {
        revert("TODO");
    }

    receive() external payable {
        revert("TODO");
    }

    function cek() external sadeceOwner {
        revert("TODO");
    }

    function bagisciSayisi() external view returns (uint256) {
        revert("TODO");
    }
}
