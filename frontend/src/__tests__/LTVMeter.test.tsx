import { describe, it, expect } from 'vitest';
import { render, screen } from '@testing-library/react';
import { LTVMeter } from '../components/LTVMeter';

describe('LTVMeter', () => {
  it('renders percentage', () => {
    render(<LTVMeter ltv={42} />);
    expect(screen.getByText('42%')).toBeInTheDocument();
  });
});
