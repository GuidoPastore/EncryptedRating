import { DeployFunction } from "hardhat-deploy/types";
import { HardhatRuntimeEnvironment } from "hardhat/types";

const func: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;
  const provider = hre.ethers.provider;

  // Получаем актуальный nonce
  const nonce = await provider.getTransactionCount(deployer);

  const deployedRating = await deploy("EncryptedRating", {
    from: deployer,
    log: true,
    gasLimit: 5_000_000,
    nonce, // устанавливаем текущий nonce
  });

  console.log("✅ EncryptedRating deployed at:", deployedRating.address);
};

export default func;
func.id = "deploy_EncryptedRating";
func.tags = ["EncryptedRating"];
