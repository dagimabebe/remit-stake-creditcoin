import type { PropsWithChildren } from 'react';
import clsx from 'clsx';

export function Card({ children, className }: PropsWithChildren<{ className?: string }>) {
  return <div className={clsx('bg-white border rounded shadow-sm p-4', className)}>{children}</div>;
}
