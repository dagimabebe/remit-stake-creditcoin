import { useState } from 'react';
import { trpc } from '../lib/trpc';
import { LTVMeter } from '../components/LTVMeter';

const Demo = () => {
  const [step, setStep] = useState(0);
  const [userId] = useState('0x123...abc');
  
  const seedMutation = trpc.demo.seed.useMutation();
  const depositMutation = trpc.demo.deposit.useMutation();
  
  const { data: userStats } = trpc.demo.ltv.useQuery(
    { userId },
    { refetchInterval: 1000 }
  );

  const handleStartDemo = async () => {
    setStep(1);
    await seedMutation.mutateAsync();
    setStep(2);
  };

  const handleSimulateRemittance = async () => {
    setStep(3);
    await depositMutation.mutateAsync({
      userId,
      amount: 500,
      corridorId: 'US-MX' // Hardcoded for demo
    });
    setStep(4);
  };

  return (
    <div className="flex flex-col items-center gap-8 p-8">
      <div className="w-full max-w-2xl bg-white p-6 rounded-lg shadow-lg">
        <h2 className="text-2xl font-bold mb-4">Demo Flow Control</h2>
        
        <div className="flex gap-4 mb-8">
          <button 
            onClick={handleStartDemo}
            disabled={step > 0}
            className="px-4 py-2 bg-blue-600 text-white rounded disabled:opacity-50"
          >
            1. Seed System
          </button>
          
          <button 
            onClick={handleSimulateRemittance}
            disabled={step < 2}
            className="px-4 py-2 bg-green-600 text-white rounded disabled:opacity-50"
          >
            2. Receive Remittance ($500)
          </button>

           <button 
            onClick={handleSimulateRemittance}
            disabled={step < 2}
            className="px-4 py-2 bg-green-600 text-white rounded disabled:opacity-50"
          >
            3. Receive Remittance ($500)
          </button>
        </div>

        <div className="grid grid-cols-2 gap-8">
          <div className="border p-4 rounded">
             <h3 className="font-bold mb-2">LTV Engine</h3>
             <LTVMeter ltv={userStats?.ltv || 0} />
             <div className="mt-4 text-center">
                <div className="text-sm text-gray-500">Credit Limit</div>
                <div className="text-xl font-bold">${userStats?.creditLimit.toFixed(2)}</div>
             </div>
          </div>

          <div className="border p-4 rounded">
            <h3 className="font-bold mb-2">Loan Status</h3>
            {userStats && userStats.ltv > 0 ? (
                <div className="bg-green-100 p-4 rounded text-green-800">
                    Eligible for Loan
                </div>
            ) : (
                <div className="bg-gray-100 p-4 rounded text-gray-500">
                    Not Eligible
                </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};

export default Demo;
