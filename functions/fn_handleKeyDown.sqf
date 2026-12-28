#include "\a3\ui_f\hpp\defineDIKCodes.inc"

#define NUMERIC_KEYS_DIK_CODES [\
	DIK_1,\
	DIK_2,\
	DIK_3,\
	DIK_4,\
	DIK_5,\
	DIK_6,\
	DIK_7,\
	DIK_8,\
	DIK_9,\
	DIK_0\
]

_override = false;

params [
	["_display", displayNull, [displayNull]],
	["_dikCode", 0, [0]],
	"",
	["_ctrlPressed", false, [true]]
];

if (isNull _display) exitWith { _override };

_index = NUMERIC_KEYS_DIK_CODES find _dikCode;

if ((_index < 0) or { !_ctrlPressed }) exitWith { _override };

[objectParent player, player, _index, (count NUMERIC_KEYS_DIK_CODES) - 1] call SCH_vehicleSeatSwitcher_fnc_switchSeat;

true
