import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('RemitStackVault', () => {
  it('deploys', async () => {
    const MockERC20 = await ethers.getContractFactory('MockERC20');
    const usc = await MockERC20.deploy('USC', 'USC');
    await usc.waitForDeployment();

    const LTVEngine = await ethers.getContractFactory('LTVEngine');
    const engine = await LTVEngine.deploy();
    await engine.waitForDeployment();

    const CorridorRegistry = await ethers.getContractFactory('CorridorRegistry');
    const registry = await CorridorRegistry.deploy();
    await registry.waitForDeployment();

    const LoanManager = await ethers.getContractFactory('LoanManager');
    const loanManager = await LoanManager.deploy(await usc.getAddress());
    await loanManager.waitForDeployment();

    const Vault = await ethers.getContractFactory('RemitStackVault');
    const vault = await Vault.deploy(
      await usc.getAddress(),
      await engine.getAddress(),
      await registry.getAddress(),
      await loanManager.getAddress(),
      (await ethers.getSigners())[0].address,
    );
    await vault.waitForDeployment();

    expect(await vault.getAddress()).to.be.properAddress;
  });
});
