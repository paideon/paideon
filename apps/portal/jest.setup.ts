// jsdom has no TextEncoder, but @paideon/contracts uses it when it loads (to
// count the bytes of a password). Node has one: hand it to the test window.
import { TextDecoder, TextEncoder } from 'node:util';

Object.assign(globalThis, { TextEncoder, TextDecoder });
