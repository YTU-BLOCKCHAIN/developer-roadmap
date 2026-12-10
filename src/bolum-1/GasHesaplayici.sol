// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/*
    BÖLÜM 1 — Alıştırma: Gas Hesaplayıcı
    Konu: pure fonksiyon, wei birimi, "1 gwei" birim kısayolu.

    Step 2 Bölüm 1'de bir işlemin ücretini ETH cinsinden ondalıklı sayıyla
    hesaplamıştın: 21000 gas x 20 gwei = 0.00042 ETH.
    Solidity'de ondalıklı sayı yok, bu yüzden aynı hesabı WEI ile yapıyoruz:
    21000 x 20 gwei = 420_000_000_000_000 wei.

    İpucu: Solidity'de 1 gwei == 1_000_000_000 (10^9) wei, 1 ether == 10^18 wei.
    "20 gwei" yazamazsın (sabit değil) ama "gwei * 1 gwei" yazabilirsin.

    Test:  forge test --match-path "test/bolum-1/*"
*/
contract GasHesaplayici {
    /// Standart bir ETH transferinin harcadığı gas.
    uint256 public constant TRANSFER_GAS = 21_000;

    /// gwei cinsinden verilen değeri wei'ye çevirir.
    function gweiToWei(uint256 gwei_) public pure returns (uint256) {
        revert("TODO");
    }

    /// İşlem ücretini WEI cinsinden döndürür: gasMiktari x gasFiyati (gwei).
    function islemUcreti(uint256 gasMiktari, uint256 gasFiyatiGwei) public pure returns (uint256) {
        revert("TODO");
    }

    /// Verilen gas fiyatıyla standart bir ETH transferinin ücreti (wei).
    function transferUcreti(uint256 gasFiyatiGwei) external pure returns (uint256) {
        revert("TODO");
    }
}
