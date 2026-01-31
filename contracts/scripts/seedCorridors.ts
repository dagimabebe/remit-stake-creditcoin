import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Seeding corridors with account:", deployer.address);

  // Note: In a real scenario, we'd need the address of the deployed CorridorRegistry
  // For now, this script assumes it's running in a context where it can find it or we'd pass it as env
  const registryAddress = process.env.CORRIDOR_REGISTRY_ADDRESS;
  
  if (!registryAddress) {
      console.log("No CorridorRegistry address provided. Skipping.");
      return;
  }

  const registry = await ethers.getContractAt("CorridorRegistry", registryAddress);
  
  const tx = await registry.setCorridor("US-MX", 10, true);
  await tx.wait();
  
  console.log("Seeded US-MX corridor.");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
