import type { PropsWithChildren } from 'react';
import clsx from 'clsx';

export function Badge({ children, className }: PropsWithChildren<{ className?: string }>) {
  return <span className={clsx('px-2 py-1 text-xs rounded bg-gray-100 text-gray-700', className)}>{children}</span>;
}
