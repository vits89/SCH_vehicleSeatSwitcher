private _switched = false;

params [
	["_vehicle", objNull, [objNull]],
	["_unit", objNull, [objNull]],
	["_index", -1, [0]],
	["_indexMax", -1, [0]]
];

if ((isNull _vehicle) or { !(alive _vehicle) }) exitWith { _switched };

private _seatsInfo = fullCrew [_vehicle, "", true];

if (_seatsInfo isEqualTo []) exitWith { _switched };
if ((isNull _unit) or { !(_unit getEntityInfo 0) }
	or { !((lifeState _unit) in ["HEALTHY", "INJURED"]) }) exitWith { _switched };

private _unitSeatInfo = call {
	private _index = _seatsInfo findIf { (_x select 0) == _unit };

	if (_index >= 0) then { _seatsInfo deleteAt _index } else { [] }
};

if (_unitSeatInfo isEqualTo []) exitWith { _switched };
if ((_index < 0) or { _index > _indexMax }) exitWith { _switched };

private ["_accessibleToUnitCompartment", "_cargoCompartments", "_getCompartment"];

_getCompartment = {
	params ["", "_role", "_cargoIndex", "_turretPath"];

	switch (_role) do {
		case "driver": { getText ((configOf _vehicle) >> "driverCompartments") };
		case "commander";
		case "gunner";
		case "turret": { getText (([_vehicle, _turretPath] call BIS_fnc_turretConfig) >> "gunnerCompartments") };
		case "cargo": { _cargoCompartments param [_cargoIndex, _cargoCompartments select -1] };
		default { "" };
	}
};

_cargoCompartments = getArray ((configOf _vehicle) >> "cargoCompartments");

_accessibleToUnitCompartment = _unitSeatInfo call _getCompartment;

_seatsInfo = _seatsInfo select { (_x call _getCompartment) == _accessibleToUnitCompartment };

if (_index >= (count _seatsInfo)) exitWith { _switched };

private ["_isPersonTurret", "_role"];

_seatsInfo = (_seatsInfo select { (_x select 1) == "driver" }) + (_seatsInfo select {
	_role = _x select 1;
	_isPersonTurret = _x select 4;

	(_role in ["commander", "gunner"]) or { (_role == "turret") and { !_isPersonTurret } }
}) + ([
	_seatsInfo,
	[], // parameters
	{ _x select 2 }, // algorithm
	"ASCEND",
	{ ((_x select 1) == "turret") and { _x select 4 } } // filter
] call BIS_fnc_sortBy) + (_seatsInfo select { (_x select 1) == "cargo" });

(_seatsInfo select _index) params ["_takenSeatUnit", "_role", "_cargoIndex", "_turretPath"];

if (!(isNull _takenSeatUnit) and { alive _takenSeatUnit }
	and { (_role != "cargo") or { _index < _indexMax } }) exitWith { _switched };

if (!(isNull (objectParent _unit))) then {
	moveOut _unit;
};

(switch (_role) do {
	case "driver": { ["moveInDriver", _vehicle] };
	case "commander";
	case "gunner";
	case "turret": { ["moveInTurret", [_vehicle, _turretPath]] };
	case "cargo": { ["moveInCargo", [_vehicle, _cargoIndex, _index == _indexMax]] };
}) params ["_command", "_parameters"];

if (local _unit) then {
	call (compile (format ["_unit %1 _parameters;", _command]));
} else {
	[_unit, _parameters] remoteExec [_command, _unit];
};

true
