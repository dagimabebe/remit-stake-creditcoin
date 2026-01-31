$ErrorActionPreference = "Stop"

function Ensure-Dir([string]$path) {
  $dir = Split-Path -Parent $path
  if ($dir -and !(Test-Path $dir)) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
  }
}

function Write-IfMissing([string]$path, [string]$content) {
  Ensure-Dir $path
  if (!(Test-Path $path)) {
    Set-Content -LiteralPath $path -Value $content -Encoding UTF8
    Write-Host "Created: $path"
  }
}

$files = @{}

$files[".editorconfig"] = @"
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
indent_style = space
indent_size = 2
trim_trailing_whitespace = true
"@

$files[".gitattributes"] = @"
* text=auto eol=lf
*.ps1 text eol=crlf
"@

$files[".npmrc"] = @"
fund=false
audit=false
"@

$files[".nvmrc"] = @"
20
"@

$files["tsconfig.base.json"] = @"
{
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "moduleResolution": "bundler",
    "strict": true,
    "skipLibCheck": true
  }
}
"@

$files["LICENSE"] = @"
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
"@

$files["CONTRIBUTING.md"] = @"
# Contributing

## Development
- Use `corepack yarn install` at the repo root.
- Run `yarn build` and `yarn test` before pushing changes.

## Style
- Prefer small, composable modules.
- Use Zod for input validation.
"@

$files["SECURITY.md"] = @"
# Security

Do not commit private keys, mnemonics, or API secrets to this repository.
"@

$files["CODE_OF_CONDUCT.md"] = @"
# Code of Conduct

Be respectful and constructive.
"@

$files["frontend/vitest.config.ts"] = @"
import { defineConfig } from 'vitest/config';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  test: {
    environment: 'jsdom',
    setupFiles: ['./src/setupTests.ts'],
  },
});
"@

$files["frontend/src/setupTests.ts"] = @"
import '@testing-library/jest-dom';
"@

$files["frontend/src/pages/NotFound.tsx"] = @"
export default function NotFound() {
  return (
    <div className=""p-8"">
      <h2 className=""text-xl font-semibold"">Not Found</h2>
      <p className=""text-gray-500"">The requested page does not exist.</p>
    </div>
  );
}
"@

$files["frontend/src/pages/Corridors.tsx"] = @"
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
"@

$files["frontend/src/pages/Settings.tsx"] = @"
export default function Settings() {
  return (
    <div className=""p-8"">
      <h2 className=""text-xl font-semibold"">Settings</h2>
      <p className=""text-gray-500"">Coming soon.</p>
    </div>
  );
}
"@

$files["frontend/src/pages/index.ts"] = @"
export { default as Demo } from './Demo';
export { default as Vault } from './Vault';
export { default as Loan } from './Loan';
export { default as Corridors } from './Corridors';
export { default as Settings } from './Settings';
export { default as NotFound } from './NotFound';
"@

$files["frontend/src/components/ui/Button.tsx"] = @"
import type { ButtonHTMLAttributes } from 'react';
import clsx from 'clsx';

export function Button({ className, ...props }: ButtonHTMLAttributes<HTMLButtonElement>) {
  return (
    <button
      {...props}
      className={clsx(
        'px-4 py-2 rounded bg-blue-600 text-white disabled:opacity-50',
        className,
      )}
    />
  );
}
"@

$files["frontend/src/components/ui/Card.tsx"] = @"
import type { PropsWithChildren } from 'react';
import clsx from 'clsx';

export function Card({ children, className }: PropsWithChildren<{ className?: string }>) {
  return <div className={clsx('bg-white border rounded shadow-sm p-4', className)}>{children}</div>;
}
"@

$files["frontend/src/components/ui/Input.tsx"] = @"
import type { InputHTMLAttributes } from 'react';
import clsx from 'clsx';

export function Input({ className, ...props }: InputHTMLAttributes<HTMLInputElement>) {
  return (
    <input
      {...props}
      className={clsx(
        'border rounded px-3 py-2 w-full focus:outline-none focus:ring-2 focus:ring-blue-500',
        className,
      )}
    />
  );
}
"@

