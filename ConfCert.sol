// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ConfCert {

    uint public certificateCount = 1000;

    struct Certificate {
        uint id;
        string ipfsHash;
    }

    mapping(uint => Certificate) public certificates;

    function issueCertificate(string memory _ipfsHash) public {

        certificateCount++;

        certificates[certificateCount] = Certificate(
            certificateCount,
            _ipfsHash
        );
    }

    function getCertificate(uint _id)
        public
        view
        returns (uint, string memory)
    {
        Certificate memory cert = certificates[_id];

        return (cert.id, cert.ipfsHash);
    }
}
