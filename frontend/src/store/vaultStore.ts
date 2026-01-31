import { create } from 'zustand';

interface VaultState {
  balance: number;
  setBalance: (balance: number) => void;
}

export const useVaultStore = create<VaultState>((set) => ({
  balance: 0,
  setBalance: (balance) => set({ balance }),
}));
