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
