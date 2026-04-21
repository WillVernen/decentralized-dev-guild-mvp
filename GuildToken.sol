// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title GuildToken
 * @dev Token ERC-20 usado para recompensas e governança na Guilda.
 */
contract GuildToken is ERC20, Ownable {
    
    // Inicializa o token e define um supply inicial para testes
    constructor(address initialOwner) ERC20("GuildToken", "GLD") Ownable(initialOwner) {
        // Minta 1 milhão de tokens para o criador do contrato para facilitar testes e liquidez
        _mint(msg.sender, 1000000 * 10 ** decimals()); 
    }

    /**
     * @dev Função para criar novos tokens.
     * Será utilizada posteriormente pelo contrato de Staking para pagar os rendimentos.
     */
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}