import { useEffect, useState } from 'react';

export function useLoanEligibility(userId: string) {
  const [eligible, setEligible] = useState(false);
  const [maxAmount, setMaxAmount] = useState(0);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let mounted = true;
    setLoading(true);
    fetch('http://localhost:3000/trpc/loan.eligibility', {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ id: 1, jsonrpc: '2.0', method: 'loan.eligibility', params: { input: { userId } } }),
    })
      .then((r) => r.json())
      .then((json) => {
        const data = json?.result?.data;
        if (!mounted || !data) return;
        setEligible(Boolean(data.eligible));
        setMaxAmount(Number(data.maxAmount ?? 0));
      })
      .catch((e) => mounted && setError(String(e)))
      .finally(() => mounted && setLoading(false));

    return () => {
      mounted = false;
    };
  }, [userId]);

  return { eligible, maxAmount, loading, error };
}
