# RemitStack

**Programmable remittance-backed credit infrastructure on Creditcoin.**

## Project Overview
RemitStack is a protocol that transforms remittance inflows into on-chain credit capacity. It allows unbanked users to build credit history and access micro-loans based on their remittance behavior.

## Architecture
- **Contracts**: Solidity smart contracts for Vault, Loan management, and LTV calculation.
- **Backend**: Node.js + tRPC + Prisma + Postgres for off-chain verification and indexing.
- **Frontend**: React 19 + Vite + TailwindCSS for the user interface.
- **Infrastructure**: Docker Compose for local development.

## Getting Started

### Prerequisites
- Docker & Docker Compose
- Node.js v20+
- Yarn

### One-Command Deployment
```bash
./deploy-all.sh
```

### Manual Setup

1. **Install Dependencies**
   ```bash
   yarn install
   ```

2. **Start Infrastructure**
   ```bash
   docker-compose up -d postgres redis
   ```

3. **Backend Setup**
   ```bash
   yarn workspace remitstack-backend prisma migrate dev
   yarn backend:dev
   ```

4. **Frontend Setup**
   ```bash
   yarn frontend:dev
   ```

5. **Deploy Contracts**
   ```bash
   yarn contracts:deploy
   ```

## Demo Flow
1. Open `http://localhost:5173/`
2. Click "1. Seed System" to initialize corridors.
3. Click "2. Receive Remittance" to simulate incoming funds.
4. Watch the LTV Meter update in real-time.
5. If eligible, the "Eligible for Loan" status will appear.

## Testing
- **Contracts**: `yarn workspace remitstack-contracts test`
- **E2E**: `yarn cypress run`
