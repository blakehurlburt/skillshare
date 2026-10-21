/**
 * Telemetry stub. Skillshare removed browse telemetry; callers keep importing
 * logTelemetry, which now does nothing.
 */

export interface TelemetryEvent {
  event: string;
  [key: string]: unknown;
}

export function logTelemetry(_payload: TelemetryEvent): void {}

/** Test-only: kept for API compatibility. */
export function _resetTelemetryCache(): void {}
