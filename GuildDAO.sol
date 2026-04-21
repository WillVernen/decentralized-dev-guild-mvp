// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/IERC721.sol";

/**
 * @title GuildDAO
 * @dev DAO simplificada para membros da guilda.
 */
contract GuildDAO {
    IERC721 public devBadgeNFT;

    struct Proposal {
        string description;
        uint256 votesFor;
        uint256 votesAgainst;
        bool isActive;
    }

    Proposal[] public proposals;
    
    // Mapeamento para garantir que um usuário não vote duas vezes na mesma proposta
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    // Construtor recebe o endereço do contrato do NFT
    constructor(address _devBadgeAddress) {
        devBadgeNFT = IERC721(_devBadgeAddress);
    }

    // Modificador: Apenas quem tem o NFT da guilda pode interagir
    modifier onlyMember() {
        require(devBadgeNFT.balanceOf(msg.sender) > 0, "Acesso negado: Requer DevBadge NFT");
        _;
    }

    /**
     * @dev Cria uma nova proposta na DAO.
     */
    function createProposal(string memory _description) external onlyMember {
        proposals.push(Proposal({
            description: _description,
            votesFor: 0,
            votesAgainst: 0,
            isActive: true
        }));
    }

    /**
     * @dev Vota em uma proposta existente.
     */
    function vote(uint256 _proposalId, bool _support) external onlyMember {
        require(_proposalId < proposals.length, "Proposta nao existe");
        require(proposals[_proposalId].isActive, "Proposta ja foi encerrada");
        require(!hasVoted[_proposalId][msg.sender], "Voce ja votou nesta proposta");

        hasVoted[_proposalId][msg.sender] = true;

        if (_support) {
            proposals[_proposalId].votesFor++;
        } else {
            proposals[_proposalId].votesAgainst++;
        }
    }
}