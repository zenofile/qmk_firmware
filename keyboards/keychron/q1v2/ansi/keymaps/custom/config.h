#pragma once

// Kinetic mousekey mode lets us tune precision mode (MS_ACL0) independently.
// Default MS_ACL0 in accelerated mode is ~1000 px/s; 330 is ~1/3 of that.
#define MK_KINETIC_SPEED
#define MOUSEKEY_DECELERATED_SPEED 330