$files["frontend/src/components/ui/Badge.tsx"] = @"
import type { PropsWithChildren } from 'react';
import clsx from 'clsx';

export function Badge({ children, className }: PropsWithChildren<{ className?: string }>) {
  return <span className={clsx('px-2 py-1 text-xs rounded bg-gray-100 text-gray-700', className)}>{children}</span>;
}
"@

$files["frontend/src/components/ui/Spinner.tsx"] = @"
export function Spinner() {
  return (
    <div
      className=""inline-block h-5 w-5 animate-spin rounded-full border-2 border-gray-200 border-t-gray-600""
      aria-label=""Loading""
    />
  );
}
"@

$files["frontend/src/components/ui/index.ts"] = @"
export * from './Button';
export * from './Card';
export * from './Input';
export * from './Badge';
export * from './Spinner';
"@

$files["frontend/src/hooks/useDebouncedValue.ts"] = @"
import { useEffect, useState } from 'react';

export function useDebouncedValue<T>(value: T, delayMs: number) {
  const [debounced, setDebounced] = useState(value);

  useEffect(() => {
    const id = setTimeout(() => setDebounced(value), delayMs);
    return () => clearTimeout(id);
  }, [value, delayMs]);

  return debounced;
}
"@

$files["frontend/src/hooks/useCorridors.ts"] = @"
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
"@

$files["frontend/src/hooks/useLoanEligibility.ts"] = @"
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
"@

$files["frontend/src/lib/env.ts"] = @"
export const env = {
  API_URL: import.meta.env.VITE_API_URL ?? 'http://localhost:3000',
};
"@

$files["frontend/src/lib/format.ts"] = @"
export function formatUsd(amount: number) {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(amount);
}
"@

$files["frontend/src/lib/storage.ts"] = @"
export function getLocalStorage(key: string) {
  try {
    return localStorage.getItem(key);
  } catch {
    return null;
  }
}

export function setLocalStorage(key: string, value: string) {
  try {
    localStorage.setItem(key, value);
  } catch {
    return;
  }
}
"@

$files["frontend/src/store/userStore.ts"] = @"
import { create } from 'zustand';

type UserState = {
  userId: string;
  setUserId: (id: string) => void;
};

export const useUserStore = create<UserState>((set) => ({
  userId: '0x123...abc',
  setUserId: (userId) => set({ userId }),
}));
"@

$files["frontend/src/store/demoStore.ts"] = @"
import { create } from 'zustand';

type DemoState = {
  step: number;
  setStep: (step: number) => void;
};

export const useDemoStore = create<DemoState>((set) => ({
  step: 0,
  setStep: (step) => set({ step }),
}));
"@

$files["frontend/src/store/index.ts"] = @"
export * from './vaultStore';
export * from './userStore';
export * from './demoStore';
"@

$files["frontend/src/test-utils/render.tsx"] = @"
import type { ReactNode } from 'react';
import { render } from '@testing-library/react';
import { MemoryRouter } from 'react-router-dom';

export function renderWithRouter(ui: ReactNode, initialEntries: string[] = ['/']) {
  return render(<MemoryRouter initialEntries={initialEntries}>{ui}</MemoryRouter>);
}
"@

$files["frontend/src/__tests__/LTVMeter.test.tsx"] = @"
import { describe, it, expect } from 'vitest';
import { render, screen } from '@testing-library/react';
import { LTVMeter } from '../components/LTVMeter';

describe('LTVMeter', () => {
  it('renders percentage', () => {
    render(<LTVMeter ltv={42} />);
    expect(screen.getByText('42%')).toBeInTheDocument();
  });
});
"@

$files["backend/vitest.config.ts"] = @"
import { defineConfig } from 'vitest/config';

export default defineConfig({
  test: {
    environment: 'node',
  },
});
"@

$files["backend/src/__tests__/health.test.ts"] = @"
import { describe, it, expect } from 'vitest';
import request from 'supertest';
import { createApp } from '../app';

describe('GET /api/health', () => {
  it('returns ok', async () => {
    const app = createApp();
    const res = await request(app).get('/api/health');
    expect(res.status).toBe(200);
    expect(res.body.status).toBe('ok');
  });
});
"@

