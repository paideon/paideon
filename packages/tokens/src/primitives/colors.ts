// packages/tokens/src/primitives/colors.ts
//
// Raw palette. Theme-agnostic: nothing here says "background" or "text" —
// that meaning lives in semantic/ (light) and themes/dark.ts (dark), which
// pick steps from these ramps. Change a hue here and both themes follow.
//
// Design direction: black and white chrome. Colour carries meaning only
// (status, module tint). Ramp and token names are historical: `forest` and
// `night` are the neutrals, `green` is the primary action, `gold` is accent ink.
// Every text/background pairing is checked by scripts/audit-contrast.js.

/** Hex + alpha → rgba() string. Used by the semantic layers for tints. */
export function withAlpha(hex: string, alpha: number): string {
  const h = hex.replace('#', '');
  const [r, g, b] = [0, 2, 4].map((i) => parseInt(h.slice(i, i + 2), 16));
  return `rgba(${r}, ${g}, ${b}, ${alpha})`;
}

export const primitives = {
  // Green-tinted neutrals for the LIGHT theme. Runs light → dark.
  forest: {
    50: '#FFFFFF', // page floor
    100: '#F5F5F4', // default tinted surface
    200: '#EBEBE9', // recessed / "deep" panel
    300: '#EEEEEC', // pale mint accent surface
    400: '#C9C9C5', // soft borders, disabled fills
    500: '#92928E', // mid neutral
    600: '#5F5F5C', // tertiary text (AA on every light surface)
    700: '#4A4A47', // secondary text
    800: '#1C1C1B', // headings — deep forest
    900: '#141414', // ink: primary text
  },

  // Green-tinted neutrals for the DARK theme surfaces. Runs dark → lighter.
  night: {
    950: '#0A0A0A', // recessed
    900: '#101010', // page floor
    850: '#1A1A1A', // default surface
    800: '#1C1C1C', // raised surface (cards, inputs)
    750: '#262626', // hover
    700: '#303030', // pressed / active
    canopy: '#222222', // deep-green accent surface
  },

  // Light neutrals used for text and hairlines on the DARK theme.
  mist: {
    50: '#FAFAF9',
    100: '#F6F6F4',
    200: '#F2F2F0',
    300: '#D6D6D2',
    400: '#B8B8B4',
    500: '#9A9A96',
  },

  // Brand green. 700 is the light-theme brand colour, 400 the dark-theme one.
  green: {
    100: '#E7E7E4',
    300: '#DCDCDA',
    400: '#F2F2F0',
    600: '#2C2C2A',
    700: '#141414',
    800: '#141414', // solid brand panels (light theme)
    900: '#262626', // solid brand panels (dark theme)
  },

  // Accent gold. 600–800 read as text on light surfaces; 300–100 on dark.
  gold: {
    50: '#EEEEEC',
    100: '#FFFFFF',
    200: '#E5E5E3',
    300: '#D6D6D2',
    400: '#A8A8A4', // vivid decorative gold — NOT for text
    600: '#3D3D3B',
    700: '#2C2C2A',
    800: '#141414',
    900: '#2E2E2E',
  },

  // Status hues. 700 = light theme, 300 = dark theme.
  error: { 300: '#F28B82', 700: '#B3261E' },
  success: { 300: '#7DD39B', 700: '#23702F' },
  warning: { 300: '#FB9A4B', 700: '#984300' }, // orange, so it never reads as brand gold
  info: { 300: '#7DB6E8', 700: '#1F5F99' },
} as const;
