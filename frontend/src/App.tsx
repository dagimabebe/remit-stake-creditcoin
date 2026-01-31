import { BrowserRouter, Link, Route, Routes } from 'react-router-dom';
import Demo from './pages/Demo';
import Vault from './pages/Vault';
import Loan from './pages/Loan';

function App() {
  return (
    <BrowserRouter>
      <div className="min-h-screen bg-background text-foreground">
        <header className="p-4 border-b flex justify-between items-center">
          <h1 className="text-2xl font-bold">RemitStack</h1>
          <nav className="flex gap-4 text-sm">
            <Link to="/" className="hover:underline">Demo</Link>
            <Link to="/vault" className="hover:underline">Vault</Link>
            <Link to="/loan" className="hover:underline">Loan</Link>
          </nav>
        </header>
        <main className="container mx-auto p-4">
          <Routes>
            <Route path="/" element={<Demo />} />
            <Route path="/vault" element={<Vault />} />
            <Route path="/loan" element={<Loan />} />
            <Route path="*" element={<div className="p-8">Not Found</div>} />
          </Routes>
        </main>
      </div>
    </BrowserRouter>
  );
}

export default App;