$files["backend/src/__tests__/webhook.test.ts"] = @"
import { describe, it, expect } from 'vitest';
import request from 'supertest';
import { createApp } from '../app';

describe('POST /api/webhooks/mto', () => {
  it('validates payload', async () => {
    const app = createApp();
    const res = await request(app).post('/api/webhooks/mto').send({});
    expect(res.status).toBe(400);
  });
});
"@

$files["contracts/tsconfig.json"] = @"
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "commonjs",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true
  },
  "include": ["./hardhat.config.ts", "./scripts/**/*.ts", "./test/**/*.ts"]
}
"@

$files["contracts/remappings.txt"] = @"
@openzeppelin/=node_modules/@openzeppelin/
"@

$files["contracts/libraries/PercentageMath.sol"] = @"
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library PercentageMath {
    uint256 internal constant PERCENT_FACTOR = 1e4;

    function percentMul(uint256 value, uint256 factor) internal pure returns (uint256) {
        return (value * factor) / PERCENT_FACTOR;
    }
}
"@

$files["contracts/interfaces/ICorridorRegistry.sol"] = @"
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ICorridorRegistry {
    function getCorridorRisk(string memory id) external view returns (uint256);
}
"@

$files["contracts/interfaces/ILTVEngine.sol"] = @"
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ILTVEngine {
    struct RiskFactors {
        uint256 consistency;
        uint256 velocity;
        uint256 recency;
        uint256 volatility;
        uint256 corridorRisk;
    }

    function calculateLTV(RiskFactors memory factors) external pure returns (uint256);
}
"@

$files["contracts/test/ltv.test.ts"] = @"
import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('LTVEngine', () => {
  it('clamps to max', async () => {
    const LTVEngine = await ethers.getContractFactory('LTVEngine');
    const engine = await LTVEngine.deploy();
    await engine.waitForDeployment();

    const factors = { consistency: 80, velocity: 70, recency: 90, volatility: 10, corridorRisk: 5 };
    const ltv = await engine.calculateLTV(factors);
    expect(ltv).to.equal(85);
  });
});
"@

$files["contracts/test/vault.test.ts"] = @"
import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('RemitStackVault', () => {
  it('deploys', async () => {
    const MockERC20 = await ethers.getContractFactory('MockERC20');
    const usc = await MockERC20.deploy('USC', 'USC');
    await usc.waitForDeployment();

    const LTVEngine = await ethers.getContractFactory('LTVEngine');
    const engine = await LTVEngine.deploy();
    await engine.waitForDeployment();

    const CorridorRegistry = await ethers.getContractFactory('CorridorRegistry');
    const registry = await CorridorRegistry.deploy();
    await registry.waitForDeployment();

    const LoanManager = await ethers.getContractFactory('LoanManager');
    const loanManager = await LoanManager.deploy(await usc.getAddress());
    await loanManager.waitForDeployment();

    const Vault = await ethers.getContractFactory('RemitStackVault');
    const vault = await Vault.deploy(
      await usc.getAddress(),
      await engine.getAddress(),
      await registry.getAddress(),
      await loanManager.getAddress(),
      (await ethers.getSigners())[0].address,
    );
    await vault.waitForDeployment();

    expect(await vault.getAddress()).to.be.properAddress;
  });
});
"@

$files["graph/package.json"] = @"
{
  "name": "remitstack-graph",
  "private": true,
  "version": "0.0.0"
}
"@

$files["graph/tsconfig.json"] = @"
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "ESNext",
    "strict": true,
    "skipLibCheck": true
  }
}
"@

$files["graph/README.md"] = @"
# Subgraph

This folder contains a starter subgraph manifest and mapping for indexing vault events.
"@

$files["graph/networks.json"] = @"
{
  "creditcoin-testnet": {
    "RemitStackVault": "0x0000000000000000000000000000000000000000"
  }
}
"@

foreach ($k in $files.Keys) {
  $p = Join-Path (Get-Location) $k
  Write-IfMissing $p $files[$k]
}

Write-Host "Scaffold complete."
