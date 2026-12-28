#define IS_MOD 1

class CfgPatches
{
	class SCH_vehicleSeatSwitcher
	{
		name = "Vehicle Seat Switcher";
		author = "Schatten";
		url = "https://github.com/vits89";
		requiredVersion = 2.22;
		requiredAddons[] = { "A3_Language_F" };
		units[] = { };
		weapons[] = { };
	};
};

class CfgFunctions
{
	#include "functions.cpp"
};

class CfgHints
{
	#include "hints.cpp"
};
