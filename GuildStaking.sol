// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

// Interface simplificada do Chainlink para pegar o preço do ETH/USD
interface AggregatorV3Interface {
    function latestRoundData() external view returns (uint80, int256, uint256, uint256, uint80);
}

/**
 * @title GuildStaking
 * @dev Contrato de staking com proteção contra reentrância e leitura de Oráculo.
 */
contract GuildStaking is ReentrancyGuard {
    IERC20 public stakingToken;
    AggregatorV3Interface internal priceFeed;

    mapping(address => uint256) public balances;
    
    // Construtor recebe o endereço do Token ERC-20 e do Oráculo Chainlink (Sepolia ETH/USD)
    constructor(address _stakingToken, address _priceFeed) {
        stakingToken = IERC20(_stakingToken);
        // Endereço do feed ETH/USD na Sepolia: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        priceFeed = AggregatorV3Interface(_priceFeed);
    }

    /**
     * @dev Função para obter o preço atual do ETH via Chainlink
     */
    function getLatestEthPrice() public view returns (int) {
        ( , int price, , , ) = priceFeed.latestRoundData();
        return price; // Retorna com 8 casas decimais
    }

    /**
     * @dev Deposita tokens no contrato.
     */
    function stake(uint256 _amount) external nonReentrant {
        require(_amount > 0, "Quantidade deve ser maior que zero");
        
        // Transfere os tokens do usuário para este contrato
        stakingToken.transferFrom(msg.sender, address(this), _amount);
        balances[msg.sender] += _amount;
    }

    /**
     * @dev Saca os tokens depositados. Protegido contra Reentrancy.
     */
    function withdraw(uint256 _amount) external nonReentrant {
        require(balances[msg.sender] >= _amount, "Saldo insuficiente");
        
        balances[msg.sender] -= _amount;
        stakingToken.transfer(msg.sender, _amount);
    }
}