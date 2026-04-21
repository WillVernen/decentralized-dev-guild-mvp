// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title DevBadge
 * @dev NFT de acesso para a Decentralized Dev Guild.
 */
contract DevBadge is ERC721, Ownable {
    uint256 private _nextTokenId;

    // Inicializa o contrato passando o criador como dono inicial
    constructor(address initialOwner) ERC721("DevBadge", "DBDG") Ownable(initialOwner) {}

    /**
     * @dev Função para cunhar (mintar) um novo crachá para um membro.
     * Apenas o dono do contrato (Ownable) pode executar esta função.
     */
    function safeMint(address to) public onlyOwner {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
    }
    
    /**
     * @dev Retorna o total de badges emitidos (útil para o frontend).
     */
    function totalSupply() public view returns (uint256) {
        return _nextTokenId;
    }
}