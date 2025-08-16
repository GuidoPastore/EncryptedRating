// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {FHE, euint8, euint64, externalEuint8} from "@fhevm/solidity/lib/FHE.sol";
import {SepoliaConfig} from "@fhevm/solidity/config/ZamaConfig.sol";

contract EncryptedRating is SepoliaConfig {
    address public owner;

    euint64 private _sum;
    euint64 private _count;

    event RatingSubmitted(address indexed user);
    event Reset(address indexed by, uint256 timestamp);

    constructor() {
        owner = msg.sender;
        _sum = FHE.asEuint64(0);
        _count = FHE.asEuint64(0);
        // Разрешаем контракту переиспользовать созданные в конструкторе шифротексты
        FHE.allowThis(_sum);
        FHE.allowThis(_count);
    }

    function submitRating(externalEuint8 extRating, bytes calldata proof) external {
        euint8 rating = FHE.fromExternal(extRating, proof);

        _sum   = FHE.add(_sum,   FHE.asEuint64(rating));
        _count = FHE.add(_count, FHE.asEuint64(1));

        // Обновили — снова даём себе право переиспользовать в следующих транзакциях
        FHE.allowThis(_sum);
        FHE.allowThis(_count);

        // По желанию — доступ отправителю для user-decrypt
        FHE.allow(_sum, msg.sender);
        FHE.allow(_count, msg.sender);

        emit RatingSubmitted(msg.sender);
    }

    function getSum() external view returns (euint64) { return _sum; }
    function getCount() external view returns (euint64) { return _count; }

    // Заменяет старый makePublic. Полный сброс. Только владелец.
    function reset() external {
        require(msg.sender == owner, "Not owner");
        _sum = FHE.asEuint64(0);
        _count = FHE.asEuint64(0);
        // И снова — право контракту на дальнейшее использование
        FHE.allowThis(_sum);
        FHE.allowThis(_count);
        emit Reset(msg.sender, block.timestamp);
    }
}