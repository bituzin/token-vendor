import { HardhatRuntimeEnvironment } from "hardhat/types";
import { DeployFunction } from "hardhat-deploy/types";

const func: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployments, getNamedAccounts } = hre;
  const { deploy } = deployments;
  const { deployer } = await getNamedAccounts();

  // Get the YourToken contract
  const yourToken = await deployments.get("YourToken");

  // Deploy Vendor contract
  await deploy("Vendor", {
    from: deployer,
    args: [yourToken.address],
    log: true,
  });

  // Transfer some tokens to Vendor for initial liquidity
  const vendor = await deployments.get("Vendor");
  const tokenContract = await hre.ethers.getContractAt("YourToken", yourToken.address);

  // Użyj bezpośrednio wartości bez parseEther - 500 tokenów = 500 * 10^18
  const transferAmount = "500000000000000000000";
  await tokenContract.transfer(vendor.address, transferAmount);
};
export default func;
func.tags = ["Vendor"];
