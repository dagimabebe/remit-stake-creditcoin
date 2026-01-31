import { useCorridors } from '../hooks/useCorridors';
import { CorridorTable } from '../components/CorridorTable';

export default function Corridors() {
  const { corridors, error, loading } = useCorridors();

  if (loading) return <div className=""p-8"">Loading corridors...</div>;
  if (error) return <div className=""p-8 text-red-600"">{error}</div>;

  return (
    <div className=""p-8"">
      <h2 className=""text-xl font-semibold mb-4"">Corridors</h2>
      <CorridorTable />
      <div className=""text-xs text-gray-500 mt-4"">Loaded: {corridors.length}</div>
    </div>
  );
}
