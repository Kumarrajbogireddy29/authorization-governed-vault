const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();

  const AuthorizationManager = await hre.ethers.getContractFactory("AuthorizationManager");
  const auth = await AuthorizationManager.deploy(deployer.address);
  await auth.waitForDeployment();

  const SecureVault = await hre.ethers.getContractFactory("SecureVault");
  const vault = await SecureVault.deploy(await auth.getAddress());
  await vault.waitForDeployment();

  console.log("Network:", hre.network.name);
  console.log("AuthorizationManager:", await auth.getAddress());
  console.log("SecureVault:", await vault.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
