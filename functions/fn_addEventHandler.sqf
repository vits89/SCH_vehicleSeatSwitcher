#include "\a3\ui_f\hpp\defineResincl.inc"

if (!hasInterface or { isNull player }) exitWith { false };

player addEventHandler [
	"GetInMan",
	{ [["Vehicle", "SCH_vehicleSeatSwitcher"], nil, nil, nil, nil, nil, nil, true] call BIS_fnc_advHint; }
];

[] spawn {
	_display = displayNull;

	waitUntil [
		{
			_display = findDisplay IDD_MISSION;

			!(isNull _display)
		},
		3
	];

	if (isNull _display) exitWith { };

	_display displayAddEventHandler ["KeyDown", { call SCH_vehicleSeatSwitcher_fnc_handleKeyDown; }];
};

true
