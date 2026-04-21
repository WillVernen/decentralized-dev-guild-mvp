# Decentralized Dev Guild (MVP)

Este repositório contém o Produto Mínimo Viável (MVP) de um protocolo Web3 desenvolvido como projeto final da Fase 2 Avançada da Residência em TIC 29 (Web 3.0 - Smart Contracts).

## 📌 Descrição do Problema e Solução
Comunidades online de desenvolvedores enfrentam dificuldades para recompensar engajamento e ter um sistema de governança justo. A **Decentralized Dev Guild** resolve isso atrelando a participação ativa (via NFT de membro) a um ecossistema de recompensas estável (Staking protegido por Oráculo Chainlink) e poder de decisão descentralizado (DAO).

## 🏗️ Arquitetura dos Contratos
O projeto foi modularizado para evitar contratos monolíticos e garantir maior segurança:
1. **DevBadge (ERC-721):** Credencial de acesso (NFT).
2. **GuildToken (ERC-20):** Token utilitário e de recompensa.
3. **GuildStaking:** Lógica de rendimentos com proteção contra reentrância e integração ao Oráculo (Chainlink ETH/USD).
4. **GuildDAO:** Sistema de governança exclusivo para detentores do DevBadge.

## 🚀 Deploy na Testnet (Sepolia)
Os contratos foram devidamente publicados na rede Ethereum Sepolia.
* **GuildToken:** `[0xbc9393e2ea0a9466f1aa49d9d59df6abe5ba800d]`
* **DevBadge:** `[0xd4975b4b5f89623cffedab58c54d4f1eb48a62cb]`
* **GuildStaking:** `[0xbd3f51195199efa04fbe5a6636305c35c00d0862]`
* **GuildDAO:** `[0xffad5b54cd66c55743c5b6c7b64a5facbcab7bfc]`

## ⚙️ Como executar o script de Demonstração (Web3)
Um script simulando um backend Web3 foi criado usando `ethers.js` para demonstrar o fluxo de Mint, Stake e Votação.

1. Instale as dependências:
   ```bash
   npm install ethers