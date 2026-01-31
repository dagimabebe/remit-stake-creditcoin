import { create } from 'zustand';

type UserState = {
  userId: string;
  setUserId: (id: string) => void;
};

export const useUserStore = create<UserState>((set) => ({
  userId: '0x123...abc',
  setUserId: (userId) => set({ userId }),
}));
