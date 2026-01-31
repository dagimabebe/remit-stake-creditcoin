import type { FC } from 'react';
import { motion } from 'framer-motion';

interface LTVMeterProps {
  ltv: number;
}

export const LTVMeter: FC<LTVMeterProps> = ({ ltv }) => {
  return (
    <div className="relative w-64 h-64 flex items-center justify-center">
      <svg className="w-full h-full" viewBox="0 0 100 100">
        <circle
          cx="50"
          cy="50"
          r="45"
          fill="none"
          stroke="#e5e7eb"
          strokeWidth="10"
        />
        <motion.circle
          cx="50"
          cy="50"
          r="45"
          fill="none"
          stroke={ltv > 80 ? '#ef4444' : '#22c55e'}
          strokeWidth="10"
          strokeDasharray="283"
          strokeDashoffset={283 - (283 * ltv) / 100}
          strokeLinecap="round"
          transform="rotate(-90 50 50)"
          initial={{ strokeDashoffset: 283 }}
          animate={{ strokeDashoffset: 283 - (283 * ltv) / 100 }}
          transition={{ duration: 1 }}
        />
      </svg>
      <div className="absolute flex flex-col items-center">
        <span className="text-4xl font-bold">{ltv}%</span>
        <span className="text-xs text-gray-500">LTV RATIO</span>
      </div>
    </div>
  );
};
