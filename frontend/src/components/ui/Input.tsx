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
