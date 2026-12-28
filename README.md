# Vehicle Seat Switcher

<p align="center">
	<img src="logo.png" alt="Logo" width="256" height="256">
</p>

This is a solution for quickly switching seats in vehicles using *Ctrl + 0..9* keys for [Arma 3](https://arma3.com).

## Demo video

Demo video can be viewed on [YouTube](https://youtu.be/uLVtA7G86Bw).

## Installation

### Mod

To use the mod, simply subscribe to it on [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3865043811) and load it in Arma 3 Launcher.

### Scripts

If you want to add the solution to your mission, then:
- Copy the solution to the mission, for example, to *client\addons\SCH_vehicleSeatSwitcher* folder.
- Change the path to the solution in the `PATH` definition in *definitions.hpp* file, for example, to `"client\addons\SCH_vehicleSeatSwitcher\"`.
- Include the solution files in `CfgFunctions` and `CfgHints` classes in *description.ext* file:
```cpp
class CfgFunctions
{
	#include "client\addons\SCH_vehicleSeatSwitcher\functions.cpp"
};

class CfgHints
{
	#include "client\addons\SCH_vehicleSeatSwitcher\hints.cpp"
};
```
- Move localization resources from the solution's *stringtable.xml* file to your mission's one.

A demo mission can be downloaded from [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3865048705).

## Credits

Logo made by [surang](https://www.flaticon.com/authors/surang "surang") from [www.flaticon.com](https://www.flaticon.com/ "Flaticon").

## Support

If you want to support me, you can donate:
- [PayPal](https://paypal.me/vitalisarokin)
- [WebMoney](https://pay.web.money/157076088165)
- [YooMoney](https://yoomoney.ru/to/410016769347513)
