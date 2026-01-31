export class CorridorMatcher {
  static match(origin: string, destination: string): string {
    // Simple mock logic
    if (origin === 'US' && destination === 'MX') return 'US-MX';
    return 'UNKNOWN';
  }
}
