// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract AuthorizationManager {
    using ECDSA for bytes32;

    address public immutable signer;
    mapping(bytes32 => bool) public consumed;

    event AuthorizationConsumed(bytes32 authHash);

    constructor(address _signer) {
        signer = _signer;
    }

    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        uint256 chainId,
        bytes32 nonce,
        bytes calldata signature
    ) external returns (bool) {
        bytes32 hash = keccak256(
            abi.encodePacked(vault, recipient, amount, chainId, nonce)
        ).toEthSignedMessageHash();

        require(!consumed[hash], "Authorization already used");
        require(hash.recover(signature) == signer, "Invalid signature");

        consumed[hash] = true;
        emit AuthorizationConsumed(hash);

        return true;
    }
}
