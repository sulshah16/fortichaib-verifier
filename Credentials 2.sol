// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// Non-transferable credential registry: only SHA-256 fingerprints go on-chain.
contract Credentials {
    address public immutable owner = msg.sender;
    mapping(address => bool) public isInstitution;
    mapping(bytes32 => address) public issuer;
    mapping(bytes32 => bool) public revoked;

    event Issued(bytes32 indexed hash, address indexed by);
    event Revoked(bytes32 indexed hash);

    function setInstitution(address who, bool allowed) external {
        require(msg.sender == owner, "not owner");
        isInstitution[who] = allowed;
    }

    function issue(bytes32 hash) external {
        require(isInstitution[msg.sender], "not institution");
        require(issuer[hash] == address(0), "already issued");
        issuer[hash] = msg.sender;
        emit Issued(hash, msg.sender);
    }

    function revoke(bytes32 hash) external {
        require(issuer[hash] == msg.sender, "not issuer");
        revoked[hash] = true;
        emit Revoked(hash);
    }

    function verify(bytes32 hash) external view returns (address, bool) {
        return (issuer[hash], revoked[hash]);
    }
}
