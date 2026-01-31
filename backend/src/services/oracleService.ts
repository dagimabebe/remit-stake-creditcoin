export class OracleService {
  static async getPrice(asset: string): Promise<number> {
    // Mock price feed
    if (asset === 'USC') return 1.0;
    return 0;
  }
}
