import { create } from 'zustand';

type DemoState = {
  step: number;
  setStep: (step: number) => void;
};

export const useDemoStore = create<DemoState>((set) => ({
  step: 0,
  setStep: (step) => set({ step }),
}));
