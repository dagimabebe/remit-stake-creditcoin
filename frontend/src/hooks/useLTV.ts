import { useState } from 'react';

export const useLTV = () => {
  const [ltv, setLtv] = useState(0);
  return { ltv, setLtv };
};
