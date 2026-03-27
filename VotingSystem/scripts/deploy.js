const hre = require("hardhat");

async function main() {
    const [deployer] = await hre.ethers.getSigners();
    console.log(`Deploying VotingSystem with account: ${deployer.address}`);

    const votingSystem = await hre.ethers.deployContract("VotingSystem");
    await votingSystem.waitForDeployment();

    const contractAddress = await votingSystem.getAddress();
    console.log(`VotingSystem deployed to: ${contractAddress}`);
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});