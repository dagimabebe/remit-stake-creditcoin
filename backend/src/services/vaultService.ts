export class VaultService {
    static async getVaultState(address: string) {
        // Read from blockchain or indexer
        return { liquidity: 1000000, activeLoans: 5 };
    }
}
