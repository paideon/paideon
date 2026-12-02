const { nxPreset } = require('@nx/jest/preset');

// The Nx preset transforms TypeScript with ts-jest, which this repo does not
// use. Each project sets its own transform (SWC, or next/jest), so the
// preset's is dropped rather than left to fail with "ts-jest not found".
module.exports = { ...nxPreset, transform: {} };
