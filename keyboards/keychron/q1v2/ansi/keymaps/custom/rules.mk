# Disable unused features to match the recovered binary and prevent flash wear
RGB_MATRIX_ENABLE = no
DIP_SWITCH_ENABLE = no
VIA_ENABLE = no
CONSOLE_ENABLE = no
COMMAND_ENABLE = no

# Store EEPROM state in RAM only so firmware never writes to flash
EEPROM_DRIVER = transient
WEAR_LEVELING_DRIVER = none

# Features enabled in the recovered binary + custom tweaks
MOUSEKEY_ENABLE = yes
EXTRAKEY_ENABLE = yes
NKRO_ENABLE = yes
BOOTMAGIC_ENABLE = yes
TAP_DANCE_ENABLE = yes
DEBOUNCE_TYPE = asym_eager_defer_pk
