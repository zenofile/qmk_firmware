#pragma once

// Default NKRO on at boot (transient EEPROM resets on every power cycle).
// Can still be toggled off at runtime with NK_OFF on the FN layer.
#define NKRO_DEFAULT_ON true

// Flow Tap: pressing LT_ESC within 150 ms of a typing key sends Esc immediately
// instead of risking an accidental MOUSE layer activation on fast rolls.
#define FLOW_TAP_TERM 150

// Kinetic mousekey mode lets us tune precision mode (MS_ACL0) independently.
// Default MS_ACL0 in accelerated mode is ~1000 px/s; 330 is ~1/3 of that.
#define MK_KINETIC_SPEED
#define MOUSEKEY_DECELERATED_SPEED 330
