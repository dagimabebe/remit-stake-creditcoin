export class LTVCalculator {
  static calculate(
    consistency: number,
    velocity: number,
    recency: number,
    volatility: number,
    corridorRisk: number
  ): number {
    const base = 20;
    const maxLTV = 85;
    
    let ltv = base + consistency + velocity + recency - volatility - corridorRisk;
    
    return Math.max(0, Math.min(ltv, maxLTV));
  }
}
