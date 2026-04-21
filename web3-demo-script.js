// Arquivo: script-integracao.js
const { ethers } = require("ethers");

// 1. Configuração de Conexão com a Rede Sepolia
// (Substitua pela sua URL do Alchemy/Infura e sua Chave Privada)
const provider = new ethers.JsonRpcProvider("https://eth-sepolia.g.alchemy.com/v2/gTdQeHELGpBiwIHW4eLXU");
const wallet = new ethers.Wallet("SUA_CHAVE_PRIVADA_AQUI", provider);

// 2. Endereços dos Contratos (Substitua pelos seus após o deploy)
const DEV_BADGE_ADDRESS = "0xSeuEnderecoNFT";
const GUILD_TOKEN_ADDRESS = "0xSeuEnderecoToken";
const GUILD_STAKING_ADDRESS = "0xSeuEnderecoStaking";
const GUILD_DAO_ADDRESS = "0xSeuEnderecoDAO";

// 3. ABIs Simplificadas (Apenas as funções que vamos usar)
const devBadgeABI = ["function safeMint(address to) public"];
const tokenABI = ["function approve(address spender, uint256 value) public returns (bool)"];
const stakingABI = ["function stake(uint256 _amount) external"];
const daoABI = ["function vote(uint256 _proposalId, bool _support) external"];

async function executarFluxoWeb3() {
    console.log("Iniciando Integração Web3 - Decentralized Dev Guild...");

    // Instanciando os contratos
    const devBadge = new ethers.Contract(DEV_BADGE_ADDRESS, devBadgeABI, wallet);
    const token = new ethers.Contract(GUILD_TOKEN_ADDRESS, tokenABI, wallet);
    const staking = new ethers.Contract(GUILD_STAKING_ADDRESS, stakingABI, wallet);
    const dao = new ethers.Contract(GUILD_DAO_ADDRESS, daoABI, wallet);

    try {
        // Ação 1: Mint de NFT (Crachá)
        console.log("1. Mintando DevBadge...");
        const txMint = await devBadge.safeMint(wallet.address);
        await txMint.wait();
        console.log(`NFT Mintado! Hash: ${txMint.hash}`);

        // Ação 2: Stake de Tokens
        console.log("2. Realizando Stake de Tokens...");
        const amountToStake = ethers.parseUnits("100", 18); // 100 Tokens
        
        // Primeiro precisamos aprovar o contrato de staking a gastar nossos tokens
        const txApprove = await token.approve(GUILD_STAKING_ADDRESS, amountToStake);
        await txApprove.wait();
        
        // Agora fazemos o stake
        const txStake = await staking.stake(amountToStake);
        await txStake.wait();
        console.log(`Stake realizado com sucesso! Hash: ${txStake.hash}`);

        // Ação 3: Votação na DAO
        console.log("3. Votando na Proposta #0...");
        // Assumindo que a proposta 0 já foi criada. Votando 'true' (a favor).
        const txVote = await dao.vote(0, true);
        await txVote.wait();
        console.log(`Voto computado! Hash: ${txVote.hash}`);

        console.log("Fluxo Web3 finalizado com sucesso!");

    } catch (error) {
        console.error("Erro na execução:", error);
    }
}

executarFluxoWeb3();