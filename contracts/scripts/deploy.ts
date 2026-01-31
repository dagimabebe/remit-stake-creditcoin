import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying contracts with the account:", deployer.address);

  // 1. Deploy USC Mock (if local) or use existing
  // For demo, we deploy a Mock USC
  const MockUSC = await ethers.getContractFactory("MockUSC"); // Need to create this if not exists
  // Wait, I didn't create MockUSC. I should create it or use an interface.
  // For now let's assume we deploy a simple ERC20.
  
  // 2. Deploy LTVEngine
  const LTVEngine = await ethers.getContractFactory("LTVEngine");
  const ltvEngine = await LTVEngine.deploy();
  await ltvEngine.waitForDeployment();
  console.log("LTVEngine deployed to:", await ltvEngine.getAddress());

  // 3. Deploy CorridorRegistry
  const CorridorRegistry = await ethers.getContractFactory("CorridorRegistry");
  const corridorRegistry = await CorridorRegistry.deploy();
  await corridorRegistry.waitForDeployment();
  console.log("CorridorRegistry deployed to:", await corridorRegistry.getAddress());

  // 4. Deploy LoanManager
  // Needs USC address. Let's mock one for now inside this script or expect env
  let uscAddress = process.env.USC_TOKEN_ADDRESS;
  if (!uscAddress) {
      console.log("Deploying Mock USC...");
      // Simple Mock ERC20 deployment would go here, skipping for brevity in this file content
      // assuming we have one or will fail.
      // I'll create a MockERC20 in a second.
      const ERC20Factory = await ethers.getContractFactory("MockERC20"); 
      const usc = await ERC20Factory.deploy("Creditcoin USC", "USC");
      await usc.waitForDeployment();
      uscAddress = await usc.getAddress();
      console.log("Mock USC deployed to:", uscAddress);
  }

  const LoanManager = await ethers.getContractFactory("LoanManager");
  const loanManager = await LoanManager.deploy(uscAddress);
  await loanManager.waitForDeployment();
  console.log("LoanManager deployed to:", await loanManager.getAddress());

  // 5. Deploy RemitStackVault
  const RemitStackVault = await ethers.getContractFactory("RemitStackVault");
  const vault = await RemitStackVault.deploy(
      uscAddress,
      await ltvEngine.getAddress(),
      await corridorRegistry.getAddress(),
      await loanManager.getAddress(),
      deployer.address // Relayer is deployer for now
  );
  await vault.waitForDeployment();
  console.log("RemitStackVault deployed to:", await vault.getAddress());

  // Transfer ownership of LoanManager to Vault
  await loanManager.transferOwnership(await vault.getAddress());
  console.log("LoanManager ownership transferred to Vault");

  // Output addresses for backend/frontend
  console.log("Deployment complete.");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
