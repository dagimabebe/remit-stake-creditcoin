import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('LTVEngine', () => {
  it('clamps to max', async () => {
    const LTVEngine = await ethers.getContractFactory('LTVEngine');
    const engine = await LTVEngine.deploy();
    await engine.waitForDeployment();

    const factors = { consistency: 80, velocity: 70, recency: 90, volatility: 10, corridorRisk: 5 };
    const ltv = await engine.calculateLTV(factors);
    expect(ltv).to.equal(85);
  });
});
