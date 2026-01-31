import { useEffect, useState } from 'react';

type Corridor = { id: string; name: string; riskScore: number; active?: boolean };

export function useCorridors() {
  const [corridors, setCorridors] = useState<Corridor[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let mounted = true;
    setLoading(true);
    fetch('http://localhost:3000/trpc/corridor.list', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ id: 1, jsonrpc: '2.0', method: 'corridor.list', params: { input: null } }) })
      .then((r) => r.json())
      .then((json) => {
        const items = json?.result?.data ?? [];
        if (mounted) setCorridors(items);
      })
      .catch((e) => mounted && setError(String(e)))
      .finally(() => mounted && setLoading(false));

    return () => {
      mounted = false;
    };
  }, []);

  return { corridors, loading, error };
}
